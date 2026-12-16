private
inlineTextOfAll: inlineElements
	"The BlText made by appending the texts of inlineElements. Figures are elements, not text: they are left out (see #visitParagraph:)."

	| result |
	result := self textFor: ''.
	inlineElements do: [ :each | each class = MicFigureBlock ifFalse: [ result append: (self visit: each) ] ].
	^ result