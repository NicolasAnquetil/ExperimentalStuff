private
itemElementFor: aListItemBlock marker: aString
	"A vertical element: the row (marker label, content label) then the nested lists, indented."

	| row text nestedLists |
	text := self textFor: ''.
	nestedLists := OrderedCollection new.
	aListItemBlock children do: [ :each |
			(each class inheritsFrom: MicListBlock)
				ifTrue: [
						nestedLists add: ((self visit: each)
								 padding: (BlInsets left: self listIndentation);
								 yourself) ]
				ifFalse: [ text append: (self visit: each) ] ].
	row := BlElement new
		       layout: BlLinearLayout horizontal;
		       constraintsDo: [ :c |
				       c horizontal matchParent.
				       c vertical fitContent ];
		       addChild: (ToLabel text: (self textFor: aString));
		       addChild: (self wrappingLabelWithText: text);
		       yourself.
	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :c |
				  c horizontal matchParent.
				  c vertical fitContent ];
		  addChild: row;
		  addChildren: nestedLists;
		  yourself