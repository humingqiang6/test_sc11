# Template for generating repetitive code in Nim
# This template demonstrates how to create macros for repetitive tasks

import macros

# Template for generating multiple similar procedures
template generateProcs(procName: untyped, returnType: untyped, body: untyped) =
  proc `procName`1(): returnType = body
  proc `procName`2(): returnType = body
  proc `procName`3(): returnType = body
  proc `procName`4(): returnType = body
  proc `procName`5(): returnType = body

# Example usage of the template
generateProcs(hello, string, result = "Hello World!")

# Template for generating repetitive variable declarations
template declareVars(baseName: untyped, typeName: untyped, count: static int) =
  when count > 0: var `baseName`1: typeName
  when count > 1: var `baseName`2: typeName
  when count > 2: var `baseName`3: typeName
  when count > 3: var `baseName`4: typeName
  when count > 4: var `baseName`5: typeName

# Example usage of variable declaration template
declareVars(myVar, int, 3)

# Template for generating repetitive case statements
template generateCaseStmt(value: untyped, cases: untyped) =
  case value
  of cases:
    echo "Match found"
  else:
    echo "No match"

# More advanced template for creating getter/setter pairs
macro makeProperty*(name: untyped, typ: typedesc): untyped =
  result = newStmtList()
  # Create private field
  let privateField = ident("m" & $name)
  result.add newVarStmt(privateField, newEmptyNode())
  
  # Create getter
  let getter = newProc(
    name = ident("get" & $name),
    params = @[
      newIdentDefs(ident("self"), newPointerType(ident("auto")))
    ],
    body = newTree(nnkReturnStmt, newDotExpr(newIdentNode("self"), privateField))
  )
  result.add(getter)
  
  # Create setter
  let setter = newProc(
    name = ident("set" & $name),
    params = @[
      newIdentDefs(ident("self"), newPointerType(ident("auto"))),
      newIdentDefs(ident("value"), typ)
    ],
    body = newAssignment(
      newDotExpr(newIdentNode("self"), privateField),
      newIdentNode("value")
    )
  )
  result.add(setter)

# Template for generating repetitive enum and associated functions
macro makeEnumWithOps*(enumName: untyped, elements: varargs[untyped]): untyped =
  result = newStmtList()
  
  # Create the enum
  var enumTypeDef = newNimNode(nnkTypeDef)
  var enumObject = newNimNode(nnkEnumTy)
  enumObject.add(newEmptyNode()) # Empty node for inheritance
  
  for element in elements:
    enumObject.add newIdentDefs(element)
  
  enumTypeDef.add(
    newIdentDefs(enumName, newEmptyNode()),
    enumObject,
    newEmptyNode()
  )
  
  result.add newNimNode(nnkTypeSection).add(enumTypeDef)