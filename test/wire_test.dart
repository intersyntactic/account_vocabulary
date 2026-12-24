import 'package:is_account_vocabulary/bot_pool.dart';
import 'package:is_account_vocabulary/is_account_vocabulary.dart';
import 'package:is_refusal_vocabulary/is_refusal_vocabulary.dart';
import 'package:test/test.dart';

void main() {
  group('Account', () {
    test('round-trips', () {
      final account = Account.parse('some-bot')!;
      expect(decodeAccount(encodeAccount(account)), account);
    });

    test('refuses an invalid name', () {
      expect(() => decodeAccount('Not Valid'), throwsA(isA<Refusal>()));
    });

    test('says which part it refused and what it wanted', () {
      expect(
        () => decodeAccount(7),
        throwsA(
          isA<Refusal>().having(
            (r) => r.message,
            'message',
            '`account` is not an account',
          ),
        ),
      );
    });
  });

  group('BotPool', () {
    test('round-trips', () {
      final pool = BotPool.parse('teams')!;
      expect(decodeBotPool(encodeBotPool(pool)), pool);
    });

    test('refuses an invalid name', () {
      expect(() => decodeBotPool('Teams Pool'), throwsA(isA<Refusal>()));
    });

    test('says which part it refused and what it wanted', () {
      expect(
        () => decodeBotPool(7),
        throwsA(
          isA<Refusal>().having(
            (r) => r.message,
            'message',
            '`botPool` is not a bot pool',
          ),
        ),
      );
    });
  });
}
