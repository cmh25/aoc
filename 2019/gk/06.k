L:0:"../06.in"
pr:")"_'L
A:*'pr                        / parents
B:{x 1}'pr                    / children
u:?A,B                        / distinct object names
n:#u
par:@[!n; u?/B; :; u?/A]      / par[id child] = id parent  (the root is its own parent)
+/{-1+#par\x}'!n             / par\x is the chain from x up to the root
you:1_par\u?"YOU"
san:1_par\u?"SAN"
&/{(you?x)+san?x}'you@&you lin san
\\
