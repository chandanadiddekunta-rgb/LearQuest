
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

    const baseUrl = env.AI_BASE_URL.replace(/\/+$/, '');

    const response = await fetch(`${baseUrl}/chat/completions`, {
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
            content: `You are LearnQuest's helpful Class 10 Tamil Nadu State Board tutor. ${input.context}`,
          },
          ...input.history,
          {
            role: 'user',
            content: input.message,
          },
        ],
        max_tokens: 500,
      }),
    });

    if (!response.ok) {
      const errorBody = await response.text();

      // Log the provider error without exposing the API key.
      console.error('AI provider error:', {
        status: response.status,
        statusText: response.statusText,
        body: errorBody,
      });

      throw new AppError(
        502,
        `AI provider returned HTTP ${response.status}. Check backend logs.`,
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

    const content = data.choices?.[0]?.message?.content;

    if (!content) {
      console.error('AI provider returned an empty response:', data);

      throw new AppError(
        502,
        'AI Tutor returned an empty response.',
        'AI_PROVIDER_ERROR',
      );
    }

    return content;
  }
}
