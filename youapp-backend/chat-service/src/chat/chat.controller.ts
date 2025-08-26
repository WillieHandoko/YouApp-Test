import { Controller } from '@nestjs/common';
import { MessagePattern, Payload, Ctx, RmqContext } from '@nestjs/microservices';
import { ChatService } from './chat.service';

@Controller()
export class ChatController {
  constructor(private readonly svc: ChatService) {}

  @MessagePattern('chat.send')
  async send(@Payload() data: any, @Ctx() ctx: RmqContext) {
    const res = await this.svc.sendMessage(data.fromUserId, data.toUserId, data.content);
    const ch = ctx.getChannelRef(); ch.ack(ctx.getMessage());
    return res;
  }

  @MessagePattern('chat.view')
  async view(@Payload() data: any, @Ctx() ctx: RmqContext) {
    const res = await this.svc.viewMessages(data.userId, data.withUserId, data.cursor);
    const ch = ctx.getChannelRef(); ch.ack(ctx.getMessage());
    return res;
  }
}