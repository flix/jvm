/*
 *  Copyright 2024 Stephen Tetley
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for types that can be converted from Java, and its instances.
///
/// Converts one layer: the elements of a collection are not converted.
///
pub mod FromJava {

    import java.lang.{Byte, Character, Double, Float, Integer, Long, Short}
    import java.math.BigInteger
    import java.util.{List => JList}
    import java.util.{Map => JMap}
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
        def loop(acc) =
            if (iter.hasNext())
                loop(iter.next() :: acc)
            else
                List.reverse(acc);
        loop(Nil)

    ///
    /// Returns the elements of `s` as a set that follows the order on `a`.
    ///
    def fromSet(s: JSet[a]): Set[a] \ IO with Order[a] =
        let iter = s.iterator();
        def loop(acc) =
            if (iter.hasNext())
                loop(Set.insert(iter.next(), acc))
            else
                acc;
        loop(Set.empty())

    ///
    /// Returns the bindings of `m` as a map that follows the order on `k`.
    ///
    def fromMap(m: JMap[k, v]): Map[k, v] \ IO with Order[k] =
        let iter = m.entrySet().iterator();
        def loop(acc) =
            if (iter.hasNext()) {
                let e = iter.next();
                loop(Map.insert(e.getKey(), e.getValue(), acc))
            } else
                acc;
        loop(Map.empty())

}
