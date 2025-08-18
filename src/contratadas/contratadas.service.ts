// src/contratadas/contratadas.service.ts
import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { CreateContratadaDto } from './dto/create-contratada.dto';

@Injectable()
export class ContratadasService {
  // Injetamos o PrismaService para poder usá-lo
  constructor(private prisma: PrismaService) {}

  // Método para criar uma nova Contratada
  create(createContratadaDto: CreateContratadaDto) {
    return this.prisma.contratadas.create({
      data: createContratadaDto,
    });
  }

  // Método para listar todas as Contratadas
  findAll() {
    return this.prisma.contratadas.findMany();
  }
}