# loop and nesting edge cases
total = 0
for n in [1, 2, 3]:
    """ a double-quoted block comment
        inside a block, at a different indent
    """
    while n > 0:
        # a comment line at a deeper indent

        if n % 2 == 0:
            for k in range(n):
                total += k
        else: total -= 1
        n -= 1
for i in range(10, 0, -1): total = total + i
nums = [1, 2, 3]
while not total == 0 and total > -5:
	total -= 1
if total:
    for x in nums:
        if x > 1:
            while x != 0:
                x = x - 1
