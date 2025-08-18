// src/contratadas/contratadas.module.ts
import { Module } from '@nestjs/common';
import { ContratadasService } from './contratadas.service';
import { ContratadasController } from './contratadas.controller';
import { PrismaModule } from '../prisma/prisma.module'; 

@Module({
  imports: [PrismaModule], 
  controllers: [ContratadasController],
  providers: [ContratadasService],
})
export class ContratadasModule {}