import { ApiProperty } from '@nestjs/swagger';
import { IsMongoId, IsOptional, IsString } from 'class-validator';

export class ViewMessagesDto {
  @ApiProperty() @IsMongoId() withUserId: string;
  @ApiProperty({ required: false }) @IsOptional() @IsString() cursor?: string; // pagination cursor (createdAt or _id)
}