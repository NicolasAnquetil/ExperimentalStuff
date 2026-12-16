private
figuresIn: inlineElements
	"The figures among inlineElements, in order, including those nested in bold, italic, strike or link."

	^ inlineElements flatCollect: [ :each |
			  each class = MicFigureBlock
				  ifTrue: [ { each } ]
				  ifFalse: [ self figuresIn: each children ] ]