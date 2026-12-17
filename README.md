# is_account_vocabulary

`Account`: one of the person's accounts on an outside platform, by name,
such as `some-bot`: the name of one row in a driver's credentials table.
Never the secret: the driver holds that, so it reaches neither a tool nor
the logbook. `Account.parse` returns null unless the name is lowercase
letters, digits, `-` and `_`, starting with a letter or digit.

`encodeAccount` / `decodeAccount` carry it as a JSON string. A decode
throws a `FormatException` naming the field, never the refused value.

`BotPool`: a pool of bot accounts, by name, such as `teams`, that a
trajectory leases one bot from. A rule names the pool, never the bot, since
it is written before any bot is leased. `BotPool.parse` takes the same names
as `Account.parse`, and `encodeBotPool` / `decodeBotPool` carry it as a JSON
string the same way. It is a separate import:

```dart
import 'package:is_account_vocabulary/bot_pool.dart';
```

It holds types and does nothing, and depends on nothing but `dart:core`.
