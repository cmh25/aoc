L:" "_'0:"../12.in"

/ pre-compile: each instr -> (op; k1; v1; k2; v2)   op 0cpy 1inc 2dec 3jnz; k 1=register
tok:{$[(*x) in "abcd"; (1;ic[*x]-97); (0;0$x)]}      / -> (kind; value/regidx)
P:{(("cpy";"inc";"dec";"jnz")?x 0),tok[x 1],$[2<#x;tok x 2;0 0]}'L
NP:#P

/ peephole: "inc X; dec Y; jnz Y -2" is X+:Y, Y:0 -- the only hot loop there is
o:P[;0]; g:P[;2]; s1:{(1_x),0}; s2:{(2_x),0 0}
AD:(o=1)&(2=s1 o)&(3=s2 o)&((s1 g)=s2 g)&(1=s2 P[;1])&(0=s2 P[;3])&(-2=s2 P[;4])&~g=s1 g

run:{[c0]
  r:(0;0;c0;0)
  pc:0
  while[(~pc<0)&pc<NP
    q:P pc; op:$[AD pc;4;q 0]
    v1:$[q 1; r q 2; q 2]
    if[op=0; r[q 4]:v1; pc:pc+1]            / cpy v1 -> reg (arg2 is a register idx)
    if[op=1; r[q 2]+:1; pc:pc+1]            / inc
    if[op=2; r[q 2]-:1; pc:pc+1]            / dec
    if[op=3; pc:pc+$[0=v1; 1; $[q 3; r q 4; q 4]]]   / jnz
    if[op=4; y:g pc+1; r[q 2]+:r y; r[y]:0; pc:pc+3]]
  r 0}

run 0
run 1
\\
