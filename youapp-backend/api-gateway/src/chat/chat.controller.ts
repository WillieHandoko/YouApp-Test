import { Body, Controller, Post, UseGuards, Req } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { AuthGuard } from '@nestjs/passport';
import { ChatClient } from './chat.client';
import { SendMessageDto } from './dto/send-message.dto';
import { ViewMessagesDto } from './dto/view-messages.dto';
import { lastValueFrom } from 'rxjs';   // <-- add this

@ApiTags('chat')
@ApiBearerAuth()
@UseGuards(AuthGuard('jwt'))
@Controller()
export class ChatController {
  constructor(private readonly chat: ChatClient) {}

  @Post('api/viewMessages')
  async view(@Req() req: any, @Body() dto: ViewMessagesDto) {
    return await lastValueFrom(                      // <-- change
      this.chat.client.send('chat.view', {
        userId: req.user.sub, withUserId: dto.withUserId, cursor: dto.cursor
      })
    );
  }

  @Post('api/sendMessage')
  async send(@Req() req: any, @Body() dto: SendMessageDto) {
    return await lastValueFrom(                      // <-- change
      this.chat.client.send('chat.send', {
        fromUserId: req.user.sub, toUserId: dto.toUserId, content: dto.content
      })
    );
  }
}