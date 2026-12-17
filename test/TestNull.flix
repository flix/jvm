mod TestNull {

    use Assert.{assertEq, assertTrue, assertFalse}

    /////////////////////////////////////////////////////////////////////////////
    // isNull                                                                  //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def isNullUnit01(): Unit \ Assert = assertFalse(Null.isNull(()))

    @Test
    def isNullUnit02(): Unit \ Assert = assertTrue(Null.isNull(unchecked_cast(null as Unit)))

    @Test
    def isNullBool01(): Unit \ Assert = assertFalse(Null.isNull(false))

    @Test
    def isNullChar01(): Unit \ Assert = assertFalse(Null.isNull('a'))

    @Test
    def isNullFloat32_01(): Unit \ Assert = assertFalse(Null.isNull(0.0f32))

    @Test
    def isNullFloat64_01(): Unit \ Assert = assertFalse(Null.isNull(0.0f64))

    @Test
    def isNullInt8_01(): Unit \ Assert = assertFalse(Null.isNull(0i8))

    @Test
    def isNullInt16_01(): Unit \ Assert = assertFalse(Null.isNull(0i16))

    @Test
    def isNullInt32_01(): Unit \ Assert = assertFalse(Null.isNull(0i32))

    @Test
    def isNullInt64_01(): Unit \ Assert = assertFalse(Null.isNull(0i64))

    @Test
    def isNullBigInt01(): Unit \ Assert = assertFalse(Null.isNull(0ii))

    @Test
    def isNullBigInt02(): Unit \ Assert = assertTrue(Null.isNull((checked_cast(null): BigInt)))

    @Test
    def isNullString01(): Unit \ Assert = assertFalse(Null.isNull(""))

    @Test
    def isNullString02(): Unit \ Assert = assertTrue(Null.isNull((checked_cast(null): String)))

    @Test
    def isNullList01(): Unit \ Assert = assertFalse(Null.isNull(1 :: 2 :: Nil))

    @Test
    def isNullList02(): Unit \ Assert = assertTrue(Null.isNull(unchecked_cast(null as List[Int32])))

    /////////////////////////////////////////////////////////////////////////////
    // toOption                                                                //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def toOption01(): Unit \ Assert = assertEq(expected = None, Null.toOption((checked_cast(null): String)))

    @Test
    def toOption02(): Unit \ Assert = assertEq(expected = Some(""), Null.toOption(""))

    @Test
    def toOption03(): Unit \ Assert = assertEq(expected = Some(0), Null.toOption(0))

    /////////////////////////////////////////////////////////////////////////////
    // toResult                                                                //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def toResult01(): Unit \ Assert = assertEq(expected = Err("e"), Null.toResult("e", (checked_cast(null): String)))

    @Test
    def toResult02(): Unit \ Assert = assertEq(expected = Ok(""), Null.toResult("e", ""))

    @Test
    def toResult03(): Unit \ Assert = assertEq(expected = Ok(0), Null.toResult("e", 0))

    /////////////////////////////////////////////////////////////////////////////
    // getWithDefault                                                          //
    /////////////////////////////////////////////////////////////////////////////
    @Test
    def getWithDefault01(): Unit \ Assert = assertEq(expected = "d", Null.getWithDefault("d", (checked_cast(null): String)))

    @Test
    def getWithDefault02(): Unit \ Assert = assertEq(expected = "", Null.getWithDefault("d", ""))

    @Test
    def getWithDefault03(): Unit \ Assert = assertEq(expected = 0, Null.getWithDefault(1, 0))

}
