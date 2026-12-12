id:*0:"../05.in"
B:200000

/ hash B indices at a time and keep the hits (hashes starting 00000), in order.
/ pw = the 6th char of the first eight hits; pw2 = 7th char placed at the position named by
/ the 6th, first hit per position wins (non-digit and filled positions are skipped)
pw:""
pw2:8#" "
i:0
while[(8>#pw)|" " in pw2
  h:md5 id,/$i+!B
  h:h@&&/"0"=+h[;!5]
  i+:B
  if[#h
    pw,:h[;5]
    f:("01234567"?/h[;5])?/!8
    k:&(f<#h)&pw2=" "
    pw2[k]:(h f k)@'6]]
8#pw
pw2
\\
