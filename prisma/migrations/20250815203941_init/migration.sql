-- CreateTable
CREATE TABLE "public"."Contratantes" (
    "id" SERIAL NOT NULL,
    "nome_empresa" TEXT NOT NULL,
    "logo_url" TEXT,
    "cnpj" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "telefone" TEXT,
    "endereco" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Contratantes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Usuarios" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "senha_hash" TEXT NOT NULL,
    "contratante_id" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Usuarios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Projetos" (
    "id" SERIAL NOT NULL,
    "nome_projeto" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "contratante_id" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Projetos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Contratadas" (
    "id" SERIAL NOT NULL,
    "nome_empresa" TEXT NOT NULL,
    "cnpj" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Contratadas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Projeto_Contratadas" (
    "projeto_id" INTEGER NOT NULL,
    "contratada_id" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Projeto_Contratadas_pkey" PRIMARY KEY ("projeto_id","contratada_id")
);

-- CreateTable
CREATE TABLE "public"."Etapa_projeto" (
    "id" SERIAL NOT NULL,
    "nome_etapa" TEXT NOT NULL,
    "ordem" INTEGER NOT NULL,
    "status" TEXT NOT NULL,
    "projeto_id" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Etapa_projeto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Entrega" (
    "id" SERIAL NOT NULL,
    "titulo" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "responsavel" TEXT NOT NULL,
    "etapa_id" INTEGER NOT NULL,
    "contratada_id" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Entrega_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Documentos" (
    "id" SERIAL NOT NULL,
    "nome_arquivo" TEXT NOT NULL,
    "uploader_id" INTEGER NOT NULL,
    "entrega_id" INTEGER,
    "projeto_id" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Documentos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Assinaturas" (
    "id" SERIAL NOT NULL,
    "status" TEXT NOT NULL,
    "etapa_id" INTEGER NOT NULL,
    "usuario_id" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Assinaturas_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Contratantes_cnpj_key" ON "public"."Contratantes"("cnpj");

-- CreateIndex
CREATE UNIQUE INDEX "Contratantes_email_key" ON "public"."Contratantes"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Usuarios_email_key" ON "public"."Usuarios"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Contratadas_cnpj_key" ON "public"."Contratadas"("cnpj");

-- AddForeignKey
ALTER TABLE "public"."Usuarios" ADD CONSTRAINT "Usuarios_contratante_id_fkey" FOREIGN KEY ("contratante_id") REFERENCES "public"."Contratantes"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Projetos" ADD CONSTRAINT "Projetos_contratante_id_fkey" FOREIGN KEY ("contratante_id") REFERENCES "public"."Contratantes"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Projeto_Contratadas" ADD CONSTRAINT "Projeto_Contratadas_projeto_id_fkey" FOREIGN KEY ("projeto_id") REFERENCES "public"."Projetos"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Projeto_Contratadas" ADD CONSTRAINT "Projeto_Contratadas_contratada_id_fkey" FOREIGN KEY ("contratada_id") REFERENCES "public"."Contratadas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Etapa_projeto" ADD CONSTRAINT "Etapa_projeto_projeto_id_fkey" FOREIGN KEY ("projeto_id") REFERENCES "public"."Projetos"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Entrega" ADD CONSTRAINT "Entrega_etapa_id_fkey" FOREIGN KEY ("etapa_id") REFERENCES "public"."Etapa_projeto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Entrega" ADD CONSTRAINT "Entrega_contratada_id_fkey" FOREIGN KEY ("contratada_id") REFERENCES "public"."Contratadas"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Documentos" ADD CONSTRAINT "Documentos_uploader_id_fkey" FOREIGN KEY ("uploader_id") REFERENCES "public"."Usuarios"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Documentos" ADD CONSTRAINT "Documentos_entrega_id_fkey" FOREIGN KEY ("entrega_id") REFERENCES "public"."Entrega"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Documentos" ADD CONSTRAINT "Documentos_projeto_id_fkey" FOREIGN KEY ("projeto_id") REFERENCES "public"."Projetos"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Assinaturas" ADD CONSTRAINT "Assinaturas_etapa_id_fkey" FOREIGN KEY ("etapa_id") REFERENCES "public"."Etapa_projeto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Assinaturas" ADD CONSTRAINT "Assinaturas_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "public"."Usuarios"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
