tests
testHorizontalWheelRevealsEndOfLine

	self withLongCodeBlockDo: [ :scroller :block :label :viewerSpace |
			self deny: label bounds inSpace bounds right <= block bounds inSpace bounds right.
			self wheel: (BlVector x: 300 y: 0) over: block in: viewerSpace.
			self assert: label bounds inSpace bounds right <= block bounds inSpace bounds right ]