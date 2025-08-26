import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { AuthModule } from './auth/auth.module';
import { UsersModule } from './users/users.module';
import { ProfileModule } from './profile/profile.module';
import { ChatModule } from './chat/chat.module';
import { MongoConfig } from './config/mongo.config';

@Module({
  imports: [
    MongooseModule.forRootAsync({ useClass: MongoConfig }),
    AuthModule,
    UsersModule,
    ProfileModule,
    ChatModule, // HTTP façade -> forwards to chat microservice via RMQ
  ],
})
export class AppModule {}