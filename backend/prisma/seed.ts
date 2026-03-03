import { PrismaClient, Role } from '@prisma/client';
import * as bcrypt from 'bcrypt';

const prisma = new PrismaClient();

async function main() {
  const adminPass = await bcrypt.hash('Admin@123', 10);
  const userPass = await bcrypt.hash('User@123', 10);

  await prisma.user.upsert({
    where: { email: 'admin@culture.gov' },
    update: {},
    create: {
      email: 'admin@culture.gov',
      name: 'Platform Admin',
      passwordHash: adminPass,
      role: Role.ADMIN,
    },
  });

  const normalUser = await prisma.user.upsert({
    where: { email: 'user@culture.gov' },
    update: {},
    create: {
      email: 'user@culture.gov',
      name: 'Normal User',
      passwordHash: userPass,
      role: Role.USER,
    },
  });

  const event = await prisma.event.upsert({
    where: { id: 1 },
    update: {},
    create: {
      title: 'Heritage Forum 2026',
      description: 'National forum for cultural preservation and innovation.',
      eventDate: new Date('2026-06-12T18:00:00.000Z'),
      location: 'Riyadh Cultural District',
    },
  });

  await prisma.registration.upsert({
    where: { userId_eventId: { userId: normalUser.id, eventId: event.id } },
    update: {},
    create: { userId: normalUser.id, eventId: event.id },
  });
}

main()
  .then(async () => prisma.$disconnect())
  .catch(async (e) => {
    console.error(e);
    await prisma.$disconnect();
    process.exit(1);
  });
