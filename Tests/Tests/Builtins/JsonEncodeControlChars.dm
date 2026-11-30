// BYOND bug 2993023: json_encode corrupts ASCII C0 control codes
// https://www.byond.com/forum/post/2993023
// Affected: BYOND 516 (516.1689 and earlier). Resolved by Lummox JR in 516.1690:
// "json_encode() was incorrectly handling characters from ASCII 1 to 31."
// json_encode() wrote characters 1-31 (other than \b \t \n \f \r) as "\udcXX" instead of "\u00XX".
/proc/RunTest()
	for(var/code in 1 to 31)
		var/escaped = "\\u00[num2text(code, 2, 16)]"
		var/input = "\"[escaped]\""
		var/decoded = json_decode(input)
		ASSERT(length(decoded) == 1)
		ASSERT(text2ascii(decoded) == code)
		var/output = json_encode(decoded)
		ASSERT(!findtext(output, "\\udc"))
		ASSERT(json_decode(output) == decoded)
