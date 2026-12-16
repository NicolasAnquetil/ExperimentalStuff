tests
testFigureRendersAnImageElementWithTheFileForm
	| file document images |
	file := self newPngFileOfExtent: 7 @ 5.
	document := MdBlRenderer new renderString: (String streamContents: [ :s |
		s << '![a picture](' << file fullName << ')' ]).
	images := document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToImage ].
	self assert: images size equals: 1.
	self assert: images first innerFormImage extent equals: 7 @ 5