helpers
layOut: anElement
	"Add anElement to the root of the test space and wait for the layout to settle."

	space deferAndSettle: [ space root addChild: anElement ]