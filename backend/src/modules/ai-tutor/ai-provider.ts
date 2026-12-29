import { env } from '../../config/env.js';
import { AppError } from '../../utils/errors.js';

export interface AiProvider {
  reply(input: {
    message: string;
    context: string;
    history: { role: string; content: string }[];
  }): Promise<string>;
}

const transientStatuses = new Set([500, 502, 503, 504]);
const maxAttempts = 3;
const requestTimeoutMs = 20_000;

const wait = (milliseconds: number) =>
  new Promise<void>((resolve) => setTimeout(resolve, milliseconds));

export class OpenAiProvider implements AiProvider {
  async reply(input: {
    message: string;
    context: string;
    history: { role: string; content: string }[];
  }): Promise<string> {
    if (!env.AI_API_KEY || !env.AI_API_KEY.startsWith('sk-')) {
      throw new AppError(
        503,
        'AI Tutor is not configured. Set a valid OpenAI AI_API_KEY on the backend.',
        'AI_NOT_CONFIGURED',
      );
    }

    const endpoint = `${env.AI_BASE_URL.replace(/\/+$/, '')}/responses`;
    const body = JSON.stringify({
      model: env.AI_MODEL,
      instructions: `You are LearnQuest's helpful Class 10 Tamil Nadu State Board tutor. Explain concepts simply and step by step. ${input.context}`,
      input: [
        ...input.history.map((item) => ({
          role: item.role === 'user' ? 'user' : 'assistant',
          content: item.content,
        })),
        { role: 'user', content: input.message },
      ],
      max_output_tokens: 500,
    });

    let response: Response | undefined;
    let lastError: unknown;

    for (let attempt = 1; attempt <= maxAttempts; attempt += 1) {
      try {
        response = await fetch(endpoint, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            Authorization: `Bearer ${env.AI_API_KEY}`,
          },
          body,
          signal: AbortSignal.timeout(requestTimeoutMs),
        });

        if (response.ok || !transientStatuses.has(response.status)) break;

        lastError = new Error(`OpenAI returned HTTP ${response.status}`);
        if (attempt < maxAttempts) await wait(300 * 2 ** (attempt - 1));
      } catch (error) {
        lastError = error;
        if (attempt < maxAttempts) await wait(300 * 2 ** (attempt - 1));
      }
    }

    if (!response) {
      console.error('OpenAI provider request failed:', lastError);
      throw new AppError(
        503,
        'AI Tutor is temporarily unavailable. Please try again shortly.',
        'AI_PROVIDER_UNAVAILABLE',
      );
    }

    if (!response.ok) {
      const errorBody = await response.text();

      console.error('OpenAI provider error:', {
        status: response.status,
        statusText: response.statusText,
        body: errorBody,
      });

      if (
        response.status === 429 &&
        (errorBody.includes('insufficient_quota') || errorBody.includes('credit_balance_exhausted'))
      ) {
        throw new AppError(
          402,
          'AI Tutor needs OpenAI API credits before it can answer questions.',
          'AI_CREDITS_EXHAUSTED',
        );
      }

      if (response.status === 429) {
        throw new AppError(
          503,
          'AI Tutor is receiving too many requests. Please try again shortly.',
          'AI_PROVIDER_RATE_LIMITED',
        );
      }

      if (transientStatuses.has(response.status)) {
        throw new AppError(
          503,
          'AI Tutor is temporarily unavailable. Please try again shortly.',
          'AI_PROVIDER_UNAVAILABLE',
        );
      }

      throw new AppError(
        502,
        `OpenAI provider returned HTTP ${response.status}. Check backend logs.`,
        'AI_PROVIDER_ERROR',
      );
    }

    const data = await response.json() as {
      output_text?: string;
      output?: {
        content?: {
          type?: string;
          text?: string;
        }[];
      }[];
    };

    const content = data.output_text?.trim() || data.output
      ?.flatMap((item) => item.content ?? [])
      .filter((item) => item.type === 'output_text')
      .map((item) => item.text ?? '')
      .join('')
      .trim();

    if (!content) {
      console.error('OpenAI returned an empty response:', data);
      throw new AppError(
        502,
        'AI Tutor returned an empty response.',
        'AI_PROVIDER_ERROR',
      );
    }

    return content;
  }
}
