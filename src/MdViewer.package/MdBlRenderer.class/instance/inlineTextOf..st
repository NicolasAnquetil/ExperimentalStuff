private
inlineTextOf: aMicElement
	"The BlText made by appending the texts of the inline children of aMicElement."

	| result |
	result := '' asRopedText.
	aMicElement children do: [ :each | result append: (self visit: each) ].
	^ result