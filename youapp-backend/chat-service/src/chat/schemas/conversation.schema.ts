import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, Types } from 'mongoose';

@Schema({ timestamps: true })
export class Conversation {
  @Prop({ type: [Types.ObjectId], ref: 'User', index: true })
  participants: Types.ObjectId[];

  @Prop({ type: Types.ObjectId }) lastMessageId?: Types.ObjectId;
}

export type ConversationDocument = HydratedDocument<Conversation> & {
  createdAt: Date;
  updatedAt: Date;
};

export const ConversationSchema = SchemaFactory.createForClass(Conversation);
ConversationSchema.index({ participants: 1 }, { unique: true });