tests
testCodeBlockIsNoWiderThanViewer

	self withLongCodeBlockDo: [ :scroller :block :label :viewerSpace |
		self assert: block bounds inSpace bounds width <= scroller bounds inSpace bounds width ]