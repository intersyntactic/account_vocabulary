import 'account.dart';

/// Refuses [field] as [what]. Every decode refusal in this file goes
/// through here, and it is never given the refused value: a sender could
/// paste a token where a name goes, and an exception's message ends up in
/// logs with readers the logbook doesn't have. [field] is the label the
/// decoder's caller passed, so a caller must never pass data as it.
Never _refused(String field, String what) =>
    throw FormatException('$field: $what');

/// [json] as a [String].
String _string(Object? json, String field) => switch (json) {
  final String s => s,
  _ => _refused(field, 'not a string'),
};

// Account

Object? encodeAccount(Account account) => account.name;

Account decodeAccount(Object? json, [String field = 'account']) =>
    Account.parse(_string(json, field)) ?? _refused(field, 'not an account');
