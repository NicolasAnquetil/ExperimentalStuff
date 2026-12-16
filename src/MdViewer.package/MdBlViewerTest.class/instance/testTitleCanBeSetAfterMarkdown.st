tests
testTitleCanBeSetAfterMarkdown

	| viewer |
	viewer := MdBlViewer new
		          markdown: '# Hello';
		          title: 'Late';
		          yourself.
	self assert: viewer space title equals: 'Late'