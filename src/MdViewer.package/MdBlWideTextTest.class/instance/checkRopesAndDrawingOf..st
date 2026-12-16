helpers
checkRopesAndDrawingOf: aMarkdownString
	"Answer nothing; assert that the viewer's unshown space has no Array-backed rope leaf, then show it, settle and draw it (a measurement crash would block #settle, hence the order)."

	| viewer viewerSpace |
	viewer := MdBlViewer newOnString: aMarkdownString.
	viewerSpace := viewer space.
	self assertEmpty: (self arrayLeavesInTextsOf: viewerSpace root).
	viewerSpace host: self host.
	[
		viewerSpace show.
		viewerSpace settle.
		self assertEmpty: (self arrayLeavesInTextsOf: viewerSpace root).
		self assert: viewerSpace root exportAsForm extent equals: viewerSpace root extent ] ensure: [ viewerSpace close ]