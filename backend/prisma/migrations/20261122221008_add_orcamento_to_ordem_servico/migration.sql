/*
  Warnings:

  - A unique constraint covering the columns `[orcamento_id]` on the table `ordens_servico` will be added. If there are existing duplicate values, this will fail.

*/
-- AlterTable
ALTER TABLE "ordens_servico" ADD COLUMN     "orcamento_id" INTEGER;

-- CreateIndex
CREATE UNIQUE INDEX "ordens_servico_orcamento_id_key" ON "ordens_servico"("orcamento_id");

-- AddForeignKey
ALTER TABLE "ordens_servico" ADD CONSTRAINT "ordens_servico_orcamento_id_fkey" FOREIGN KEY ("orcamento_id") REFERENCES "orcamentos"("id") ON DELETE SET NULL ON UPDATE CASCADE;
