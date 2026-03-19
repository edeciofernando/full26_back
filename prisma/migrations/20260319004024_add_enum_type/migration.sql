/*
  Warnings:

  - The `combustivel` column on the `carros` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- CreateEnum
CREATE TYPE "Combustiveis" AS ENUM ('FLEX', 'GASOLINA', 'ETANOL', 'DIESEL', 'ELETRICO', 'HIBRIDO');

-- AlterTable
ALTER TABLE "carros" DROP COLUMN "combustivel",
ADD COLUMN     "combustivel" "Combustiveis" NOT NULL DEFAULT 'FLEX';
