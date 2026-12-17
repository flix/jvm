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
    /// Returns `Some(x)` if `x` is non-null. Otherwise returns `None`.
    ///
    pub def toOption(x: a): Option[a] =
        if (isNull(x)) None else Some(x)

    ///
    /// Returns `Ok(x)` if `x` is non-null. Otherwise returns `Err(e)`.
    ///
    pub def toResult(e: e, x: a): Result[e, a] =
        if (isNull(x)) Err(e) else Ok(x)

    ///
    /// Returns `x` if `x` is non-null. Otherwise returns `d`.
    ///
    pub def getWithDefault(d: a, x: a): a =
        if (isNull(x)) d else x

}
