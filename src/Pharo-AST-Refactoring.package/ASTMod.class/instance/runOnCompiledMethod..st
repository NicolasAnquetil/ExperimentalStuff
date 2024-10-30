running
runOnCompiledMethod: aCompiledMethod

	| ast |
	changed := false.
	ast := aCompiledMethod ast.
	ast acceptVisitor: self.
	changed ifTrue: [ aCompiledMethod methodClass compile: ast formattedCode classified: #tests ]