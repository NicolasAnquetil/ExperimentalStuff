private
textFor: aString
	"A BlText of aString whose leaves are all MdBlWideStrings (see its class comment): the workaround for BlCollectionRope class>>from:and: building Array leaves from a ByteString leaf and a WideString leaf. Every text of the renderer is made here, in #baseFontSize."

	^ (MdBlWideString from: aString) asRopedText
		  fontSize: self baseFontSize;
		  yourself