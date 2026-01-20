import { Test, TestingModule } from '@nestjs/testing';
import { CounselorsController } from './counselors.controller';
import { CounselorsService } from './counselors.service';

describe('CounselorsController', () => {
  let controller: CounselorsController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [CounselorsController],
      providers: [CounselorsService],
    }).compile();

    controller = module.get<CounselorsController>(CounselorsController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
