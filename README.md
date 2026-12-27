# picoruby-securerandom

A subset of CRuby's `securerandom` standard library, for
[PicoRuby](https://github.com/picoruby/picoruby): `random_bytes` and
`hex`.

Like CRuby's `SecureRandom`, it takes its bytes from `Random.urandom`,
which `picoruby-random` provides: the OS on POSIX, the hardware RNG on a
microcontroller.

## Installation

```ruby
conf.gem github: 'minishibakobo/picoruby-securerandom', checksum_hash: '<commit SHA>'
```

## Dependencies

- `picoruby-random`

## Usage

```ruby
require 'securerandom'

SecureRandom.random_bytes        # => 16 random bytes (String), like CRuby's default
SecureRandom.random_bytes(32)    # => 32 random bytes

SecureRandom.hex                 # => 32-character lowercase hex string (16 bytes)
SecureRandom.hex(64)             # => 128-character lowercase hex string (64 bytes)
```

| Method | Behavior |
|---|---|
| `SecureRandom.random_bytes(n = 16)` | `n` random bytes from `Random.urandom`, a binary String |
| `SecureRandom.hex(n = 16)` | `n` random bytes, encoded as `2*n` lowercase hex characters |

`hex` builds its output one byte at a time (`String#getbyte` +
`SecureRandom::HEX_DIGITS` lookup) rather than `unpack1("H*")`, since
that needs `mruby-pack`, which this gem doesn't require.

## Testing

The repository is a project of [`pico`](https://github.com/minishibakobo/picoruby-selfhost). The versions are in
`pico.yml` and `pico.lock`.

```console
picorake test   # or rake test
```

`test/` runs on the installed PicoRuby. The hardware RNG of a microcontroller is not tested.

## License

MIT
