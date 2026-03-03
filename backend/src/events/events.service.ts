import { Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { CreateEventDto } from './dto/create-event.dto';

@Injectable()
export class EventsService {
  constructor(private prisma: PrismaService) {}

  list() {
    return this.prisma.event.findMany({ orderBy: { eventDate: 'asc' } });
  }

  detail(id: number) {
    return this.prisma.event.findUnique({ where: { id } });
  }

  create(dto: CreateEventDto) {
    return this.prisma.event.create({ data: { ...dto, eventDate: new Date(dto.eventDate) } });
  }

  async register(eventId: number, userId: number) {
    const event = await this.prisma.event.findUnique({ where: { id: eventId } });
    if (!event) throw new NotFoundException('Event not found');

    const registration = await this.prisma.registration.upsert({
      where: { userId_eventId: { userId, eventId } },
      update: {},
      create: { userId, eventId },
    });

    return {
      registration,
      notification: `User ${userId} registered for ${event.title}`,
    };
  }
}
