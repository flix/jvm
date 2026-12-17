/*
 *  Copyright 2024 Stephen Tetley
 *
 * Use of this source code is governed by the Apache 2.0 license
 * that can be found in the LICENSE.md file.
 */

///
/// Trait for types that can be converted from Java, and its instances.
///
/// Nested values are converted as well.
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

    instance FromJava[Option[a]] with FromJava[a] {
        type In = Optional[FromJava.In[a]]
        type Aef = FromJava.Aef[a]
        pub def fromJava(o: Optional[FromJava.In[a]]): Option[a] \ FromJava.Aef[a] = fromOptional(FromJava.fromJava, o)
    }

    instance FromJava[List[a]] with FromJava[a] {
        type In = JList[FromJava.In[a]]
        type Aef = FromJava.Aef[a] + IO
        pub def fromJava(l: JList[FromJava.In[a]]): List[a] \ FromJava.Aef[a] + IO = fromList(FromJava.fromJava, l)
    }

    instance FromJava[Chain[a]] with FromJava[a] {
        type In = JList[FromJava.In[a]]
        type Aef = FromJava.Aef[a] + IO
        pub def fromJava(l: JList[FromJava.In[a]]): Chain[a] \ FromJava.Aef[a] + IO = fromList(FromJava.fromJava, l) |> List.toChain
    }

    instance FromJava[Vector[a]] with FromJava[a] {
        type In = JList[FromJava.In[a]]
        type Aef = FromJava.Aef[a] + IO
        pub def fromJava(l: JList[FromJava.In[a]]): Vector[a] \ FromJava.Aef[a] + IO = fromList(FromJava.fromJava, l) |> List.toVector
    }

    instance FromJava[Set[a]] with FromJava[a], Order[a] {
        type In = JSet[FromJava.In[a]]
        type Aef = FromJava.Aef[a] + IO
        pub def fromJava(s: JSet[FromJava.In[a]]): Set[a] \ FromJava.Aef[a] + IO = fromSet(FromJava.fromJava, s)
    }

    instance FromJava[Map[k, v]] with FromJava[k], FromJava[v], Order[k] {
        type In = JMap[FromJava.In[k], FromJava.In[v]]
        type Aef = FromJava.Aef[k] + FromJava.Aef[v] + IO
        pub def fromJava(m: JMap[FromJava.In[k], FromJava.In[v]]): Map[k, v] \ FromJava.Aef[k] + FromJava.Aef[v] + IO =
            fromMap(FromJava.fromJava, FromJava.fromJava, m)
    }

    ///
    /// Returns `o` as an `Option` with `f` applied to its value.
    ///
    def fromOptional(f: a -> b \ ef, o: Optional[a]): Option[b] \ ef =
        if (o.isPresent()) Some(f(o.get())) else None

    ///
    /// Returns the elements of `l` as a list with `f` applied to every element.
    ///
    def fromList(f: a -> b \ ef, l: JList[a]): List[b] \ ef + IO =
        let iter = l.iterator();
        List.unfoldWithIter(() -> next(iter) |> Option.map(f))

    ///
    /// Returns the elements of `s` as a set with `f` applied to every element.
    ///
    def fromSet(f: a -> b \ ef, s: JSet[a]): Set[b] \ ef + IO with Order[b] =
        let iter = s.iterator();
        Set.unfoldWithIter(() -> next(iter) |> Option.map(f))

    ///
    /// Returns the bindings of `m` as a map with `f` applied to every key and `g` to every value.
    ///
    def fromMap(f: k1 -> k2 \ ef1, g: v1 -> v2 \ ef2, m: JMap[k1, v1]): Map[k2, v2] \ ef1 + ef2 + IO with Order[k2] =
        let iter = m.entrySet().iterator();
        Map.unfoldWithIter(() -> next(iter) |> Option.map(e -> (f(e.getKey()), g(e.getValue()))))

    ///
    /// Returns `Some(x)` if `iter` has a next element `x`. Otherwise returns `None`.
    ///
    def next(iter: JIterator[a]): Option[a] \ IO =
        if (iter.hasNext()) Some(iter.next()) else None

}
