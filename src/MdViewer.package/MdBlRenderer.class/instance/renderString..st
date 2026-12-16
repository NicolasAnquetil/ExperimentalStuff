rendering
renderString: aString

	^ self render: (Microdown parse: aString)