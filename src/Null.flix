///
/// Functions for handling `null` values from Java.
///
pub mod Null {

    import java.util.Objects

    ///
    /// Returns `true` if `x` is `null`.
    ///
    /// A value of a primitive type is never `null`.
    ///
    pub def isNull(x: a): Bool = match Reflect.reflectValue(x) {
        case Reflect.JvmValue.JvmObject(obj) => Objects.isNull(obj)
        case _                               => false
    }

    ///
    /// Returns `None` if `x` is `null`, and `Some(x)` otherwise.
    ///
    pub def toOption(x: a): Option[a] =
        if (isNull(x)) None else Some(x)

    ///
    /// Returns `Err(e)` if `x` is `null`, and `Ok(x)` otherwise.
    ///
    pub def toResult(e: e, x: a): Result[e, a] =
        if (isNull(x)) Err(e) else Ok(x)

    ///
    /// Returns `d` if `x` is `null`, and `x` otherwise.
    ///
    pub def getWithDefault(d: a, x: a): a =
        if (isNull(x)) d else x

}
