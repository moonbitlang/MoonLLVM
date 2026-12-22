///|
using @either {type Either}

///|
using @int8 {type Int8}

///|
using @uint8 {type UInt8}

///|
priv struct ValueUIDAssigner {
  mut val : UInt64
}

///|
let valueUIDAssigner : ValueUIDAssigner = { val: 0, }

///|
fn ValueUIDAssigner::assign(self : ValueUIDAssigner) -> UInt64 {
  let oid = self.val
  self.val += 1
  oid
}

// ====================================================
// NumberArray & NumberArrayEnum
// ====================================================

///|
#derive(Eq, Hash)
pub struct Int8Array(Array[Int8])

///|
#derive(Eq, Hash)
pub struct Int16Array(Array[Int16])

///|
#derive(Eq, Hash)
pub struct Int32Array(Array[Int32])

///|
#derive(Eq, Hash)
pub struct Int64Array(Array[Int64])

///|
#derive(Eq, Hash)
pub struct UInt8Array(Array[UInt8])

///|
#derive(Eq, Hash)
pub struct UInt16Array(Array[UInt16])

///|
#derive(Eq, Hash)
pub struct UInt32Array(Array[UInt32])

///|
#derive(Eq, Hash)
pub struct UInt64Array(Array[UInt64])

///|
#derive(Eq, Hash)
pub struct FloatArray(Array[Float])

///|
#derive(Eq, Hash)
pub struct DoubleArray(Array[Double])

///|
pub fn Int8Array::from(data : Array[Int8]) -> Int8Array {
  Int8Array(data)
}

///|
pub fn Int8Array::iter(self : Int8Array) -> Iter[Int8] {
  let Int8Array(data) = self
  data.iter()
}

///|
pub fn Int8Array::length(self : Int8Array) -> Int32 {
  let Int8Array(data) = self
  data.length()
}

///|
pub fn Int16Array::from(data : Array[Int16]) -> Int16Array {
  Int16Array(data)
}

///|
pub fn Int16Array::iter(self : Int16Array) -> Iter[Int16] {
  let Int16Array(data) = self
  data.iter()
}

///|
pub fn Int16Array::length(self : Int16Array) -> Int32 {
  let Int16Array(data) = self
  data.length()
}

///|
pub fn Int32Array::from(data : Array[Int32]) -> Int32Array {
  Int32Array(data)
}

///|
pub fn Int32Array::iter(self : Int32Array) -> Iter[Int32] {
  let Int32Array(data) = self
  data.iter()
}

///|
pub fn Int32Array::length(self : Int32Array) -> Int32 {
  let Int32Array(data) = self
  data.length()
}

///|
pub fn Int64Array::from(data : Array[Int64]) -> Int64Array {
  Int64Array(data)
}

///|
pub fn Int64Array::iter(self : Int64Array) -> Iter[Int64] {
  let Int64Array(data) = self
  data.iter()
}

///|
pub fn Int64Array::length(self : Int64Array) -> Int32 {
  let Int64Array(data) = self
  data.length()
}

///|
pub fn UInt8Array::from(data : Array[UInt8]) -> UInt8Array {
  UInt8Array(data)
}

///|
pub fn UInt8Array::iter(self : UInt8Array) -> Iter[UInt8] {
  let UInt8Array(data) = self
  data.iter()
}

///|
pub fn UInt8Array::length(self : UInt8Array) -> Int32 {
  let UInt8Array(data) = self
  data.length()
}

///|
pub fn UInt16Array::from(data : Array[UInt16]) -> UInt16Array {
  UInt16Array(data)
}

///|
pub fn UInt16Array::iter(self : UInt16Array) -> Iter[UInt16] {
  let UInt16Array(data) = self
  data.iter()
}

///|
pub fn UInt16Array::length(self : UInt16Array) -> Int32 {
  let UInt16Array(data) = self
  data.length()
}

///|
pub fn UInt32Array::from(data : Array[UInt32]) -> UInt32Array {
  UInt32Array(data)
}

///|
pub fn UInt32Array::iter(self : UInt32Array) -> Iter[UInt32] {
  let UInt32Array(data) = self
  data.iter()
}

///|
pub fn UInt32Array::length(self : UInt32Array) -> Int32 {
  let UInt32Array(data) = self
  data.length()
}

///|
pub fn UInt64Array::from(data : Array[UInt64]) -> UInt64Array {
  UInt64Array(data)
}

///|
pub fn UInt64Array::iter(self : UInt64Array) -> Iter[UInt64] {
  let UInt64Array(data) = self
  data.iter()
}

///|
pub fn UInt64Array::length(self : UInt64Array) -> Int32 {
  let UInt64Array(data) = self
  data.length()
}

///|
pub fn FloatArray::from(data : Array[Float]) -> FloatArray {
  FloatArray(data)
}

///|
pub fn FloatArray::iter(self : FloatArray) -> Iter[Float] {
  let FloatArray(data) = self
  data.iter()
}

///|
pub fn FloatArray::length(self : FloatArray) -> Int32 {
  let FloatArray(data) = self
  data.length()
}

///|
pub fn DoubleArray::from(data : Array[Double]) -> DoubleArray {
  DoubleArray(data)
}

///|
pub fn DoubleArray::iter(self : DoubleArray) -> Iter[Double] {
  let DoubleArray(data) = self
  data.iter()
}

///|
pub fn DoubleArray::length(self : DoubleArray) -> Int32 {
  let DoubleArray(data) = self
  data.length()
}

///|
#derive(Eq, Hash)
pub enum NumberArrayEnum {
  Int8Array(Int8Array)
  Int16Array(Int16Array)
  Int32Array(Int32Array)
  Int64Array(Int64Array)
  UInt8Array(UInt8Array)
  UInt16Array(UInt16Array)
  UInt32Array(UInt32Array)
  UInt64Array(UInt64Array)
  FloatArray(FloatArray)
  DoubleArray(DoubleArray)
}

///|
//fn NumberArrayEnum::length(self : NumberArrayEnum) -> Int {
//  match self {
//    Int8Array(arr) => arr.length()
//    Int16Array(arr) => arr.length()
//    Int32Array(arr) => arr.length()
//    Int64Array(arr) => arr.length()
//    UInt8Array(arr) => arr.length()
//    UInt16Array(arr) => arr.length()
//    UInt32Array(arr) => arr.length()
//    UInt64Array(arr) => arr.length()
//    FloatArray(arr) => arr.length()
//    DoubleArray(arr) => arr.length()
//  }
//}

///|
pub trait NumberArray: Show {
  fn asEnum(Self) -> NumberArrayEnum
}

/////|
//impl NumberArray for Int8Array with asEnum(self) {
//  Int8Array(self)
//}
//
/////|
//impl NumberArray for Int16Array with asEnum(self) {
//  Int16Array(self)
//}
//
/////|
//impl NumberArray for Int32Array with asEnum(self) {
//  Int32Array(self)
//}
//
/////|
//impl NumberArray for Int64Array with asEnum(self) {
//  Int64Array(self)
//}
//
/////|
//impl NumberArray for UInt8Array with asEnum(self) {
//  UInt8Array(self)
//}
//
/////|
//impl NumberArray for UInt16Array with asEnum(self) {
//  UInt16Array(self)
//}
//
/////|
//impl NumberArray for UInt32Array with asEnum(self) {
//  UInt32Array(self)
//}
//
/////|
//impl NumberArray for UInt64Array with asEnum(self) {
//  UInt64Array(self)
//}
//
/////|
//impl NumberArray for FloatArray with asEnum(self) {
//  FloatArray(self)
//}
//
/////|
//impl NumberArray for DoubleArray with asEnum(self) {
//  DoubleArray(self)
//}

///|
pub impl Show for NumberArrayEnum with fn output(self, logger) {
  match self {
    Int8Array(v0) => {
      logger.write_string("Int8Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    Int16Array(v0) => {
      logger.write_string("Int16Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    Int32Array(v0) => {
      logger.write_string("Int32Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    Int64Array(v0) => {
      logger.write_string("Int64Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    UInt8Array(v0) => {
      logger.write_string("UInt8Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    UInt16Array(v0) => {
      logger.write_string("UInt16Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    UInt32Array(v0) => {
      logger.write_string("UInt32Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    UInt64Array(v0) => {
      logger.write_string("UInt64Array(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    FloatArray(v0) => {
      logger.write_string("FloatArray(")
      logger.write_object(v0)
      logger.write_string(")")
    }
    DoubleArray(v0) => {
      logger.write_string("DoubleArray(")
      logger.write_object(v0)
      logger.write_string(")")
    }
  }
}

///|
pub impl Show for Int8Array with fn output(self, logger) {
  logger.write_string("Int8Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for Int16Array with fn output(self, logger) {
  logger.write_string("Int16Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for Int32Array with fn output(self, logger) {
  logger.write_string("Int32Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for Int64Array with fn output(self, logger) {
  logger.write_string("Int64Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for UInt8Array with fn output(self, logger) {
  logger.write_string("UInt8Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for UInt16Array with fn output(self, logger) {
  logger.write_string("UInt16Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for UInt32Array with fn output(self, logger) {
  logger.write_string("UInt32Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for UInt64Array with fn output(self, logger) {
  logger.write_string("UInt64Array(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for FloatArray with fn output(self, logger) {
  logger.write_string("FloatArray(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}

///|
pub impl Show for DoubleArray with fn output(self, logger) {
  logger.write_string("DoubleArray(")
  logger.write_iter(self.0.iter())
  logger.write_string(")")
}
