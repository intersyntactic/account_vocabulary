import 'package:is_account_vocabulary/bot_pool.dart';
import 'package:is_account_vocabulary/is_account_vocabulary.dart';
import 'package:test/test.dart';

void main() {
  group('Account', () {
    test('round-trips', () {
      final account = Account.parse('some-bot')!;
      expect(decodeAccount(encodeAccount(account)), account);
    });

    test('refuses an invalid name', () {
      expect(() => decodeAccount('Not Valid'), throwsFormatException);
    });
  });

  group('BotPool', () {
    test('round-trips', () {
      final pool = BotPool.parse('teams')!;
      expect(decodeBotPool(encodeBotPool(pool)), pool);
    });

    test('refuses an invalid name', () {
      expect(() => decodeBotPool('Teams Pool'), throwsFormatException);
    });
  });
}
