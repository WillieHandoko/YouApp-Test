// chat-service/src/chat/chat.service.ts
import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { ClientProxyFactory, Transport } from '@nestjs/microservices';
import { Model, Types } from 'mongoose';
import { Conversation, ConversationDocument } from './schemas/conversation.schema';
import { Message, MessageDocument } from './schemas/message.schema';
import { CHAT_EVENTS } from './events/chat.events';

type LeanMsg = {
  _id: Types.ObjectId;
  conversationId: Types.ObjectId;
  fromUserId: Types.ObjectId;
  toUserId: Types.ObjectId;
  content: string;
  createdAt: Date;
};

@Injectable()
export class ChatService {
  private notifyClient = ClientProxyFactory.create({
    transport: Transport.RMQ,
    options: {
      urls: [process.env.RABBITMQ_URL!],
      queue: process.env.RABBITMQ_NOTIFY_QUEUE!,
      queueOptions: { durable: true },
    },
  });

  constructor(
    @InjectModel(Conversation.name) private conv: Model<ConversationDocument>,
    @InjectModel(Message.name) private msg: Model<MessageDocument>,
  ) {}

  private makeKey(a: string, b: string) {
    // sort deterministically using string value of ObjectId
    const [A, B] = [new Types.ObjectId(a), new Types.ObjectId(b)].sort((x, y) =>
      x.toString().localeCompare(y.toString()),
    );
    return { participants: [A, B] as Types.ObjectId[] };
  }

  async ensureConversation(a: string, b: string) {
    const key = this.makeKey(a, b);
    let doc = await this.conv.findOne(key);
    if (!doc) doc = await this.conv.create(key);
    return doc;
  }

  async sendMessage(fromUserId: string, toUserId: string, content: string) {
    const conv = await this.ensureConversation(fromUserId, toUserId);
    const m = await this.msg.create({
      conversationId: conv._id,
      fromUserId,
      toUserId,
      content,
    });
    await this.conv.updateOne({ _id: conv._id }, { $set: { lastMessageId: m._id } });

    // publish notify event (recipient)
    this.notifyClient.emit(CHAT_EVENTS.MESSAGE_RECEIVED_NOTIFY, {
      toUserId,
      fromUserId,
      conversationId: String(conv._id),
      messageId: String(m._id),
      content,
    });

    return { messageId: String(m._id), conversationId: String(conv._id), createdAt: m.createdAt };
  }

  async viewMessages(userId: string, withUserId: string, cursor?: string) {
    const conv = await this.conv
      .findOne(this.makeKey(userId, withUserId))
      .lean<{ _id: Types.ObjectId } | null>();
    if (!conv) return { items: [], nextCursor: null };

    const filter: any = { conversationId: conv._id };
    if (cursor) filter._id = { $lt: new Types.ObjectId(cursor) };

    const items = await this.msg
      .find(filter)
      .sort({ _id: -1 })
      .limit(50)
      .lean<LeanMsg[]>(); // tell TS the shape

    const nextCursor = items.length === 50 ? String(items[49]._id) : null;

    return {
      items: items.map((i) => ({
        id: String(i._id),
        fromUserId: String(i.fromUserId),
        toUserId: String(i.toUserId),
        content: i.content,
        createdAt: i.createdAt,
      })),
      nextCursor,
    };
  }
}