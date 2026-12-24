import 'package:checked_json/checked_json.dart';
import 'package:is_account_vocabulary/bot_pool.dart';
import 'package:is_account_vocabulary/is_account_vocabulary.dart';
import 'package:test/test.dart';

/// [json] as the value of `goesAs` in an object under `allows`, read the
/// way a caller reads it.
JsonValue _goesAs(Object? json) => JsonValue.parse({
  'allows': {'goesAs': json},
}).asObject().object('allows').value('goesAs');

/// Matches a [JsonFieldException] whose message is [message].
Matcher _refusal(String message) => throwsA(
  isA<JsonFieldException>().having((e) => e.message, 'message', message),
);

void main() {
  group('Account', () {
    test('round-trips', () {
      final account = Account.parse('some-bot')!;
      expect(decodeAccount(JsonValue.parse(encodeAccount(account))), account);
    });

    test('refuses an invalid name at the path it was read from', () {
      expect(
        () => decodeAccount(_goesAs('Not Valid')),
        _refusal('`allows.goesAs` is not an account'),
      );
    });

    test('refuses a value that is not a string', () {
      expect(
        () => decodeAccount(_goesAs(7)),
        _refusal('`allows.goesAs` is not an account'),
      );
    });
  });

  group('BotPool', () {
    test('round-trips', () {
      final pool = BotPool.parse('teams')!;
      expect(decodeBotPool(JsonValue.parse(encodeBotPool(pool))), pool);
    });

    test('refuses an invalid name at the path it was read from', () {
      expect(
        () => decodeBotPool(_goesAs('Teams Pool')),
        _refusal('`allows.goesAs` is not a bot pool'),
      );
    });
  });
}
