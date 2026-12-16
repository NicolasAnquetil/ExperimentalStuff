tests
testFigureInsideBoldIsLiftedOutAfterTheParagraphText

	| file block |
	file := self newPngFileOfExtent: 3 @ 4.
	block := (MdBlRenderer new renderString: (String streamContents: [ :s | s << 'a **b ![pic](' << file fullName << ') c** d' ]))
		         children first.
	self assert: block children size equals: 2.
	self assert: block children first text asString equals: 'a b  c d'.
	self assert: ((block children first text attributesAt: 3) includes: BlFontWeightAttribute bold).
	self assert: block children second class equals: ToImage.
	self assert: block children second innerFormImage extent equals: 3 @ 4