running
runOnClass: aClass change: aString

	changeName := aString.
	aClass methods clone do: [ :m |
		self runOnCompiledMethod: m
	]