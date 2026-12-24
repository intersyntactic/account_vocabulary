import 'package:is_refusal_vocabulary/is_refusal_vocabulary.dart';

import 'account.dart';

/// The parts of input this file's decoders read.
enum _AccountPart implements RefusablePart {
  account('account', 'an account');

  const _AccountPart(this.field, this.wanted);

  @override
  final String field;

  @override
  final String wanted;
}

// Account

Object? encodeAccount(Account account) => account.name;

Account decodeAccount(Object? json) =>
    switch (json) {
      final String s => Account.parse(s),
      _ => null,
    } ??
    (throw const Refusal.of(_AccountPart.account));
