tests
testOnStringWithTitleUsesTheGivenTitle

	self assert: (MdBlViewer newOnString: '# Hello' withTitle: 'Greeting') space title equals: 'Greeting'