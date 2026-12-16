tests
testOnStringBuildsAScrollerOverTheDocumentTitledMarkdown

	| viewer scroller |
	viewer := MdBlViewer newOnString: '# Hello'.
	self assert: viewer space title equals: 'Markdown'.
	scroller := viewer space root children first.
	self assert: scroller class equals: ToScrollableElement.
	self assert: scroller children size equals: 1.
	self assert: scroller children first children first text asString equals: 'Hello'