private
rowSeparatorSpanning: aColumnCount
	"A one pixel grey horizontal line filling the width of a table grid."

	^ BlElement new
		  background: Color gray;
		  constraintsDo: [ :c |
				  c horizontal matchParent.
				  c vertical exact: 1.
				  c grid horizontal span: aColumnCount ];
		  yourself