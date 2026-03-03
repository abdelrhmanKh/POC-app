import { Injectable } from '@nestjs/common';

@Injectable()
export class AiService {
  ask(question: string) {
    const normalized = question.toLowerCase();

    if (normalized.includes('event')) {
      return {
        category: 'events',
        answer: 'Recommended: Heritage Forum, Poetry Evening, Museum Night.',
      };
    }

    if (normalized.includes('award')) {
      return {
        category: 'awards',
        answer: 'National Culture Awards open each Q4 for nominations.',
      };
    }

    return {
      category: 'fact',
      answer: 'Traditional Arabic calligraphy evolved into multiple regional schools.',
    };
  }
}
