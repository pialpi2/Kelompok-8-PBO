import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common';
import { CounselorsService } from './counselors.service';
import { CreateCounselorDto } from './dto/create-counselor.dto';
import { UpdateCounselorDto } from './dto/update-counselor.dto';

@Controller('counselors')
export class CounselorsController {
  constructor(private readonly counselorsService: CounselorsService) {}

  @Post()
  create(@Body() createCounselorDto: CreateCounselorDto) {
    return this.counselorsService.create(createCounselorDto);
  }

  @Get()
  findAll() {
    return this.counselorsService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.counselorsService.findOne(+id);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updateCounselorDto: UpdateCounselorDto) {
    return this.counselorsService.update(+id, updateCounselorDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.counselorsService.remove(+id);
  }
}
