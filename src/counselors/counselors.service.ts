import { Injectable } from '@nestjs/common';
import { CreateCounselorDto } from './dto/create-counselor.dto';
import { UpdateCounselorDto } from './dto/update-counselor.dto';

@Injectable()
export class CounselorsService {
  create(createCounselorDto: CreateCounselorDto) {
    return 'This action adds a new counselor';
  }

  findAll() {
    return `This action returns all counselors`;
  }

  findOne(id: number) {
    return `This action returns a #${id} counselor`;
  }

  update(id: number, updateCounselorDto: UpdateCounselorDto) {
    return `This action updates a #${id} counselor`;
  }

  remove(id: number) {
    return `This action removes a #${id} counselor`;
  }
}
