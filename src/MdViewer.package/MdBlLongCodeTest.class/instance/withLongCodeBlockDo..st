private
withLongCodeBlockDo: aBlock
	"Evaluate aBlock with the viewer's scroller, the code block (child of the document holding the code label) and the code label, in a 400 wide space; the space is closed afterwards."

	| viewerSpace scroller label block |
	viewerSpace := (MdBlViewer newOnString: self markdown) space.
	viewerSpace extent: 400 @ 600.
	viewerSpace host: self host.
	viewerSpace
		show;
		settle.
	[
		scroller := viewerSpace root children first.
		label := (scroller allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) detect: [ :each |
			         each text asString includesSubstring: 'theEnd' ].
		block := label withAllParents detect: [ :each | each parent == scroller children first ].
		aBlock
			value: scroller
			value: block
			value: label
			value: viewerSpace ] ensure: [ viewerSpace close ]