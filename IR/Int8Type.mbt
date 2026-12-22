// ====================================================================
// Int8Type
// ====================================================================

///|
/// Int8Type
///
/// - See LLVM: `Type::getInt8Ty`.
///
/// ```mbt check
/// test {
///   let ctx = @IR.Context::new()
///   inspect(ctx.getInt8Ty(), content="i8")
/// }
/// ```
#derive(Eq, Hash)
pub struct Int8Type {
  ctx : Context
}

///|
fn Int8Type::new(ctx : Context) -> Int8Type {
  Int8Type::{ ctx, }
}

///|
pub fn Int8Type::getExtendedType(self : Int8Type) -> Int16Type {
  self.getContext().getInt16Ty()
}

///|
pub impl Show for Int8Type with fn output(_, logger : &Logger) {
  logger.write_string("i8")
}

///|
pub impl Type for Int8Type with fn asTypeEnum(self) -> TypeEnum {
  TypeEnum::Int8Type(self)
}

///|
pub impl Type for Int8Type with fn getContext(self) -> Context {
  self.ctx
}

///|
pub impl IntegerType for Int8Type with fn asIntegerTypeEnum(self) -> IntegerTypeEnum {
  Int8Type(self)
}

///|
pub impl PrimitiveType for Int8Type with fn asPrimitiveTypeEnum(self) -> PrimitiveTypeEnum {
  Int8Type(self)
}
