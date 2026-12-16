asserting
assertWheelOverElementWithText: aString

	| viewerSpace scroller element before |
	viewerSpace := (MdBlViewer newOnString: self markdown) space.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	[
		scroller := viewerSpace root children first.
		element := (scroller allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
			           each text asString includesSubstring: aString ].
		before := scroller scrollPosition.
		viewerSpace enqueueEvent: (BlMouseWheelEvent new
				 isTouch: false;
				 vector: (BlVector x: 0 y: -3);
				 position: element bounds inSpace bounds center;
				 yourself).
		viewerSpace settle.
		self deny: scroller scrollPosition equals: before ] ensure: [ viewerSpace close ]