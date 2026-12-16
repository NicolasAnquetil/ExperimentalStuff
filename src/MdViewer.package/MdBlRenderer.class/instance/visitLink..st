visiting - inline elements
visitLink: aLinkBlock
	"The link text, coloured and underlined, carrying an MdBlLinkAttribute with the URL."

	^ (self inlineTextOf: aLinkBlock)
		  foreground: self linkColor;
		  underline;
		  attribute: (MdBlLinkAttribute url: aLinkBlock url asString);
		  yourself