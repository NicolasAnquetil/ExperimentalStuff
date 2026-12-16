helpers
layOutInScroller: aDocument
	"Put aDocument in a matchParent ToScrollableElement filling the space, as MdBlViewer does, and wait for the layout to settle. Answer the scroller."

	| scroller |
	scroller := ToScrollableElement new
		            matchParent;
		            addChild: aDocument;
		            yourself.
	space deferAndSettle: [
			space extent: self viewerWidth @ 400.
			space root addChild: scroller ].
	^ scroller