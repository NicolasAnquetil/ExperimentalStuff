visiting
visitCode: aCodeBlock
	"The code label (one line per source line, unwrapped) inside a scrollable element as wide as its parent and as high as the label: a line wider than the viewer is reached by scrolling the block horizontally. A vertical wheel finds nothing to scroll here and so goes on to the viewer.
	The empty BlElementScrolledEvent handler is needed: ToScrollableElementEventHandler ignores the wheel unless the element wants scrolled events (see MdBlViewer>>buildSpace)."

	| label scroller |
	label := (ToLabel text: (self monospaced: (self textFor: aCodeBlock body)))
		         background: self codeBackground;
		         padding: (BlInsets all: 8);
		         yourself.
	scroller := ToScrollableElement new
		            hMatchParent;
		            vFitContent;
		            addChild: label;
		            yourself.
	scroller addEventHandlerOn: BlElementScrolledEvent do: [ :event |  ].
	^ scroller