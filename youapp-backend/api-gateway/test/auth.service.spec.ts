import { Test } from '@nestjs/testing';
import { AuthService } from '../src/auth/auth.service';
import { UsersService } from '../src/users/users.service';
import { JwtService } from '@nestjs/jwt';

describe('AuthService', () => {
  let service: AuthService;
  const users = {
    findByEmail: jest.fn(),
    findByUsername: jest.fn(),
    create: jest.fn()
  } as any;

  beforeEach(async () => {
    const mod = await Test.createTestingModule({
      providers: [AuthService,
        { provide: UsersService, useValue: users },
        { provide: JwtService, useValue: { signAsync: jest.fn().mockResolvedValue('token') } }],
    }).compile();
    service = mod.get(AuthService);
  });

  it('registers a new user', async () => {
    users.findByEmail.mockResolvedValue(null);
    users.findByUsername.mockResolvedValue(null);
    users.create.mockResolvedValue({ _id: '1', email: 'a@a.com', username: 'abc' });
    const res = await service.register({ email: 'a@a.com', username: 'abc', password: 'password' });
    expect(res.username).toBe('abc');
  });
});