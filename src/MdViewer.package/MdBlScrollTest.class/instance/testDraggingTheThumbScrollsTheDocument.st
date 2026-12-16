tests
testDraggingTheThumbScrollsTheDocument

	| viewerSpace bar scroller before |
	viewerSpace := (MdBlViewer newOnString: self markdown) space.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	[
		bar := self verticalBarOf: viewerSpace.
		scroller := viewerSpace root children first.
		before := scroller scrollPosition.
		bar thumb dispatchEvent: BlPullStartEvent new.
		bar thumb dispatchEvent: (BlPullEvent new
				 currentPosition: bar thumb position + (0 @ 20);
				 yourself).
		viewerSpace settle.
		self deny: scroller scrollPosition equals: before ] ensure: [ viewerSpace close ]