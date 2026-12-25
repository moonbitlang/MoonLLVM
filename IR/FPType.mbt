// ====================================================================
// FPType && FPTypeEnum
// ====================================================================

///|
pub trait FPType: PrimitiveType {
  fn asFPTypeEnum(Self) -> FPTypeEnum

  /// Return the width of the mantissa of this type. 
  fn getFPMantissaWidth(Self) -> Int32 = _
}

///|
impl Eq for &FPType with fn equal(self, other) {
  self.asFPTypeEnum() == other.asFPTypeEnum()
}

///|
#derive(Eq)
pub enum FPTypeEnum {
  HalfType(HalfType)
  BFloatType(BFloatType)
  FloatType(FloatType)
  DoubleType(DoubleType)
  FP128Type(FP128Type)
}

///|
pub fn FPTypeEnum::asTypeClass(self : FPTypeEnum) -> &Type {
  match self {
    HalfType(t) => (t : &Type)
    BFloatType(t) => t
    FloatType(t) => t
    DoubleType(t) => t
    FP128Type(t) => t
  }
}

///|
pub fn FPTypeEnum::asFPTypeClass(self : FPTypeEnum) -> &FPType {
  match self {
    HalfType(t) => (t : &FPType)
    BFloatType(t) => t
    FloatType(t) => t
    DoubleType(t) => t
    FP128Type(t) => t
  }
}

///|
pub fn FPTypeEnum::getFPMantissaWidth(self : FPTypeEnum) -> Int32 {
  match self {
    HalfType(_) => 11
    BFloatType(_) => 8
    FloatType(_) => 24
    DoubleType(_) => 53
    FP128Type(_) => 113
  }
}

///|
pub fn FPTypeEnum::getBitWidth(self : Self) -> Int32 {
  PrimitiveType::getBitWidth(self.asFPTypeClass())
}

///|
impl FPType with fn getFPMantissaWidth(self) {
  self.asFPTypeEnum().getFPMantissaWidth()
}

///|
pub impl Show for FPTypeEnum with fn output(self, logger) {
  match self {
    HalfType(v0) => {
      logger.write_string("HalfType(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    BFloatType(v0) => {
      logger.write_string("BFloatType(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    FloatType(v0) => {
      logger.write_string("FloatType(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    DoubleType(v0) => {
      logger.write_string("DoubleType(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    FP128Type(v0) => {
      logger.write_string("FP128Type(")
      logger.write_object(v0)
      logger.write_string(")")
    }
  }
}
