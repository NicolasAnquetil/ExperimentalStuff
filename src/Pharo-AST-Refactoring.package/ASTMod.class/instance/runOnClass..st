running
runOnClass: aClass

	aClass methods clone do: [ :m |
		self runOnCompiledMethod: m
	]