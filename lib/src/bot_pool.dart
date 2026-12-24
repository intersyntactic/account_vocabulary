import 'package:is_refusal_vocabulary/is_refusal_vocabulary.dart';

/// A pool of bot accounts, by name, such as `teams`, that a trajectory
/// leases one bot from. A rule names the pool, never the bot, since it is
/// written before any bot is leased.
final class BotPool {
  const BotPool._(this.name);

  /// [raw] as a bot pool's name, or null unless it is lowercase letters,
  /// digits, `-` and `_`.
  static BotPool? parse(String raw) =>
      _name.hasMatch(raw) ? BotPool._(raw) : null;

  final String name;

  @override
  bool operator ==(Object other) => other is BotPool && other.name == name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => name;
}

final _name = RegExp(r'^[a-z0-9][a-z0-9_-]*$');

/// The parts of input this file's decoders read.
enum _BotPoolPart implements RefusablePart {
  botPool('botPool', 'a bot pool');

  const _BotPoolPart(this.field, this.wanted);

  @override
  final String field;

  @override
  final String wanted;
}

Object? encodeBotPool(BotPool pool) => pool.name;

/// [json] as a bot pool, or a refusal of [part]. A caller reading the value
/// from a key other than `botPool` passes its own part, naming that key.
BotPool decodeBotPool(
  Object? json, [
  RefusablePart part = _BotPoolPart.botPool,
]) =>
    switch (json) {
      final String s => BotPool.parse(s),
      _ => null,
    } ??
    (throw Refusal.of(part));
