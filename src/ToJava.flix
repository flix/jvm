/*
 *  Copyright 2023 Stephen Tetley
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for types that can be converted to Java, and its instances.
///
/// Nested values are converted as well.
///
pub mod ToJava {

    import java.lang.{Boolean, Byte, Character, Double, Float, Integer, Long, Short}
    import java.math.BigInteger
    import java.util.ArrayList
    import java.util.LinkedHashMap
    import java.util.LinkedHashSet
    import java.util.{List => JList}
    import java.util.{Map => JMap}
    import java.util.Optional
    import java.util.{Set => JSet}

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

    instance ToJava[Option[a]] with ToJava[a] {
        type Out = Optional[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(o: Option[a]): Optional[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toOptional(ToJava.toJava, o)
    }

    instance ToJava[List[a]] with ToJava[a] {
        type Out = JList[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(xs: List[a]): JList[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toList(ToJava.toJava, xs)
    }

    instance ToJava[Chain[a]] with ToJava[a] {
        type Out = JList[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(xs: Chain[a]): JList[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toList(ToJava.toJava, xs)
    }

    instance ToJava[Vector[a]] with ToJava[a] {
        type Out = JList[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(xs: Vector[a]): JList[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toList(ToJava.toJava, xs)
    }

    instance ToJava[Nel[a]] with ToJava[a] {
        type Out = JList[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(xs: Nel[a]): JList[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toList(ToJava.toJava, xs)
    }

    instance ToJava[Nec[a]] with ToJava[a] {
        type Out = JList[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(xs: Nec[a]): JList[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toList(ToJava.toJava, xs)
    }

    instance ToJava[Set[a]] with ToJava[a] {
        type Out = JSet[ToJava.Out[a]]
        type Aef = ToJava.Aef[a] + IO
        pub def toJava(s: Set[a]): JSet[ToJava.Out[a]] \ ToJava.Aef[a] + IO = toSet(ToJava.toJava, s)
    }

    instance ToJava[Map[k, v]] with ToJava[k], ToJava[v] {
        type Out = JMap[ToJava.Out[k], ToJava.Out[v]]
        type Aef = ToJava.Aef[k] + ToJava.Aef[v] + IO
        pub def toJava(m: Map[k, v]): JMap[ToJava.Out[k], ToJava.Out[v]] \ ToJava.Aef[k] + ToJava.Aef[v] + IO =
            toMap(ToJava.toJava, ToJava.toJava, m)
    }

    ///
    /// Returns `o` as an `Optional` with `f` applied to its value.
    ///
    def toOptional(f: a -> b \ ef, o: Option[a]): Optional[b] \ ef + IO = match o {
        case None    => Optional.empty()
        case Some(x) => let y = f(x); Optional.of(y)
    }

    ///
    /// Returns the elements of `xs` as a new `ArrayList` with `f` applied to every element.
    ///
    def toList(f: a -> b \ ef, xs: c): JList[b] \ ef + IO + ForEach.Aef[c] with ForEach[c] where ForEach.Elm[c] ~ a =
        let l: ArrayList[b] = new ArrayList();
        foreach (x <- xs) {
            discard l.add(f(x))
        };
        checked_cast(l)

    ///
    /// Returns the elements of `s` as a new `LinkedHashSet` with `f` applied to every element.
    ///
    /// The elements are added in the order on `a`.
    ///
    def toSet(f: a -> b \ ef, s: Set[a]): JSet[b] \ ef + IO =
        let r: LinkedHashSet[b] = new LinkedHashSet();
        Set.forEach(x -> discard r.add(f(x)), s);
        checked_cast(r)

    ///
    /// Returns the bindings of `m` as a new `LinkedHashMap` with `f` applied to every key and `g` to every value.
    ///
    /// The bindings are added in the order on `k1`.
    ///
    def toMap(f: k1 -> k2 \ ef1, g: v1 -> v2 \ ef2, m: Map[k1, v1]): JMap[k2, v2] \ ef1 + ef2 + IO =
        let r: LinkedHashMap[k2, v2] = new LinkedHashMap();
        Map.forEach((k, v) -> {
            let k2 = f(k);
            let v2 = g(v);
            discard r.put(k2, v2)
        }, m);
        checked_cast(r)

}
