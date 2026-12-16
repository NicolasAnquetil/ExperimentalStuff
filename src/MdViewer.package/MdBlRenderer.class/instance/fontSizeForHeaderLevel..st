private
fontSizeForHeaderLevel: aLevel
	"Level 1 is the largest (64, twice the former 32); sizes decrease by 8 per level and stop at 24."

	^ (64 - ((aLevel - 1) * 8)) max: 24