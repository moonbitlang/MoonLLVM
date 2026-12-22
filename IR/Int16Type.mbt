// ====================================================================
// Int16Type
// ====================================================================

///|
/// Int16Type
///
/// - See LLVM: `Type::getInt16Ty`.
///
/// ```mbt check
/// test {
///   let ctx = @IR.Context::new()
///   inspect(ctx.getInt16Ty(), content="i16")
/// }
/// ```
#derive(Eq, Hash)
pub struct Int16Type {
  ctx : Context
}

///|
fn Int16Type::new(ctx : Context) -> Int16Type {
  Int16Type::{ ctx, }
}

///|
pub fn Int16Type::getExtendedType(self : Int16Type) -> Int32Type {
  self.getContext().getInt32Ty()
}

///|
pub impl Show for Int16Type with fn output(_, logger : &Logger) {
  logger.write_string("i16")
}

///|
pub impl Type for Int16Type with fn asTypeEnum(self) -> TypeEnum {
  TypeEnum::Int16Type(self)
}

///|
pub impl Type for Int16Type with fn getContext(self) -> Context {
  self.ctx
}

///|
pub impl IntegerType for Int16Type with fn asIntegerTypeEnum(self) -> IntegerTypeEnum {
  Int16Type(self)
}

///|
pub impl PrimitiveType for Int16Type with fn asPrimitiveTypeEnum(self) -> PrimitiveTypeEnum {
  Int16Type(self)
}
