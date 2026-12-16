tests
testLongDocumentHasAVisibleVerticalScrollBar

	| viewerSpace bar |
	viewerSpace := (MdBlViewer newOnString: self markdown) space.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	[
		bar := self verticalBarOf: viewerSpace.
		self assert: bar visibility equals: BlVisibility visible ] ensure: [ viewerSpace close ]