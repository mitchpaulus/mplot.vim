if version < 600
  syntax clear
elseif exists("b:current_syntax")
  finish
endif

syntax keyword MplotColors black blue ccblue ccgray ccgreen ccllcblue ccllcgray ccllcgreen ccllcmaroon ccllcyellow
syntax keyword MplotColors ccmaroon ccyellow green orange red
syntax keyword MplotKeyword DATA RGB addxtic addxtic2 addxtick addxtick2 addytic addytic2 addytick addytick2
syntax keyword MplotKeyword annotation arrow barwidth binsize binwidth boxwidth bs charttitle cmd colordata
syntax keyword MplotKeyword cols command ct d dashtype dpi dt f file fo
syntax keyword MplotKeyword font fontSize fs g gnuplot grid h height highlightx highlighty
syntax keyword MplotKeyword ignore isodate key keycols keyrows l labels legend legendcols legendrows
syntax keyword MplotKeyword linethickness linewidth lm lmargin lt lw maxcols maxrows nokey nolegend
syntax keyword MplotKeyword note numcols numrows out output outticks outtics postscript ps rectx
syntax keyword MplotKeyword recty rgb rm rmargin rows s sep separator series skip
syntax keyword MplotKeyword start svg t text tf ticksout ticsout time timeformat title
syntax keyword MplotKeyword w width x x2l x2label x2lim x2limit x2r x2range x2ticlabels
syntax keyword MplotKeyword x2tics xcol xexp xf xformat xhigh xhighlight xl xl2 xlabel
syntax keyword MplotKeyword xlabel2 xlim xlim2 xlimit xlimit2 xlow xmax xmin xr xr2
syntax keyword MplotKeyword xrange xrange2 xrect xstep xstepwidth xt xticadd xticadd2 xticformat xtickadd
syntax keyword MplotKeyword xtickadd2 xticlabels xtics xtics2 xtitle y y2l y2label y2lim y2limit
syntax keyword MplotKeyword y2r y2range y2ticlabels y2tics ycol yexp yf yformat yhigh yhighlight
syntax keyword MplotKeyword yl yl2 ylabel ylabel2 ylim ylim2 ylimit ylimit2 ylow ymax
syntax keyword MplotKeyword ymin yr yr2 yrange yrange2 yrect yt yticadd yticadd2 yticformat
syntax keyword MplotKeyword ytickadd ytickadd2 yticlabels ytics ytics2 ytitle
syntax keyword MplotConstant CSV above aboveright and auto bl bottomleft bottomright br c
syntax keyword MplotConstant circle comma csv cycle dash dashed e eps fcircle fillcircle
syntax keyword MplotConstant filled filledcircle filledsquare fillsquare fsquare fstep hist histogram line lines
syntax keyword MplotConstant m marker n ne nodash nomark nomarker nw o or
syntax keyword MplotConstant plus point r right scatter se solid square sw tab
syntax keyword MplotConstant to top ul upperleft upperright ur whitespace ws xy y1
syntax keyword MplotConstant y2

syntax match MplotColSpec /\$[0-9]\+/

syntax region MplotComment start="{-" end="-}"
syntax region MplotLineComment start="//" end="$"
syntax region MplotString start=/"/ end=/"/ skip=/\\"/


" Integer number.
" syn match  AxonNumber display "[+-]\=\<\d\+\>"
" Floating point number.
" syn match  AxonFloat display "[+-]\=\<\d\+\.\d+\>"

highlight default link MplotKeyword Keyword
highlight default link MplotCycle Keyword
highlight default link MplotComment Comment
highlight default link MplotLineComment Comment
highlight default link MplotConstant Identifier
highlight default link MplotColors Constant
highlight default link MplotString String
highlight default link MplotColSpec Identifier

let b:current_syntax="mplot"
