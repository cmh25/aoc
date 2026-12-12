L:" "_'0:"../25.in"
/ the program adds the product of its two constants (lines 2 and 3) to a, then prints the binary
/ digits of that sum, low bit first, forever.  an endless 0,1,0,1,... needs the sum to read
/ 1010...10, so the answer is the gap from the product up to the next number of that shape
k:(0$L[1;1])*0$L[2;1]
c:2; while[~c>k; c:2+4*c]; c-k
\\
