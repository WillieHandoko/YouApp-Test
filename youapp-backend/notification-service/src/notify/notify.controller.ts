import { Controller, Logger } from '@nestjs/common';
import { Ctx, MessagePattern, Payload, RmqContext } from '@nestjs/microservices';

@Controller()
export class NotifyController {
  private readonly logger = new Logger('Notify');

  @MessagePattern('message.received') // listen to the event name directly
  async onMessageReceived(@Payload() data: any, @Ctx() ctx: RmqContext) {
    this.logger.log(
      `Notify user ${data.toUserId} new message from ${data.fromUserId}: "${data.content}"`,
    );
    ctx.getChannelRef().ack(ctx.getMessage());
    return true;
  }
}