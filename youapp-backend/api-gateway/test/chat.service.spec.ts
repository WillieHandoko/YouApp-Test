import { ChatService } from '../../chat-service/src/chat/chat.service';

describe('ChatService helpers', () => {
  it('creates conversation key deterministically', () => {
    const svc = new ChatService({} as any, {} as any);
    // @ts-ignore
    const key1 = svc['makeKey']('66a0a9a9a9a9a9a9a9a9a9a1','66a0a9a9a9a9a9a9a9a9a9a2');
    // @ts-ignore
    const key2 = svc['makeKey']('66a0a9a9a9a9a9a9a9a9a9a2','66a0a9a9a9a9a9a9a9a9a9a1');
    expect(String(key1.participants[0])).toBe(String(key2.participants[0]));
  });
});