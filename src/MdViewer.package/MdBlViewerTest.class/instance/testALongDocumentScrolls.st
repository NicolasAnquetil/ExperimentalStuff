tests
testALongDocumentScrolls

	| viewerSpace scroller document before |
	viewerSpace := (MdBlViewer newOnString: (String streamContents: [ :s |
				                 1 to: 60 do: [ :i |
						                 (s << 'paragraph ')
							                 << i printString;
							                 cr;
							                 cr ] ])) space.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	scroller := viewerSpace root children first.
	document := scroller children first.
	self assert: document height > scroller height.
	before := scroller scrollPosition.
	scroller scrollBy: 0 @ 60.
	viewerSpace settle.
	self deny: scroller scrollPosition equals: before