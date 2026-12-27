/// One of the person's accounts on an outside platform, by name, such as
/// `some-account`: the name of one row in a driver's credentials table. Never
/// the secret: the driver holds that, so it reaches neither a tool nor the
/// logbook.
final class Account {
  const Account._(this.name);

  /// [raw] as an account's name, or null unless it is lowercase letters,
  /// digits, `-` and `_`.
  static Account? parse(String raw) =>
      _name.hasMatch(raw) ? Account._(raw) : null;

  final String name;

  @override
  bool operator ==(Object other) => other is Account && other.name == name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => name;
}

final _name = RegExp(r'^[a-z0-9][a-z0-9_-]*$');
