mod TestToJava {

    use Assert.{assertEq, assertTrue}

    import java.lang.Integer
    import java.util.{List => JList}
    import java.util.{Map => JMap}
    import java.util.Optional
    import java.util.{Set => JSet}

    /////////////////////////////////////////////////////////////////////////////
    // Bool                                                                    //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def boolToJava01(): Unit \ Assert =
        let b = ToJava.toJava(true);
        assertEq(expected = true, Bool.booleanValue(b))

    @Test
    def boolToJava02(): Unit \ Assert =
        let b = ToJava.toJava(false);
        assertEq(expected = false, Bool.booleanValue(b))

    /////////////////////////////////////////////////////////////////////////////
    // Int8                                                                    //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def int8ToJava01(): Unit \ Assert =
        let i = ToJava.toJava(0i8);
        assertEq(expected = 0i8, Int8.byteValue(i))

    @Test
    def int8ToJava02(): Unit \ Assert =
        let i = ToJava.toJava(100i8);
        assertEq(expected = 100i8, Int8.byteValue(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int16                                                                   //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def int16ToJava01(): Unit \ Assert =
        let i = ToJava.toJava(0i16);
        assertEq(expected = 0i16, Int16.shortValue(i))

    @Test
    def int16ToJava02(): Unit \ Assert =
        let i = ToJava.toJava(100i16);
        assertEq(expected = 100i16, Int16.shortValue(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int32                                                                   //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def int32ToJava01(): Unit \ Assert =
        let i = ToJava.toJava(0);
        assertEq(expected = 0, Int32.intValue(i))

    @Test
    def int32ToJava02(): Unit \ Assert =
        let i = ToJava.toJava(100);
        assertEq(expected = 100, Int32.intValue(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int64                                                                   //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def int64ToJava01(): Unit \ Assert =
        let i = ToJava.toJava(0i64);
        assertEq(expected = 0i64, Int64.longValue(i))

    @Test
    def int64ToJava02(): Unit \ Assert =
        let i = ToJava.toJava(100i64);
        assertEq(expected = 100i64, Int64.longValue(i))

    /////////////////////////////////////////////////////////////////////////////
    // Float32                                                                 //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def float32ToJava01(): Unit \ Assert =
        let d = ToJava.toJava(0.0f32);
        assertEq(expected = 0.0f32, Float32.floatValue(d))

    @Test
    def float32ToJava02(): Unit \ Assert =
        let d = ToJava.toJava(100.0f32);
        assertEq(expected = 100.0f32, Float32.floatValue(d))

    /////////////////////////////////////////////////////////////////////////////
    // Float64                                                                 //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def float64ToJava01(): Unit \ Assert =
        let d = ToJava.toJava(0.0f64);
        assertEq(expected = 0.0f64, Float64.doubleValue(d))

    @Test
    def float64ToJava02(): Unit \ Assert =
        let d = ToJava.toJava(100.0f64);
        assertEq(expected = 100.0f64, Float64.doubleValue(d))

    /////////////////////////////////////////////////////////////////////////////
    // BigInt                                                                  //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def bigIntToJava01(): Unit \ Assert =
        let i = ToJava.toJava(0ii);
        assertEq(expected = 0ii, i)

    @Test
    def bigIntToJava02(): Unit \ Assert =
        let i = ToJava.toJava(100ii);
        assertEq(expected = 100ii, i)

    /////////////////////////////////////////////////////////////////////////////
    // BigDecimal                                                              //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def bigDecimalToJava01(): Unit \ Assert =
        let d = ToJava.toJava(0.0ff);
        assertEq(expected = 0.0ff, d)

    @Test
    def bigDecimalToJava02(): Unit \ Assert =
        let d = ToJava.toJava(100.0ff);
        assertEq(expected = 100.0ff, d)

    /////////////////////////////////////////////////////////////////////////////
    // Char                                                                    //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def charToJava01(): Unit \ Assert =
        let c = ToJava.toJava('0');
        assertEq(expected = '0', Char.charValue(c))

    @Test
    def charToJava02(): Unit \ Assert =
        let c = ToJava.toJava('a');
        assertEq(expected = 'a', Char.charValue(c))

    /////////////////////////////////////////////////////////////////////////////
    // String                                                                  //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def stringToJava01(): Unit \ Assert =
        let s = ToJava.toJava("");
        assertEq(expected = "", s)

    @Test
    def stringToJava02(): Unit \ Assert =
        let s = ToJava.toJava("hello world!");
        assertEq(expected = "hello world!", s)

    /////////////////////////////////////////////////////////////////////////////
    // Chain                                                                   //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def chainToJava01(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava((Chain.empty() : Chain[String]));
        assertTrue(JList.of().equals(l))

    @Test
    def chainToJava02(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Chain.singleton("one"));
        assertTrue(JList.of("one").equals(l))

    @Test
    def chainToJava03(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Chain.cons("one", Chain.singleton("two")));
        assertTrue(JList.of("one", "two").equals(l))

    /////////////////////////////////////////////////////////////////////////////
    // List                                                                    //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def listToJava01(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava((Nil : List[String]));
        assertTrue(JList.of().equals(l))

    @Test
    def listToJava02(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(List#{"one"});
        assertTrue(JList.of("one").equals(l))

    @Test
    def listToJava03(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(List#{"one", "two"});
        assertTrue(JList.of("one", "two").equals(l))

    /////////////////////////////////////////////////////////////////////////////
    // Map                                                                     //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def mapToJava01(): Unit \ {Assert, IO} =
        let m: JMap[String, String] = ToJava.toJava((Map#{} : Map[String, String]));
        assertTrue(JMap.of().equals(m))

    @Test
    def mapToJava02(): Unit \ {Assert, IO} =
        let m: JMap[String, String] = ToJava.toJava(Map#{"a" => "one"});
        assertTrue(JMap.of("a", "one").equals(m))

    @Test
    def mapToJava03(): Unit \ {Assert, IO} =
        let m: JMap[String, String] = ToJava.toJava(Map#{"a" => "one", "b" => "two"});
        assertTrue(JMap.of("a", "one", "b", "two").equals(m))

    /////////////////////////////////////////////////////////////////////////////
    // Nec                                                                     //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def necToJava01(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Nec.singleton("one"));
        assertTrue(JList.of("one").equals(l))

    @Test
    def necToJava02(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Nec.cons("one", Nec.singleton("two")));
        assertTrue(JList.of("one", "two").equals(l))

    /////////////////////////////////////////////////////////////////////////////
    // Nel                                                                     //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def nelToJava01(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Nel.singleton("one"));
        assertTrue(JList.of("one").equals(l))

    @Test
    def nelToJava02(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Nel.cons("one", Nel.singleton("two")));
        assertTrue(JList.of("one", "two").equals(l))

    /////////////////////////////////////////////////////////////////////////////
    // Set                                                                     //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def setToJava01(): Unit \ {Assert, IO} =
        let s: JSet[String] = ToJava.toJava((Set#{} : Set[String]));
        assertTrue(JSet.of().equals(s))

    @Test
    def setToJava02(): Unit \ {Assert, IO} =
        let s: JSet[String] = ToJava.toJava(Set#{"one"});
        assertTrue(JSet.of("one").equals(s))

    @Test
    def setToJava03(): Unit \ {Assert, IO} =
        let s: JSet[String] = ToJava.toJava(Set#{"one", "two"});
        assertTrue(JSet.of("one", "two").equals(s))

    /////////////////////////////////////////////////////////////////////////////
    // Vector                                                                  //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def vectorToJava01(): Unit \ {Assert, IO} =
        let v: JList[String] = ToJava.toJava((Vector#{} : Vector[String]));
        assertTrue(JList.of().equals(v))

    @Test
    def vectorToJava02(): Unit \ {Assert, IO} =
        let v: JList[String] = ToJava.toJava(Vector#{"one"});
        assertTrue(JList.of("one").equals(v))

    @Test
    def vectorToJava03(): Unit \ {Assert, IO} =
        let v: JList[String] = ToJava.toJava(Vector#{"one", "two"});
        assertTrue(JList.of("one", "two").equals(v))

    /////////////////////////////////////////////////////////////////////////////
    // Option                                                                  //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def optionToJava01(): Unit \ {Assert, IO} =
        let o: Optional[String] = ToJava.toJava((None: Option[String]));
        assertTrue(Optional.empty().equals(o))

    @Test
    def optionToJava02(): Unit \ {Assert, IO} =
        let o: Optional[String] = ToJava.toJava(Some("one"));
        assertTrue(Optional.of("one").equals(o))

    @Test
    def optionToJava03(): Unit \ {Assert, IO} =
        let o: Optional[Integer] = ToJava.toJava(Some(42));
        assertEq(expected = 42, Int32.intValue(o.get()))

    /////////////////////////////////////////////////////////////////////////////
    // Order                                                                   //
    /////////////////////////////////////////////////////////////////////////////

    enum Color with Eq, Order, ToString {
        case Red
        case Green
        case Blue
    }

    instance ToJava[Color] {
        type Out = String
        pub def toJava(c: Color): String = match c {
            case Color.Red   => "red"
            case Color.Green => "green"
            case Color.Blue  => "blue"
        }
    }

    @Test
    def setOrderToJava01(): Unit \ {Assert, IO} =
        let s: JSet[String] = ToJava.toJava(Set#{Color.Blue, Color.Red, Color.Green});
        assertTrue(JList.of("red", "green", "blue").equals(JList.copyOf(s)))

    @Test
    def setOrderToJava02(): Unit \ {Assert, IO} =
        let s: JSet[Integer] = ToJava.toJava(Set#{3, 1, 2});
        let l: List[Int32] = FromJava.fromJava(JList.copyOf(s));
        assertEq(expected = 1 :: 2 :: 3 :: Nil, l)

    @Test
    def mapOrderToJava01(): Unit \ {Assert, IO} =
        let m: JMap[String, Integer] = ToJava.toJava(Map#{Color.Blue => 3, Color.Red => 1, Color.Green => 2});
        let l: List[Int32] = FromJava.fromJava(JList.copyOf(m.values()));
        assertEq(expected = 1 :: 2 :: 3 :: Nil, l)

    /////////////////////////////////////////////////////////////////////////////
    // Nested                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def nestedToJava01(): Unit \ {Assert, IO} =
        let l: JList[JList[String]] = ToJava.toJava(List#{List#{"one", "two"}, Nil});
        assertTrue(JList.of(JList.of("one", "two"), JList.of()).equals(l))

    @Test
    def nestedToJava02(): Unit \ {Assert, IO} =
        let l: JList[Optional[String]] = ToJava.toJava(Some("one") :: None :: Nil);
        assertTrue(JList.of(Optional.of("one"), Optional.empty()).equals(l))

    @Test
    def nestedToJava03(): Unit \ {Assert, IO} =
        let o: Optional[JList[String]] = ToJava.toJava(Some(Vector#{"one"}));
        assertTrue(Optional.of(JList.of("one")).equals(o))

    @Test
    def nestedToJava04(): Unit \ {Assert, IO} =
        let s: JSet[JList[String]] = ToJava.toJava(Set#{List#{"one"}, List#{"one", "two"}});
        assertTrue(JSet.of(JList.of("one"), JList.of("one", "two")).equals(s))

    @Test
    def nestedToJava05(): Unit \ {Assert, IO} =
        let m: JMap[String, JList[String]] = ToJava.toJava(Map#{"a" => List#{"one"}, "b" => Nil});
        assertTrue(JMap.of("a", JList.of("one"), "b", JList.of()).equals(m))

    @Test
    def nestedToJava06(): Unit \ {Assert, IO} =
        let l: JList[String] = ToJava.toJava(Color.Green :: Color.Red :: Nil);
        assertTrue(JList.of("green", "red").equals(l))

    @Test
    def nestedToJava07(): Unit \ {Assert, IO} =
        let l: JList[JList[JList[String]]] = ToJava.toJava(List#{List#{List#{"one"}}});
        assertTrue(JList.of(JList.of(JList.of("one"))).equals(l))

}
