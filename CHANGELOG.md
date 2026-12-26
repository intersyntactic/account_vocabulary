# Changelog

## 0.3.0

- Breaking: `BotPool`, `encodeBotPool`, `decodeBotPool` and the
  `bot_pool.dart` library are removed. Bot pools are retired: nothing
  leases an account from a pool.
- Breaking: `decodeAccount` takes a checked_json `JsonValue` instead of an
  `Object?` and a `field` string. A caller passes the value as it read it, `allows.value('goesAs')`, and a refusal is a
  `JsonFieldException` naming the whole path it was read from:
  `` `allows.goesAs` is not an account ``. The `field` string, the one
  run-time string that reached a refusal's message, is gone; a refusal's
  words are now the read's own constant keys and a constant phrase.
- is_lint_rules' `no_format_exception_but_refusal` and
  `no_bound_catch_but_refusal` are on.

## 0.2.0

- The package is renamed from `is_sign_in_vocabulary` to
  `is_account_vocabulary`, and `SignIn`, `encodeSignIn` and `decodeSignIn`
  become `Account`, `encodeAccount` and `decodeAccount`. The main library is
  `package:is_account_vocabulary/is_account_vocabulary.dart`; `BotPool` is
  unchanged, at `package:is_account_vocabulary/bot_pool.dart`. A refused
  account reads `account: not an account`. The JSON is unchanged: a bare
  string either way.

## 0.1.4

- `decodeSignIn` and `decodeBotPool` no longer repeat the refused value in
  their `FormatException`: the message is `signIn: not a sign-in` or
  `botPool: not a bot pool`. A sender could paste a token where a name
  goes, and an exception's message reaches logs the logbook's readers
  don't share. The wire format is unchanged.

## 0.1.3

- README: describes `BotPool` and its separate import, and no longer
  claims `is_effects` re-exports `SignIn`.

## 0.1.2

- `BotPool`, `encodeBotPool` and `decodeBotPool` move to a library of their
  own, `package:is_sign_in_vocabulary/bot_pool.dart`, and the main library
  no longer exports them. 0.1.1 exported them from the main library, which
  broke `is_effects` 0.19 and earlier: each imports that library beside its
  own `BotPool`, so the name was ambiguous and would not compile. 0.1.1 is
  retracted.

## 0.1.1 (retracted)

- `BotPool`, with `encodeBotPool` / `decodeBotPool`, moved unchanged from
  `is_effects`: the pool of bot sign-ins a trajectory leases one from.

## 0.1.0

- `SignIn`, with `encodeSignIn` / `decodeSignIn`, moved unchanged from
  `is_effects` 0.14.2, which re-exports it. A package that needs a sign-in
  but not `is_effects`, such as `is_tools_api`, depends on this alone.
