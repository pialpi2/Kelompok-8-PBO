// src/main.ts
import { ValidationPipe } from '@nestjs/common';
import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // Global validation pipe untuk DTO
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,           // hanya property DTO diterima
      forbidNonWhitelisted: true, // properti lain ditolak
      transform: true,            // otomatis convert payload ke class
    }),
  );

  await app.listen(3000);
  console.log('Server running on http://localhost:3000');
}

bootstrap();
