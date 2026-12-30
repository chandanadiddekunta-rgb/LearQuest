
import { env } from '../../config/env.js';
import { AppError } from '../../utils/errors.js';

export interface AiProvider {
  reply(input: {
    message: string;
    context: string;
    history: { role: string; content: string }[];
  }): Promise<string>;
}

export class OpenAiProvider implements AiProvider {
  async reply(input: {
    message: string;
    context: string;
    history: { role: string; content: string }[];
  }): Promise<string> {
    if (!env.AI_API_KEY) {
      throw new AppError(
        503,
        'AI Tutor is not configured. Set AI_API_KEY on the backend.',
        'AI_NOT_CONFIGURED',
      );
    }

    const endpoint = `${env.AI_BASE_URL.replace(/\/+$/, '')}/chat/completions`;

    const response = await fetch(endpoint, {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${env.AI_API_KEY}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: env.AI_MODEL,
        messages: [
          {
            role: 'system',
            content: `You are LearnQuest's helpful Class 10 Tamil Nadu State Board tutor. Explain concepts simply and step by step. ${input.context}`,
          },
          ...input.history.map((item) => ({
            role: item.role === 'assistant' ? 'assistant' : 'user',
            content: item.content,
          })),
          {
            role: 'user',
            content: input.message,
          },
        ],
        max_tokens: 500,
        temperature: 0.7,
      }),
      signal: AbortSignal.timeout(20_000),
    });

    if (!response.ok) {
      const errorBody = await response.text();

      console.error('Groq provider error:', {
        status: response.status,
        body: errorBody,
      });

      throw new AppError(
        502,
        `Groq provider returned HTTP ${response.status}. Check backend logs.`,
        'AI_PROVIDER_ERROR',
      );
    }

    const data = await response.json() as {
      choices?: {
        message?: {
          content?: string;
        };
      }[];
    };

    const content = data.choices?.[0]?.message?.content?.trim();

    if (!content) {
      throw new AppError(
        502,
        'AI Tutor returned an empty response.',
        'AI_PROVIDER_ERROR',
      );
    }

    return content;
  }
}
