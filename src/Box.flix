/*
 * Copyright 2024 Joseph Tan
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for primitive types that can be boxed and unboxed, and its instances.
///
pub mod Box {

    import java.lang.{Boolean, Byte, Character, Double, Float, Integer, Long, Short}

    ///
    /// Trait for primitive types that can be boxed and unboxed.
    ///
    pub trait Box[a: Type] {

        ///
        /// The Java type of boxed values of type `a`.
        ///
        type Boxed: Type

        ///
        /// Returns the boxed representation of `x`.
        ///
        pub def box(x: a): Box.Boxed[a]

        ///
        /// Returns the unboxed representation of `x`.
        ///
        /// The value `x` must not be `null`.
        ///
        pub def unbox(x: Box.Boxed[a]): a

    }

    instance Box[Bool] {
        type Boxed = Boolean
        pub def box(x: Bool): Boolean = Bool.valueOf(x)
        pub def unbox(x: Boolean): Bool = Bool.booleanValue(x)
    }

    instance Box[Char] {
        type Boxed = Character
        pub def box(x: Char): Character = Char.valueOf(x)
        pub def unbox(x: Character): Char = Char.charValue(x)
    }

    instance Box[Float32] {
        type Boxed = Float
        pub def box(x: Float32): Float = Float32.valueOf(x)
        pub def unbox(x: Float): Float32 = Float32.floatValue(x)
    }

    instance Box[Float64] {
        type Boxed = Double
        pub def box(x: Float64): Double = Float64.valueOf(x)
        pub def unbox(x: Double): Float64 = Float64.doubleValue(x)
    }

    instance Box[Int8] {
        type Boxed = Byte
        pub def box(x: Int8): Byte = Int8.valueOf(x)
        pub def unbox(x: Byte): Int8 = Int8.byteValue(x)
    }

    instance Box[Int16] {
        type Boxed = Short
        pub def box(x: Int16): Short = Int16.valueOf(x)
        pub def unbox(x: Short): Int16 = Int16.shortValue(x)
    }

    instance Box[Int32] {
        type Boxed = Integer
        pub def box(x: Int32): Integer = Int32.valueOf(x)
        pub def unbox(x: Integer): Int32 = Int32.intValue(x)
    }

    instance Box[Int64] {
        type Boxed = Long
        pub def box(x: Int64): Long = Int64.valueOf(x)
        pub def unbox(x: Long): Int64 = Int64.longValue(x)
    }

}
