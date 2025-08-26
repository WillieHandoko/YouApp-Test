import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Profile, ProfileDocument } from './schemas/profile.schema';
import { CreateProfileDto, UpdateProfileDto } from './dto/create-profile.dto';
import { calcChineseZodiac, calcWesternZodiac } from './utils/zodiac.util';

@Injectable()
export class ProfileService {
  constructor(@InjectModel(Profile.name) private readonly model: Model<ProfileDocument>) {}

  async create(userId: string, dto: CreateProfileDto) {
    const p = await this.model.findOne({ userId: new Types.ObjectId(userId) });
    if (p) return this.update(userId, dto);

    const doc = new this.model({ userId, ...this.compute(dto) });
    await doc.save();
    return doc.toObject();
  }

  async get(userId: string) {
    const doc = await this.model.findOne({ userId: new Types.ObjectId(userId) }).lean();
    if (!doc) throw new NotFoundException('Profile not found');
    return doc;
  }

  async update(userId: string, dto: UpdateProfileDto) {
    const changes = this.compute(dto);
    const doc = await this.model.findOneAndUpdate(
      { userId: new Types.ObjectId(userId) },
      { $set: changes },
      { new: true, upsert: true }
    ).lean();
    return doc;
  }

  private compute(dto: CreateProfileDto | UpdateProfileDto) {
    const out: any = { ...dto };
    if (dto.birthday) {
      const d = new Date(dto.birthday);
      out.birthday = d;
      out.westernZodiac = calcWesternZodiac(d);
      out.chineseZodiac = calcChineseZodiac(d.getUTCFullYear());
    }
    if (dto.interests) out.interests = dto.interests.map(s => s.trim()).filter(Boolean);
    return out;
  }
}