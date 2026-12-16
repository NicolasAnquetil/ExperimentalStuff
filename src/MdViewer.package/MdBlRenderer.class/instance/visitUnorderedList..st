visiting - list
visitUnorderedList: aListBlock

	^ self listElementWith: (aListBlock children collect: [ :each | self itemElementFor: each marker: '•' ])