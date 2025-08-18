// src/prisma/prisma.service.ts

import { Injectable, OnModuleInit, OnApplicationShutdown } from '@nestjs/common';
import { PrismaClient } from '@prisma/client';

@Injectable()
export class PrismaService
  extends PrismaClient
  implements OnModuleInit, OnApplicationShutdown
{
  async onModuleInit() {
    // Conecta ao banco de dados quando o módulo é inicializado
    await this.$connect();
  }

  async onApplicationShutdown(signal?: string) {
    // Desconecta do banco de dados quando a aplicação é encerrada
    await this.$disconnect();
  }
}