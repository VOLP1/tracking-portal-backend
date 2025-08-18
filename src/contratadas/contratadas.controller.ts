// src/contratadas/contratadas.controller.ts
import { Controller, Get, Post, Body } from '@nestjs/common';
import { ContratadasService } from './contratadas.service';
import { CreateContratadaDto } from './dto/create-contratada.dto';

@Controller('contratadas')
export class ContratadasController {
  constructor(private readonly contratadasService: ContratadasService) {}

  @Post() // Rota para criar: POST /contratadas
  create(@Body() createContratadaDto: CreateContratadaDto) {
    return this.contratadasService.create(createContratadaDto);
  }

  @Get() // Rota para listar: GET /contratadas
  findAll() {
    return this.contratadasService.findAll();
  }
}