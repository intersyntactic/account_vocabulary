import 'package:checked_json/checked_json.dart';

import 'account.dart';

// Account

Object? encodeAccount(Account account) => account.name;

/// [json] as an account, refused at the path the caller read it from: a
/// caller passes `allows.value('goesAs')` and a refusal names `allows.goesAs`.
Account decodeAccount(JsonValue json) =>
    json.asParsed(Account.parse, const WantedPhrase('an account'));
