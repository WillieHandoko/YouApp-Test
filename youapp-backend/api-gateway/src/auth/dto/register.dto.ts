import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, Matches, MinLength } from 'class-validator';

export class RegisterDto {
  @ApiProperty() @IsEmail() email: string;
  @ApiProperty() @IsNotEmpty() @Matches(/^[a-z0-9_\.]{3,20}$/i)
  username: string; // simple username rule
  @ApiProperty() @MinLength(8)
  password: string;
}