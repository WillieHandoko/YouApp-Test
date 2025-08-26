import { ProfileService } from '../src/profile/profile.service';

test('zodiac derivation', async () => {
  const svc = new ProfileService({} as any);
  // @ts-ignore
  const computed = (svc as any).compute({ birthday: '1995-08-28' });
  expect(computed.westernZodiac).toBe('Virgo');
  expect(computed.chineseZodiac).toBe('Pig');
});