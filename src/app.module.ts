import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { ContratadasModule } from './contratadas/contratadas.module';

@Module({
  imports: [ContratadasModule],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
