v:-48+ic *0:"../10.in"
/ runs start at c; write the run lengths to the even slots and the digits to the odd ones
step:{c:&1,~(1_x)=-1_x; e:2*!#c; r:(2*#c)#0; r[e]:(1_c,#x)-c; r[1+e]:x c; r}
v:40 step/v
#v
v:10 step/v
#v
\\
