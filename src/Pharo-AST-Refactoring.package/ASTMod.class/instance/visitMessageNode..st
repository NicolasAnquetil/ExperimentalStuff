visiting
visitMessageNode: aNode

	(#( #assert: #deny: ) includes: aNode selector) ifFalse: [ ^ super visitMessageNode: aNode ].

	aNode selector: (self assertionSelector: aNode).
	aNode arguments: {
		aNode arguments first receiver.
		aNode arguments first arguments first }.
	changed := true