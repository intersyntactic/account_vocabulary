# Changelog

## 0.3.0

- `decodeAccount` and `decodeBotPool` refuse with is_refusal_vocabulary's
  `Refusal` instead of a bare `FormatException`. A `Refusal` is still a
  `FormatException`, so an `on FormatException` catch still catches it. Its
  words come only from an enum in this package, so no text a sender wrote
  can reach the message. They read `` `account` is not an account `` and
  `` `botPool` is not a bot pool ``.
- Breaking: the optional `field` argument of both decoders, a run-time
  string that reached the message, becomes an optional `RefusablePart`. A
  caller reading the value from another key passes a part from its own
  enum naming that key: `decodeAccount(json.raw('goesAs'), Part.goesAs)`.
  A dotted path such as `rules[3].goesAs` can no longer be named.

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
