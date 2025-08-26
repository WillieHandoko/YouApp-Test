import { Module } from '@nestjs/common';
import { NotifyController } from './notify/notify.controller';

@Module({ controllers: [NotifyController] })
export class AppModule {}