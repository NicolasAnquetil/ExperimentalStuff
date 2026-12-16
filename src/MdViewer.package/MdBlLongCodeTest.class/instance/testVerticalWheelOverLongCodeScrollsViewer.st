tests
testVerticalWheelOverLongCodeScrollsViewer

	self withLongCodeBlockDo: [ :scroller :block :label :viewerSpace |
			| before |
			before := scroller scrollPosition.
			self wheel: (BlVector x: 0 y: -3) over: block in: viewerSpace.
			self deny: scroller scrollPosition equals: before ]