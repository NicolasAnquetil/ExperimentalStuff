copying
copyFrom: start to: stop
	"Unlike WideString, never narrow the copy to a ByteString: leaves of one species are merged into a string by BlCollectionRope, not into an Array."

	| size |
	size := stop - start + 1 max: 0.
	^ (self species new: size)
		  replaceFrom: 1
		  to: size
		  with: self
		  startingAt: start;
		  yourself