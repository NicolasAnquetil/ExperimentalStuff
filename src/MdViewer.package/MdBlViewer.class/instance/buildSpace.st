private
buildSpace

	| scroller newSpace |
	scroller := ToScrollableElement new
		            matchParent;
		            addChild: (MdBlRenderer new renderString: markdown);
		            yourself.
	newSpace := BlSpace new.
	newSpace title: title.
	newSpace extent: 700 @ 800.
	newSpace root addChild: scroller.
	^ newSpace