import { IsDateString, IsString, MinLength } from 'class-validator';

export class CreateEventDto {
  @IsString()
  @MinLength(3)
  title!: string;

  @IsString()
  @MinLength(5)
  description!: string;

  @IsDateString()
  eventDate!: string;

  @IsString()
  location!: string;
}
