import { Body, Controller, Get, Post, Put, Req, UseGuards } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { AuthGuard } from '@nestjs/passport';
import { ProfileService } from './profile.service';
import { CreateProfileDto, UpdateProfileDto } from './dto/create-profile.dto';

@ApiTags('profile')
@ApiBearerAuth()
@UseGuards(AuthGuard('jwt'))
@Controller()
export class ProfileController {
  constructor(private svc: ProfileService) {}

  // c) Create Profile
  @Post('api/createProfile')
  create(@Req() req: any, @Body() dto: CreateProfileDto) {
    return this.svc.create(req.user.userId ?? req.user.sub, dto);
  }

  // d) Get Profile
  @Post('api/getProfile')
  get(@Req() req: any) {
    return this.svc.get(req.user.userId ?? req.user.sub);
  }

  // e) Update Profile
  @Put('api/updateProfile')
  update(@Req() req: any, @Body() dto: UpdateProfileDto) {
    return this.svc.update(req.user.userId ?? req.user.sub, dto);
  }
}