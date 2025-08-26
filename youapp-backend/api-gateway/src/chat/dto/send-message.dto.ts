import { ApiProperty } from '@nestjs/swagger';
import { IsMongoId, IsNotEmpty, IsString, MaxLength } from 'class-validator';

export class SendMessageDto {
  @ApiProperty() @IsMongoId() toUserId: string;
  @ApiProperty() @IsString() @IsNotEmpty() @MaxLength(4000) content: string;
}