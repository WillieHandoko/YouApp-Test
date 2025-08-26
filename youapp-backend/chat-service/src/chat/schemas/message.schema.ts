import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, Types } from 'mongoose';

@Schema({ timestamps: true })
export class Message {
  @Prop({ type: Types.ObjectId, index: true }) conversationId: Types.ObjectId;
  @Prop({ type: Types.ObjectId, index: true }) fromUserId: Types.ObjectId;
  @Prop({ type: Types.ObjectId, index: true }) toUserId: Types.ObjectId;
  @Prop({ required: true, maxlength: 4000 }) content: string;
  @Prop({ default: false, index: true }) read: boolean;
}

export type MessageDocument = HydratedDocument<Message> & {
  createdAt: Date;
  updatedAt: Date;
};

export const MessageSchema = SchemaFactory.createForClass(Message);
MessageSchema.index({ conversationId: 1, createdAt: -1 });