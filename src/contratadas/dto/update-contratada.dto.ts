import { PartialType } from '@nestjs/mapped-types';
import { CreateContratadaDto } from './create-contratada.dto';

export class UpdateContratadaDto extends PartialType(CreateContratadaDto) {}
