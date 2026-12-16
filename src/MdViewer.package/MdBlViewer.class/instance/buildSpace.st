private
buildSpace

	| scroller scrollbar newSpace |
	scroller := ToScrollableElement new
		            matchParent;
		            addChild: (MdBlRenderer new renderString: markdown);
		            yourself.
	"ToScrollableElementEventHandler ignores the mouse wheel unless some handler listens to scrolled events (as list widgets do)"
	scroller addEventHandlerOn: BlElementScrolledEvent do: [ :event |  ].
	scrollbar := BlVerticalScrollbarElement new.
	scrollbar constraintsDo: [ :c |
			c ignoreByLayout.
			c ignored horizontal alignRight.
			c ignored vertical alignBottom ].
	scrollbar attachTo: scroller.
	newSpace := BlSpace new.
	newSpace title: title.
	newSpace extent: 700 @ 800.
	newSpace root addChild: scroller.
	newSpace root addChild: scrollbar.
	^ newSpace