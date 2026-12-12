P:{0$(" "_x dv ",")@2 4 6 8 10}'0:"../15.in"   / per ingredient: four properties, then calories
i:!101*101*101                               / every (a;b;c) in base 101; d is whatever is left of 100
a:i div 10201; b:(i div 101)!101; c:i!101
k:&~100<a+b+c
C:(a k;b k;c k;100-(a+b+c)k)
Q:{+/C*x}'+P                                 / one row per property, one column per recipe
s:*/0|4#Q
|/s
|/s*500=Q 4
\\
