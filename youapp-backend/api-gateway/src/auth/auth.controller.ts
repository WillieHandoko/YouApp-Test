import { Body, Controller, Post } from '@nestjs/common';
import { ApiTags } from '@nestjs/swagger';
import { AuthService } from './auth.service';
import { RegisterDto } from './dto/register.dto';
import { LoginDto } from './dto/login.dto';

@ApiTags('auth')
@Controller()
export class AuthController {
  constructor(private auth: AuthService) {}

  // a) Register
  @Post('api/register')
  register(@Body() dto: RegisterDto) {
    return this.auth.register(dto);
  }

  // b) Login
  @Post('api/login')
  login(@Body() dto: LoginDto) {
    return this.auth.login(dto.email, dto.password);
  }
}