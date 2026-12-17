# Flix JVM

A Flix package for Java interoperability.

## Modules

- `Null` — functions that turn a possible `null` from Java into an `Option`, a `Result` or a default value.

## Usage

Add the package to the `flix.toml` of your own project:

```toml
[dependencies]
"github:flix/jvm" = { version = "0.1.0", security = "unrestricted" }
```

The package must be `unrestricted` because it imports Java classes.

Its modules are then available under `jvm`:

```flix
use jvm::Null
import java.lang.System

def main(): Unit \ IO =
    match Null.toOption(System.getProperty("user.home")) {
        case Some(dir) => println("Home directory: ${dir}")
        case None      => println("No home directory")
    }
```

## License

The package is available under the [Apache License, Version 2.0](LICENSE.md).
