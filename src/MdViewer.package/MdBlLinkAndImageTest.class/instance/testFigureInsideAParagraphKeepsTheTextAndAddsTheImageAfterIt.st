tests
testFigureInsideAParagraphKeepsTheTextAndAddsTheImageAfterIt
	| file block |
	file := self newPngFileOfExtent: 3 @ 4.
	block := (MdBlRenderer new renderString: (String streamContents: [ :s |
		s << 'before ![pic](' << file fullName << ') after' ])) children first.
	self assert: block children size equals: 2.
	self assert: block children first class equals: ToLabel.
	self assert: block children first text asString equals: 'before  after'.
	self assert: block children second class equals: ToImage.
	self assert: block children second innerFormImage extent equals: 3 @ 4