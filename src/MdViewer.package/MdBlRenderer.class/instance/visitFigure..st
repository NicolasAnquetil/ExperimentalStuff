visiting - inline elements
visitFigure: aFigureBlock
	"A ToImage (an element, not a BlText: see #visitParagraph:) showing the Form loaded from the figure's file reference."

	^ ToImage new
		  innerImage: aFigureBlock reference loadImage;
		  yourself