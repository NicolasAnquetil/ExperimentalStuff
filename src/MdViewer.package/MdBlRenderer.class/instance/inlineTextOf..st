private
inlineTextOf: aMicElement
	"The BlText made by appending the texts of the inline children of aMicElement."

	^ self inlineTextOfAll: aMicElement children