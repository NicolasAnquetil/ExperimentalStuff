visiting - inline elements
visitAnchorReference: anAnchorReferenceBlock
	"The anchor name as plain text."

	^ anAnchorReferenceBlock bodyString asRopedText