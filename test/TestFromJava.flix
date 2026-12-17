mod TestFromJava {

    use Assert.{assertTrue, assertEq}
    import java.lang.Integer
    import java.util.ArrayList
    import java.util.HashMap
    import java.util.HashSet
    import java.util.{Map => JMap}
    import java.util.Optional
    import java.util.{Set => JSet}
    import java.util.{List => JList}
    import java.lang.{String => JString}
    import java.math.BigInteger
    import java.math.BigDecimal

    /////////////////////////////////////////////////////////////////////////////
    // Bool                                                                    //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def boolFromJava01(): Unit \ Assert =
        let b = Bool.valueOf(true);
        assertEq(expected = true, FromJava.fromJava(b))

    @Test
    def boolFromJava02(): Unit \ Assert =
        let b = Bool.valueOf(false);
        assertEq(expected = false, FromJava.fromJava(b))

    /////////////////////////////////////////////////////////////////////////////
    // Int8                                                                    //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def int8FromJava01(): Unit \ Assert =
        let i = Int8.valueOf(0i8);
        assertEq(expected = 0i8, FromJava.fromJava(i))

    @Test
    def int8FromJava02(): Unit \ Assert =
        let i = Int8.valueOf(100i8);
        assertEq(expected = 100i8, FromJava.fromJava(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int16                                                                   //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def int16FromJava01(): Unit \ Assert =
        let i = Int16.valueOf(0i16);
        assertEq(expected = 0i16, FromJava.fromJava(i))

    @Test
    def int16FromJava02(): Unit \ Assert =
        let i = Int16.valueOf(100i16);
        assertEq(expected = 100i16, FromJava.fromJava(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int32                                                                   //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def int32FromJava01(): Unit \ Assert =
        let i = Int32.valueOf(0);
        assertEq(expected = 0, FromJava.fromJava(i))

    @Test
    def int32FromJava02(): Unit \ Assert =
        let i = Int32.valueOf(100);
        assertEq(expected = 100, FromJava.fromJava(i))

    /////////////////////////////////////////////////////////////////////////////
    // Int64                                                                   //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def int64FromJava01(): Unit \ Assert =
        let i = Int64.valueOf(0i64);
        assertEq(expected = 0i64, FromJava.fromJava(i))

    @Test
    def int64FromJava02(): Unit \ Assert =
        let i = Int64.valueOf(100i64);
        assertEq(expected = 100i64, FromJava.fromJava(i))

    /////////////////////////////////////////////////////////////////////////////
    // Float32                                                                 //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def float32FromJava01(): Unit \ Assert =
        let d = Float32.valueOf(0.0f32);
        assertEq(expected = 0.0f32, FromJava.fromJava(d))

    @Test
    def float32FromJava02(): Unit \ Assert =
        let d = Float32.valueOf(100.0f32);
        assertEq(expected = 100.0f32, FromJava.fromJava(d))

    /////////////////////////////////////////////////////////////////////////////
    // Float64                                                                 //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def float64FromJava01(): Unit \ Assert =
        let d = Float64.valueOf(0.0f64);
        assertEq(expected = 0.0f64, FromJava.fromJava(d))

    @Test
    def float64FromJava02(): Unit \ Assert =
        let d = Float64.valueOf(100.0f64);
        assertEq(expected = 100.0f64, FromJava.fromJava(d))

    /////////////////////////////////////////////////////////////////////////////
    // BigInt                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def bigIntFromJava01(): Unit \ Assert =
        let i = BigInteger.valueOf(0i64);
        assertEq(expected = 0ii, FromJava.fromJava(i))

    @Test
    def bigIntFromJava02(): Unit \ Assert =
        let i = BigInteger.valueOf(100i64);
        assertEq(expected = 100ii, FromJava.fromJava(i))

    /////////////////////////////////////////////////////////////////////////////
    // BigDecimal                                                              //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def bigDecimalFromJava01(): Unit \ Assert =
        let d = BigDecimal.valueOf(0i64);
        assertEq(expected = 0.0ff, FromJava.fromJava(d))

    @Test
    def bigDecimalFromJava02(): Unit \ Assert =
        let d = BigDecimal.valueOf(100i64);
        assertEq(expected = 100.0ff, FromJava.fromJava(d))

    /////////////////////////////////////////////////////////////////////////////
    // Char                                                                    //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def charFromJava01(): Unit \ Assert =
        let c = Char.valueOf('0');
        assertEq(expected = '0', FromJava.fromJava(c))

    @Test
    def charFromJava02(): Unit \ Assert =
        let c = Char.valueOf('a');
        assertEq(expected = 'a', FromJava.fromJava(c))

    /////////////////////////////////////////////////////////////////////////////
    // String                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def stringFromJava01(): Unit \ Assert + IO =
        let s = JString.valueOf(true);
        assertEq(expected = "true", FromJava.fromJava(s))

    @Test
    def stringFromJava02(): Unit \ Assert + IO =
        let s = JString.valueOf(false);
        assertEq(expected = "false", FromJava.fromJava(s))

    /////////////////////////////////////////////////////////////////////////////
    // Chain                                                                   //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def chainFromJava01(): Unit \ Assert + IO =
        let l = JList.of();
        assertEq(expected = (Chain.empty(): Chain[String]), (FromJava.fromJava(l): Chain[String]))

    @Test
    def chainFromJava02(): Unit \ Assert + IO =
        let l = JList.of("one");
        assertEq(expected = Chain.singleton("one"), (FromJava.fromJava(l): Chain[String]))

    @Test
    def chainFromJava03(): Unit \ Assert + IO =
        let l = JList.of("one", "two");
        assertEq(expected = List.toChain(List#{"one", "two"}), (FromJava.fromJava(l): Chain[String]))

    /////////////////////////////////////////////////////////////////////////////
    // List                                                                     //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def listFromJava01(): Unit \ Assert + IO =
        let l = JList.of();
        assertEq(expected = (Nil: List[String]), (FromJava.fromJava(l): List[String]))

    @Test
    def listFromJava02(): Unit \ Assert + IO =
        let l = JList.of("one");
        assertEq(expected = List#{"one"}, (FromJava.fromJava(l): List[String]))

    @Test
    def listFromJava03(): Unit \ Assert + IO =
        let l = JList.of("one", "two");
        assertEq(expected = List#{"one", "two"}, (FromJava.fromJava(l): List[String]))

    /////////////////////////////////////////////////////////////////////////////
    // Map                                                                     //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def mapFromJava01(): Unit \ Assert + IO =
        let m = JMap.of();
        assertEq(expected = Map#{}, (FromJava.fromJava(m): Map[String, String]))

    @Test
    def mapFromJava02(): Unit \ Assert + IO =
        let m = JMap.of("a", "one");
        assertEq(expected = Map#{"a" => "one"}, (FromJava.fromJava(m): Map[String, String]))

    @Test
    def mapFromJava03(): Unit \ Assert + IO =
        let m = JMap.of("a", "one", "b", "two");
        assertEq(expected = Map#{"a" => "one", "b" => "two"}, (FromJava.fromJava(m): Map[String, String]))

    /////////////////////////////////////////////////////////////////////////////
    // Set                                                                     //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def setFromJava01(): Unit \ Assert + IO =
        let s = JSet.of();
        assertEq(expected = Set#{}, (FromJava.fromJava(s): Set[String]))

    @Test
    def setFromJava02(): Unit \ Assert + IO =
        let s = JSet.of("one");
        assertEq(expected = Set#{"one"}, (FromJava.fromJava(s): Set[String]))

    @Test
    def setFromJava03(): Unit \ Assert + IO =
        let s = JSet.of("one", "two");
        assertEq(expected = Set#{"one", "two"}, (FromJava.fromJava(s): Set[String]))

    /////////////////////////////////////////////////////////////////////////////
    // Vector                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def vectorFromJava01(): Unit \ Assert + IO =
        let v = JList.of();
        assertEq(expected = Vector#{}, (FromJava.fromJava(v): Vector[String]))

    @Test
    def vectorFromJava02(): Unit \ Assert + IO =
        let v = JList.of("one");
        assertEq(expected = Vector#{"one"}, (FromJava.fromJava(v): Vector[String]))

    @Test
    def vectorFromJava03(): Unit \ Assert + IO =
        let v = JList.of("one", "two");
        assertEq(expected = Vector#{"one", "two"}, (FromJava.fromJava(v): Vector[String]))

    /////////////////////////////////////////////////////////////////////////////
    // Option                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def optionFromJava01(): Unit \ Assert + IO =
        let o: Optional[String] = Optional.empty();
        assertEq(expected = None, (FromJava.fromJava(o): Option[String]))

    @Test
    def optionFromJava02(): Unit \ Assert + IO =
        let o: Optional[String] = Optional.of("one");
        assertEq(expected = Some("one"), (FromJava.fromJava(o): Option[String]))

    @Test
    def optionFromJava03(): Unit \ Assert + IO =
        let o: Optional[Integer] = Optional.of(Int32.valueOf(42));
        assertEq(expected = Some(42), (FromJava.fromJava(o): Option[Int32]))

    /////////////////////////////////////////////////////////////////////////////
    // Mutation                                                                //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def listMutation01(): Unit \ Assert + IO =
        let l: ArrayList[String] = new ArrayList();
        discard l.add("one");
        let view: JList[String] = checked_cast(l);
        let before: List[String] = FromJava.fromJava(view);
        discard l.add("two");
        assertEq(expected = List#{"one"}, before)

    @Test
    def setMutation01(): Unit \ Assert + IO =
        let s: HashSet[String] = new HashSet();
        discard s.add("one");
        let view: JSet[String] = checked_cast(s);
        let before: Set[String] = FromJava.fromJava(view);
        discard s.add("two");
        assertEq(expected = Set#{"one"}, before)

    @Test
    def mapMutation01(): Unit \ Assert + IO =
        let m: HashMap[String, String] = new HashMap();
        discard m.put("a", "one");
        let view: JMap[String, String] = checked_cast(m);
        let before: Map[String, String] = FromJava.fromJava(view);
        discard m.put("b", "two");
        assertEq(expected = Map#{"a" => "one"}, before)

    /////////////////////////////////////////////////////////////////////////////
    // Nested                                                                  //
    /////////////////////////////////////////////////////////////////////////////

    @Test
    def nestedFromJava01(): Unit \ Assert + IO =
        let l = JList.of(JList.of("one", "two"), JList.of());
        assertEq(expected = List#{List#{"one", "two"}, Nil}, (FromJava.fromJava(l): List[List[String]]))

    @Test
    def nestedFromJava02(): Unit \ Assert + IO =
        let l: JList[Optional[String]] = JList.of(Optional.of("one"), Optional.empty());
        assertEq(expected = Some("one") :: None :: Nil, (FromJava.fromJava(l): List[Option[String]]))

    @Test
    def nestedFromJava03(): Unit \ Assert + IO =
        let o: Optional[JList[String]] = Optional.of(JList.of("one"));
        assertEq(expected = Some(Vector#{"one"}), (FromJava.fromJava(o): Option[Vector[String]]))

    @Test
    def nestedFromJava04(): Unit \ Assert + IO =
        let s = JSet.of(JList.of("one"), JList.of("one", "two"));
        assertEq(expected = Set#{List#{"one"}, List#{"one", "two"}}, (FromJava.fromJava(s): Set[List[String]]))

    @Test
    def nestedFromJava05(): Unit \ Assert + IO =
        let m = JMap.of("a", JList.of("one"), "b", JList.of());
        assertEq(expected = Map#{"a" => List#{"one"}, "b" => Nil}, (FromJava.fromJava(m): Map[String, List[String]]))

    @Test
    def nestedRoundTrip01(): Unit \ Assert + IO =
        let m = Map#{1 => Some(List#{1.5, 2.5}), 2 => None};
        assertEq(expected = m, (FromJava.fromJava(ToJava.toJava(m)): Map[Int32, Option[List[Float64]]]))

}
