private
inlineTextOfAll: inlineElements
	"The BlText made by appending the texts of inlineElements."

	| result |
	result := '' asRopedText.
	inlineElements do: [ :each | result append: (self visit: each) ].
	^ result