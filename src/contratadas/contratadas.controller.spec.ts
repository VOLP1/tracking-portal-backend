import { Test, TestingModule } from '@nestjs/testing';
import { ContratadasController } from './contratadas.controller';
import { ContratadasService } from './contratadas.service';

describe('ContratadasController', () => {
  let controller: ContratadasController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [ContratadasController],
      providers: [ContratadasService],
    }).compile();

    controller = module.get<ContratadasController>(ContratadasController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
