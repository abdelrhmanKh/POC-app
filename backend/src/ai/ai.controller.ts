import { Body, Controller, Post } from '@nestjs/common';
import { ApiTags } from '@nestjs/swagger';
import { IsString, MinLength } from 'class-validator';
import { AiService } from './ai.service';

class AskDto {
  @IsString()
  @MinLength(2)
  question!: string;
}

@ApiTags('AI')
@Controller('ai')
export class AiController {
  constructor(private aiService: AiService) {}

  @Post('ask')
  ask(@Body() body: AskDto) {
    return this.aiService.ask(body.question);
  }
}
