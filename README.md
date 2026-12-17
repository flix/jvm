# Flix JVM

A Flix package for Java interoperability.

## Modules

- `Null` — functions that turn a possible `null` from Java into an `Option`, a `Result` or a default value.
- `Box` — a trait for boxing and unboxing values of primitive types.

## Documentation

The API documentation is available at <https://flix.github.io/jvm/>.

## Usage

Add the package to the `flix.toml` of your own project:

```toml
[dependencies]
"github:flix/jvm" = { version = "0.1.0", security = "unrestricted" }
```

The package must be `unrestricted` because it imports Java classes.

## License

The package is available under the [Apache License, Version 2.0](LICENSE.md).
