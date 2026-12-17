/*
 *  Copyright 2024 Stephen Tetley
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for types that can be converted from Java, and its instances.
///
/// Converts one layer: values inside a collection or an `Option` are not converted.
///
pub mod FromJava {

    import java.lang.{Boolean, Byte, Character, Double, Float, Integer, Long, Short}
    import java.math.BigInteger
    import java.util.{Iterator => JIterator}
    import java.util.{List => JList}
    import java.util.{Map => JMap}
    import java.util.Optional
    import java.util.{Set => JSet}

    ///
    /// Trait for types that can be converted from Java.
    ///
    pub trait FromJava[t: Type] {

        ///
        /// The Java type that `t` is converted from.
        ///
        type In: Type

        ///
        /// The effect of the conversion.
        ///
        type Aef: Eff = {}

        ///
        /// Returns `x` converted to Flix.
        ///
        pub def fromJava(x: FromJava.In[t]): t \ FromJava.Aef[t]

    }

    instance FromJava[Bool] {
        type In = Boolean
        pub def fromJava(b: Boolean): Bool = Bool.booleanValue(b)
    }

    instance FromJava[Int8] {
        type In = Byte
        pub def fromJava(i: Byte): Int8 = Int8.byteValue(i)
    }

    instance FromJava[Int16] {
        type In = Short
        pub def fromJava(i: Short): Int16 = Int16.shortValue(i)
    }

    instance FromJava[Int32] {
        type In = Integer
        pub def fromJava(i: Integer): Int32 = Int32.intValue(i)
    }

    instance FromJava[Int64] {
        type In = Long
        pub def fromJava(i: Long): Int64 = Int64.longValue(i)
    }

    instance FromJava[Float32] {
        type In = Float
        pub def fromJava(d: Float): Float32 = Float32.floatValue(d)
    }

    instance FromJava[Float64] {
        type In = Double
        pub def fromJava(d: Double): Float64 = Float64.doubleValue(d)
    }

    instance FromJava[BigInt] {
        type In = BigInteger
        pub def fromJava(i: BigInteger): BigInt = i
    }

    instance FromJava[BigDecimal] {
        type In = BigDecimal
        pub def fromJava(d: BigDecimal): BigDecimal = d
    }

    instance FromJava[Char] {
        type In = Character
        pub def fromJava(c: Character): Char = Char.charValue(c)
    }

    instance FromJava[String] {
        type In = String
        pub def fromJava(s: String): String = s
    }

    instance FromJava[Option[a]] {
        type In = Optional[a]
        pub def fromJava(o: Optional[a]): Option[a] =
            if (o.isPresent()) Some(o.get()) else None
    }

    instance FromJava[List[a]] {
        type In = JList[a]
        type Aef = IO
        pub def fromJava(l: JList[a]): List[a] \ IO = fromList(l)
    }

    instance FromJava[Chain[a]] {
        type In = JList[a]
        type Aef = IO
        pub def fromJava(l: JList[a]): Chain[a] \ IO = fromList(l) |> List.toChain
    }

    instance FromJava[Vector[a]] {
        type In = JList[a]
        type Aef = IO
        pub def fromJava(l: JList[a]): Vector[a] \ IO = fromList(l) |> List.toVector
    }

    instance FromJava[Set[a]] with Order[a] {
        type In = JSet[a]
        type Aef = IO
        pub def fromJava(s: JSet[a]): Set[a] \ IO = fromSet(s)
    }

    instance FromJava[Map[k, v]] with Order[k] {
        type In = JMap[k, v]
        type Aef = IO
        pub def fromJava(m: JMap[k, v]): Map[k, v] \ IO = fromMap(m)
    }

    ///
    /// Returns the elements of `l` as a list.
    ///
    def fromList(l: JList[a]): List[a] \ IO =
        let iter = l.iterator();
        List.unfoldWithIter(() -> next(iter))

    ///
    /// Returns the elements of `s` as a set that follows the order on `a`.
    ///
    def fromSet(s: JSet[a]): Set[a] \ IO with Order[a] =
        let iter = s.iterator();
        Set.unfoldWithIter(() -> next(iter))

    ///
    /// Returns the bindings of `m` as a map that follows the order on `k`.
    ///
    def fromMap(m: JMap[k, v]): Map[k, v] \ IO with Order[k] =
        let iter = m.entrySet().iterator();
        Map.unfoldWithIter(() -> next(iter) |> Option.map(e -> (e.getKey(), e.getValue())))

    ///
    /// Returns `Some(x)` if `iter` has a next element `x`. Otherwise returns `None`.
    ///
    def next(iter: JIterator[a]): Option[a] \ IO =
        if (iter.hasNext()) Some(iter.next()) else None

}
