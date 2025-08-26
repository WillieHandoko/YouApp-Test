import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, Types } from 'mongoose';

@Schema({ timestamps: true })
export class Profile {
  @Prop({ type: Types.ObjectId, ref: 'User', unique: true, index: true })
  userId: Types.ObjectId;

  @Prop() displayName?: string;
  @Prop() gender?: 'Male' | 'Female' | 'Other';
  @Prop() birthday?: Date;

  // derived from birthday
  @Prop() westernZodiac?: string;       // Horoscope
  @Prop() chineseZodiac?: string;       // Pig, Rat, etc

  @Prop() heightCm?: number;
  @Prop() weightKg?: number;

  @Prop({ type: [String], default: [] }) interests: string[];

  @Prop() avatarUrl?: string;           // file storage URL if you add uploads
  @Prop() bannerUrl?: string;
}
export type ProfileDocument = HydratedDocument<Profile>;
export const ProfileSchema = SchemaFactory.createForClass(Profile);