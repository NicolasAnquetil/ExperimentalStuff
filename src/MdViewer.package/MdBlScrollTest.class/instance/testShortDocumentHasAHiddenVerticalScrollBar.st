tests
testShortDocumentHasAHiddenVerticalScrollBar

	| viewerSpace bar |
	viewerSpace := (MdBlViewer newOnString: 'short') space.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	[
		bar := self verticalBarOf: viewerSpace.
		self assert: bar visibility equals: BlVisibility hidden ] ensure: [ viewerSpace close ]