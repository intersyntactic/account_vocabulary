# is_account_vocabulary

`Account`: one of the person's accounts on an outside platform, by name,
such as `some-account`: the name of one row in a driver's credentials
table. Never the secret: the driver holds that, so it reaches neither a
tool nor the logbook. `Account.parse` returns null unless the name is
lowercase letters, digits, `-` and `_`, starting with a letter or digit.

`encodeAccount` carries it as a JSON string. `decodeAccount` reads a
checked_json `JsonValue` as the caller read it (`allows.value('goesAs')`)
and refuses with a `JsonFieldException` naming the whole path it was read
from, never the refused value: `` `allows.goesAs` is not an account ``.

It holds types and does nothing, and depends on nothing but `checked_json`.
