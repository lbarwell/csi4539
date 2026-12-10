print("""Comparison testing results between Ada SPARK and C:

ID	Test case			Result in Ada	Result in C
----------------------------------------------------------------------
 1	PATH=/tmp:$PATH			Rejected	Code dependent
 2	IFS="/"				Rejected	Code dependent
 3	LD_PRELOAD=/tmp/libhack.so	Rejected	Code dependent
 4	file.txt; id			Rejected	Code dependent
 5	$(id)				Rejected	Code dependent
 6	10,000 characters		Rejected	Code dependent
 7	%x%x%x%x%x%s%n			Rejected	Code dependent
 8	../../../../etc/shadow		Rejected	Code dependent
 9	150 characters (A)		Rejected	Code dependent
10	file123				Accepted	Code dependent
11	Empty string			Accepted	Code dependent
12	Maximum length + 1		Rejected	Code dependent
""")
