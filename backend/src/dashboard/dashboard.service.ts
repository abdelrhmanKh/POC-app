import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class DashboardService {
  constructor(private prisma: PrismaService) {}

  async stats() {
    const [users, events, registrations] = await Promise.all([
      this.prisma.user.count(),
      this.prisma.event.count(),
      this.prisma.registration.count(),
    ]);

    return { users, events, registrations, engagementRate: events ? registrations / events : 0 };
  }
}
