/*
 *  Copyright 2023 Stephen Tetley
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for types that can be converted to Java, and its instances.
///
/// Converts one layer: values inside a collection or an `Option` are not converted.
///
pub mod ToJava {

    import java.lang.{Boolean, Byte, Character, Double, Float, Integer, Long, Short}
    import java.math.BigInteger
    import java.util.ArrayList
    import java.util.Comparator
    import java.util.{List => JList}
    import java.util.{Map => JMap}
    import java.util.Optional
    import java.util.{Set => JSet}
    import java.util.TreeMap
    import java.util.TreeSet

    ///
    /// Trait for types that can be converted to Java.
    ///
    pub trait ToJava[t: Type] {

        ///
        /// The Java type that `t` is converted to.
        ///
        type Out: Type

        ///
        /// The effect of the conversion.
        ///
        type Aef: Eff = {}

        ///
        /// Returns `x` converted to Java.
        ///
        pub def toJava(x: t): ToJava.Out[t] \ ToJava.Aef[t]

    }

    instance ToJava[Bool] {
        type Out = Boolean
        pub def toJava(b: Bool): Boolean = Bool.valueOf(b)
    }

    instance ToJava[Int8] {
        type Out = Byte
        pub def toJava(i: Int8): Byte = Int8.valueOf(i)
    }

    instance ToJava[Int16] {
        type Out = Short
        pub def toJava(i: Int16): Short = Int16.valueOf(i)
    }

    instance ToJava[Int32] {
        type Out = Integer
        pub def toJava(i: Int32): Integer = Int32.valueOf(i)
    }

    instance ToJava[Int64] {
        type Out = Long
        pub def toJava(i: Int64): Long = Int64.valueOf(i)
    }

    instance ToJava[Float32] {
        type Out = Float
        pub def toJava(d: Float32): Float = Float32.valueOf(d)
    }

    instance ToJava[Float64] {
        type Out = Double
        pub def toJava(d: Float64): Double = Float64.valueOf(d)
    }

    instance ToJava[BigInt] {
        type Out = BigInteger
        pub def toJava(i: BigInt): BigInteger = i
    }

    instance ToJava[BigDecimal] {
        type Out = BigDecimal
        pub def toJava(d: BigDecimal): BigDecimal = d
    }

    instance ToJava[Char] {
        type Out = Character
        pub def toJava(c: Char): Character = Char.valueOf(c)
    }

    instance ToJava[String] {
        type Out = String
        pub def toJava(s: String): String = s
    }

    instance ToJava[Option[a]] {
        type Out = Optional[a]
        type Aef = IO
        pub def toJava(o: Option[a]): Optional[a] \ IO = match o {
            case None    => Optional.empty()
            case Some(x) => Optional.of(x)
        }
    }

    instance ToJava[List[a]] {
        type Out = JList[a]
        type Aef = IO
        pub def toJava(l: List[a]): JList[a] \ IO = toList(l)
    }

    instance ToJava[Chain[a]] {
        type Out = JList[a]
        type Aef = IO
        pub def toJava(c: Chain[a]): JList[a] \ IO = toList(c)
    }

    instance ToJava[Vector[a]] {
        type Out = JList[a]
        type Aef = IO
        pub def toJava(v: Vector[a]): JList[a] \ IO = toList(v)
    }

    instance ToJava[Nel[a]] {
        type Out = JList[a]
        type Aef = IO
        pub def toJava(l: Nel[a]): JList[a] \ IO = toList(l)
    }

    instance ToJava[Nec[a]] {
        type Out = JList[a]
        type Aef = IO
        pub def toJava(l: Nec[a]): JList[a] \ IO = toList(l)
    }

    instance ToJava[Set[a]] with Order[a] {
        type Out = JSet[a]
        type Aef = IO
        pub def toJava(s: Set[a]): JSet[a] \ IO = toSet(s)
    }

    instance ToJava[Map[k, v]] with Order[k] {
        type Out = JMap[k, v]
        type Aef = IO
        pub def toJava(m: Map[k, v]): JMap[k, v] \ IO = toMap(m)
    }

    ///
    /// Returns a comparator that follows the order on `a`.
    ///
    def comparator(): Comparator[a] \ IO with Order[a] =
        new Comparator[a] {
            def compare(_this: Comparator[a], x: a, y: a): Int32 = Order.compare(x, y) |> Comparison.toInt32
        }

    ///
    /// Returns the elements of `xs` as a new `ArrayList`.
    ///
    def toList(xs: c): JList[a] \ IO + ForEach.Aef[c] with ForEach[c] where ForEach.Elm[c] ~ a =
        let l: ArrayList[a] = new ArrayList();
        foreach (x <- xs) {
            discard l.add(x)
        };
        checked_cast(l)

    ///
    /// Returns the elements of `s` as a new `TreeSet` that follows the order on `a`.
    ///
    def toSet(s: Set[a]): JSet[a] \ IO with Order[a] =
        let order: Comparator[a] = comparator();
        let r: TreeSet[a] = new TreeSet(order);
        Set.forEach(x -> discard r.add(x), s);
        checked_cast(r)

    ///
    /// Returns the bindings of `m` as a new `TreeMap` that follows the order on `k`.
    ///
    def toMap(m: Map[k, v]): JMap[k, v] \ IO with Order[k] =
        let order: Comparator[k] = comparator();
        let r: TreeMap[k, v] = new TreeMap(order);
        Map.forEach((k, v) -> discard r.put(k, v), m);
        checked_cast(r)

}
