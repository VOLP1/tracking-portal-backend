import { Test, TestingModule } from '@nestjs/testing';
import { ContratadasService } from './contratadas.service';

describe('ContratadasService', () => {
  let service: ContratadasService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [ContratadasService],
    }).compile();

    service = module.get<ContratadasService>(ContratadasService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
