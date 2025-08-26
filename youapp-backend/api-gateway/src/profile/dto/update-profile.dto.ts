// create-profile.dto.ts
import { ApiProperty } from '@nestjs/swagger';
import { IsDateString, IsEnum, IsNumber, IsOptional, IsString, Max, Min, MaxLength, MinLength, IsArray, ArrayMaxSize } from 'class-validator';

export class CreateProfileDto {
  @ApiProperty({ required: false }) @IsOptional() @IsString() @MinLength(2) @MaxLength(40)
  displayName?: string;

  @ApiProperty({ enum: ['Male','Female','Other'], required: false })
  @IsOptional() @IsEnum(['Male','Female','Other'] as const)
  gender?: 'Male'|'Female'|'Other';

  @ApiProperty({ required: false, description: 'ISO date' })
  @IsOptional() @IsDateString()
  birthday?: string;

  @ApiProperty({ required: false }) @IsOptional() @IsNumber() @Min(50) @Max(260)
  heightCm?: number;

  @ApiProperty({ required: false }) @IsOptional() @IsNumber() @Min(20) @Max(400)
  weightKg?: number;

  @ApiProperty({ required: false, type: [String] })
  @IsOptional() @IsArray() @ArrayMaxSize(50)
  interests?: string[];
}

// update-profile.dto.ts -> same fields optional
export class UpdateProfileDto extends CreateProfileDto {}