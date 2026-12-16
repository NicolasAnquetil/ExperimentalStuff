fixtures
verticalBarOf: aSpace

	^ aSpace root children detect: [ :each | each isKindOf: BlVerticalScrollbarElement ]