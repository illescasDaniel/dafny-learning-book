import math
def esc(s): return s.replace('&','&amp;').replace('<','&lt;').replace('>','&gt;')
def t(x,y,s,c='',a='middle'): return f'<text x="{x}" y="{y}" class="{c}" text-anchor="{a}">{esc(s)}</text>'
def box(x,y,w,h,lines,c='b',tc=''):
    if isinstance(lines,str): lines=[lines]
    o=f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="9" class="{c}"/>'
    y0=y+h/2+5-(len(lines)-1)*9
    for i,l in enumerate(lines): o+=t(x+w/2,round(y0+i*18,1),l,(tc if i==0 else 'm') if len(lines)>1 else tc)
    return o
def ar(d,c=''): return f'<path d="{d}" class="ar {c}" marker-end="url(#ah{"r" if "red" in c else ""})"/>'
def svg(h,body,label,w=360): return f'<svg viewBox="0 0 {w} {h}" role="img" aria-label="{esc(label)}">{body}</svg>'
D={}
D['pipeline']=(330,
 box(110,8,140,40,'abs.dfy','b','mono')+ar('M180 48V76')+
 box(80,78,200,52,['The verifier','Boogie and Z3'],'b fill','bold')+
 ar('M80 104H52V164','red')+t(46,96,'no','m','end')+box(8,166,112,52,['Error','line and reason'],'b bad','bold')+
 ar('M210 130V164')+t(222,152,'yes','m','start')+box(150,166,200,40,'Translate','b ok','bold')+
 ''.join(ar(f'M{x} 206V250') for x in (170,210,250,290,330))+
 ''.join(f'<rect x="{x-19}" y="252" width="38" height="34" rx="8" class="b fill"/>'+t(x,274,s,'sm') for x,s in zip((170,210,250,290,330),('C#','Java','JS','Go','Py')))+t(250,310,'runs in your project','m'))
def gate(x,name): return f'<path d="M{x-24} 130V72a24 24 0 0 1 48 0V130" class="gate"/>'+t(x,30,name,'mono spec')
D['contract']=(182,
 '<path d="M0 130H360" class="ln"/>'+gate(98,'requires')+gate(262,'ensures')+
 '<rect x="136" y="66" width="88" height="64" rx="10" class="b fill"/>'+t(180,94,'method','bold')+t(180,112,'body','m')+
 '<circle cx="18" cy="118" r="11" class="cok"/><circle cx="46" cy="118" r="11" class="cok"/><circle cx="98" cy="118" r="11" class="cok"/>'
 '<rect x="20" y="66" width="20" height="20" class="cbad" transform="rotate(20 30 76)"/><path d="M62 98Q58 62 42 72" class="ar red" marker-end="url(#ahr)"/>'
 '<path d="M262 103l4.5 9.5 10.500 1.500-7.500 7.500 1.800 10.500-9.300-5-9.300 5 1.800-10.500-7.500-7.500 10.500-1.500z" class="star"/><path d="M306 103l4.500 9.500 10.500 1.500-7.500 7.500 1.800 10.500-9.300-5-9.300 5 1.800-10.500-7.500-7.500 10.500-1.500z" class="star"/><path d="M340 103l4.500 9.500 10.500 1.500-7.500 7.500 1.800 10.500-9.300-5-9.300 5 1.800-10.500-7.500-7.500 10.500-1.500z" class="star"/>'
 +t(60,156,'the caller proves','m')+t(60,173,'this gate','m')+t(290,156,'the author proves','m')+t(290,173,'this gate','m'))
D['ghost']=(300,
 '<path d="M52 20H340L308 110H20z" class="b dash"/>'+t(180,46,'Ghost layer','bold')+t(180,68,'ensures  invariant  assert','mono spec')+t(180,90,'lemma  ghost var','mono spec')+
 ar('M114 168V114')+t(100,144,'values can go up','m','end')+ar('M250 112V164','red')+t(262,144,'never down','red','start')+
 '<path d="M52 170H340L308 242H20z" class="b fill"/>'+t(180,198,'Real layer','bold')+t(180,220,'if  while  :=  print','mono')+
 ar('M180 242V264')+t(180,284,'the compiled program','m'))
D['invariant']=(330,
 box(100,6,160,36,'Before the loop','b')+ar('M180 42V90')+'<circle cx="150" cy="65" r="13" class="num"/>'+t(150,70,'1','numt')+t(194,70,'Is it true at the start?','m','start')+
 box(70,92,220,56,['Top of the loop','the invariant holds'],'b ok','bold')+
 '<path d="M290 108H338V196H180V152" class="ar" marker-end="url(#ah)"/>'+'<circle cx="150" cy="184" r="13" class="num"/>'+t(150,189,'2','numt')+t(258,216,'Does one trip keep it true?','m')+
 '<path d="M90 148V282" class="ar" marker-end="url(#ah)"/><circle cx="90" cy="240" r="13" class="num"/>'+t(90,245,'3','numt')+t(112,246,'Loop over: is that enough?','m','start')+
 box(40,284,200,38,'The promise holds','b fill','bold'))
D['stairs']=(210,''.join(f'<rect x="{12+i*62}" y="{38+i*30}" width="62" height="{158-i*30}" class="step"/>'+t(43+i*62,66+i*30,str(4-i) if i<4 else '0','bold') for i in range(5))+
 '<path d="M326 196H356M0 196H12" class="ln"/>'+''.join(f'<path d="M{43+i*62} {28+i*30}Q{74+i*62} {8+i*30} {103+i*62} {52+i*30}" class="ar" marker-end="url(#ah)"/>' for i in range(4))+'<circle cx="43" cy="26" r="11" class="cplum"/>'+t(258,30,'decreases n','mono spec')+t(258,50,'one step per trip','m'))
def tiles(x,y,s,c='tile',w=34): return ''.join(f'<rect x="{x+i*(w+5)}" y="{y}" width="{w}" height="34" rx="6" class="{c}"/>'+t(x+i*(w+5)+w/2,y+23,ch,'mono') for i,ch in enumerate(s))
D['collections']=(214,
 ''.join(t(8,y+16,n,'bold','start')+t(8,y+33,m,'m sm','start') for y,n,m in ((6,'seq','order, repeats'),(58,'multiset','repeats only'),(110,'set','just members'),(162,'map','key to value')))+
 tiles(130,10,'peep')+tiles(130,62,'ppee')+tiles(130,114,'pe')+
 tiles(130,166,'p')+t(174,189,'→','')+tiles(184,166,'2','tile alt')+tiles(240,166,'e')+t(284,189,'→','')+tiles(294,166,'2','tile alt'))
def node(x,y,v,c='nd'): return f'<circle cx="{x}" cy="{y}" r="16" class="{c}"/>'+t(x,y+5,v,'bold')
def e(a,b,c,d): return f'<path d="M{a} {b}L{c} {d}" class="ln"/>'
D['mirror']=(180,
 e(80,26,44,80)+e(80,26,116,80)+e(44,80,22,138)+e(44,80,66,138)+node(80,26,'4')+node(44,80,'2')+node(116,80,'7','nd alt')+node(22,138,'1')+node(66,138,'3')+
 e(280,26,244,80)+e(280,26,316,80)+e(316,80,294,138)+e(316,80,338,138)+node(280,26,'4')+node(244,80,'7','nd alt')+node(316,80,'2')+node(294,138,'3')+node(338,138,'1')+
 ar('M150 62H208')+ar('M210 100H152')+t(180,50,'Mirror','mono')+t(180,124,'Mirror','mono'))
D['stuck']=(330,
 box(30,6,300,54,['Can you find an input that breaks it?','try small and odd values'],'b fill','bold')+ar('M90 60V88')+t(102,79,'yes','m','start')+box(10,90,160,44,['Fix the code, or','add a requires'],'b bad')+
 ar('M250 60V148')+t(262,104,'no','m','start')+
 box(30,150,300,54,['Is every fact you rely on written','in an ensures or an invariant?'],'b fill','bold')+ar('M90 204V232')+t(102,223,'no','m','start')+box(10,234,160,44,['Strengthen the','contract'],'b warnb')+
 ar('M250 204V282')+t(262,246,'yes','m','start')+box(190,284,160,42,['Give Dafny a hint'],'b ok','bold'))
D['repr']=(284,
 box(90,6,180,60,['contents','[1, 2]'],'b fill','bold')+
 '<path d="M180 70V120" class="ar" marker-end="url(#ah)" marker-start="url(#ah)"/>'+t(194,100,'Valid()','mono spec','start')+
 '<rect x="8" y="124" width="344" height="152" rx="14" class="b dash"/>'+t(24,146,'Repr','bold','start')+
 '<rect x="24" y="158" width="110" height="98" rx="9" class="b ok"/>'+t(79,180,'this','bold')+t(79,206,'size = 2','mono')+t(79,234,'data','mono')+ar('M102 229H172')+
 tiles(176,212,['1','2','','']) +t(253,204,'array, room for 4','m'))
books=[('Wrappers','Option, Result, :-',300,'bk1'),('Collections','Seq, Set, Map',330,'bk2'),('Strings','text and numbers',290,'bk3'),('Math','Min, Max, Abs',256,'bk4'),('BoundedInts','uint8 to int128',310,'bk1'),('Arithmetic','proofs about * / %',340,'bk2'),('FileIO','read and write',272,'bk3'),('JSON','text to data',250,'bk4')]
D['shelf']=(8*38+22,''.join(f'<rect x="{(360-w)//2+(-1)**i*4}" y="{8+i*38}" width="{w}" height="36" rx="5" class="{c}"/><path d="M{(360-w)//2+(-1)**i*4+14} {8+i*38}v36M{(360+w)//2+(-1)**i*4-14} {8+i*38}v36" class="band2"/>'+t((360-w)//2+(-1)**i*4+26,31+i*38,n,'bk bold','start')+t((360+w)//2+(-1)**i*4-24,31+i*38,d,'bk sm','end') for i,(n,d,w,c) in enumerate(books))+f'<rect x="0" y="{8*38+8}" width="360" height="8" rx="3" class="plank"/>')
def bars(x,base,vals,c="br",w=16,k=6): return ''.join(f'<rect x="{x+i*(w+4)}" y="{base-v*k}" width="{w}" height="{v*k}" rx="3" class="{c}"/>'+t(x+i*(w+4)+w/2,base+15,str(v),'sm') for i,v in enumerate(vals))
D['sort']=(300,bars(122,66,[5,3,9,1,3,8])+ar('M150 86L90 104')+ar('M210 86L270 104')+bars(62,170,[3,5,9])+bars(242,170,[1,3,8],"br alt")+ar('M90 190L150 208')+ar('M270 190L210 208')+
 bars(122,276,[1,3,3,5,8,9],"br okb")+t(8,40,'split','m','start')+t(8,146,'sort','m','start')+t(8,250,'merge','m','start'))
D['rle']=(178,tiles(26,8,'wwww','tile')+tiles(182,8,'bbb','tile alt')+tiles(299,8,'w','tile')+
 ar('M130 50V112')+t(120,86,'Encode','mono','end')+ar('M230 112V50')+t(240,86,'Decode','mono','start')+
 ''.join(f'<rect x="{x}" y="118" width="74" height="42" rx="9" class="{c}"/>'+t(x+37,145,s,'mono bold') for x,s,c in ((56,'w × 4','tile'),(143,'b × 3','tile alt'),(230,'w × 1','tile'))))
def acc(x,vals,cap):
    o='';w=38
    for i,v in enumerate(vals):
        o+=f'<rect x="{x+i*44}" y="{130-v}" width="{w}" height="{max(v,2)}" rx="3" class="br{" okb" if i==2 else ""}"/>'+t(x+i*44+19,124-v,str(v),'sm bold')+t(x+i*44+19,147,f'#{i}','m sm')
    return o+f'<path d="M{x} 160H{x+126}" class="ln"/>'+t(x+63,180,'total 120','bold')+t(x+63,14,cap,'m')
D['ledger']=(190,acc(16,[100,20,0],'before')+ar('M154 90H206')+t(180,80,'30','bold')+acc(218,[70,20,30],'after'))
X=lambda s:46+s*96; Y=lambda v:176-v*24
D['bucket']=(222,''.join(f'<path d="M46 {Y(v)}H340" class="grid"/>'+t(38,Y(v)+5,str(v),'m sm','end') for v in range(0,7))+''.join(t(X(s),196,str(s),'m sm') for s in range(4))+t(193,215,'seconds','m')+
 f'<path d="M{X(0)} {Y(3)}L{X(3)} {Y(6)}" class="limit"/>'+t(X(1)+14,Y(4)-22,'limit','red','end')+
 f'<path d="M{X(0)} {Y(0)}V{Y(3)}H{X(2)}V{Y(5)}H{X(3)}" class="got"/>'+t(X(1)+20,Y(3)+20,'allowed','bold'))
H=lambda h:24+(h-9)*62
def bk(a,b,y,n,c): return f'<rect x="{H(a)}" y="{y}" width="{H(b)-H(a)-3}" height="38" rx="7" class="{c}"/>'+t((H(a)+H(b))/2,y+25,n,'bold')
D['rooms']=(134,''.join(f'<path d="M{H(h)} 8V108" class="grid"/>'+t(H(h),128,str(h),'m sm') for h in range(9,15))+bk(9,10,62,'Ana','b ok')+bk(10,11,62,'Max','b ok')+bk(11,13,62,'Leo','b ok')+bk(12,14,14,'Zoe','b bad'))
D['compiler']=(204,box(10,20,130,48,['expression','x * 1 + 2 * 3'],'b fill','bold')+ar('M140 44H218')+t(179,36,'Compile','mono sm')+box(220,20,130,48,['stack code','Load, Push, ...'],'b fill','bold')+
 ar('M75 68V148')+t(66,112,'Eval','mono','end')+ar('M285 68V148')+t(294,112,'Run','mono','start')+box(30,150,90,42,'42','b ok','bold')+box(240,150,90,42,'42','b ok','bold')+t(180,164,'always','m')+t(180,186,'=','big'))
D['lock']=(150,'<circle cx="70" cy="76" r="52" class="b fill"/>'+t(70,72,'free','bold')+t(70,92,'nobody','m')+'<circle cx="290" cy="76" r="52" class="b warnb"/>'+t(290,72,'held','bold')+t(290,92,'by one client','m sm')+
 '<path d="M116 48Q180 14 242 48" class="ar" marker-end="url(#ah)"/><path d="M244 104Q180 138 118 104" class="ar" marker-end="url(#ah)"/>'+t(180,24,'Acquire','mono')+t(180,142,'Release','mono'))
def cf(y,a,b): return box(8,y,130,38,a,'b fill','bold')+(ar(f'M138 {y+19}H196','red')+t(204,y+24,b,'red','start') if b else '')
D['config']=(306,cf(4,'file','cannot read file')+ar('M72 42V86')+t(84,69,'Split','mono','start')+cf(88,'lines',"no '=' in a line")+ar('M72 126V170')+t(84,153,'ParseLines','mono','start')+cf(172,'map','missing key, bad port')+ar('M72 210V254')+t(84,237,'ParsePort','mono','start')+box(8,256,130,40,'Settings','b ok','bold'))
D['arrows']=(236,'<rect x="8" y="8" width="344" height="220" rx="16" class="b warnb"/><rect x="28" y="66" width="304" height="148" rx="14" class="b fill"/><rect x="48" y="124" width="264" height="76" rx="12" class="b ok"/>'+
 t(28,34,'A ~> B','mono bold','start')+t(28,54,'may also read memory','','start')+t(48,92,'A --> B','mono bold','start')+t(48,112,'may have a precondition','','start')+t(68,154,'A -> B','mono bold','start')+t(68,178,'works for every A','','start'))
D['foldsplit']=(226,tiles(26,8,'314')+tiles(217,8,'159','tile alt')+'<path d="M180 2V52" class="ln" stroke-dasharray="4 4"/>'+ar('M82 48V86')+t(94,72,'Fold','mono','start')+ar('M273 48V86')+t(285,72,'Fold','mono','start')+box(47,88,70,38,'8','b fill','bold')+box(238,88,70,38,'15','b warnb','bold')+ar('M90 128L150 170')+ar('M265 128L205 170')+t(180,152,'op','mono')+box(140,172,80,42,'23','b ok','bold'))
D['share']=(214,e(74,50,40,110)+e(74,50,108,110)+'<path d="M240 63Q170 190 52 123" class="ar" marker-end="url(#ah)"/>'+e(250,50,290,110)+e(290,110,256,170)+node(74,50,'5')+node(40,110,'3')+node(108,110,'8')+node(250,50,'5','nd alt')+node(290,110,'8','nd alt')+node(256,170,'7','nd alt')+t(74,20,'before','bold')+t(250,20,'after','bold')+t(176,158,'shared','m','start')+t(180,206,'three new nodes, the rest is reused','m'))
def lk(y,n,sub,c): return ar(f'M70 {y}V{y+58}','')+f'<rect x="96" y="{y+6}" width="256" height="46" rx="23" class="{c}"/>'+t(224,y+25,n,'bold')+t(224,y+42,sub,'m sm')
D['chain']=(352,box(8,6,124,36,'What you mean','b fill','bold')+lk(44,'Examples and unit tests','do these two agree?','b warnb')+box(8,106,124,36,'The contract','b fill','bold')+lk(144,'Proof','for every input','b ok')+box(8,206,124,36,'The code','b fill','bold')+lk(244,'Integration tests','with disk, network, other code','b warnb')+box(8,306,124,38,'The real world','b fill','bold'))
D['glass']=(176,'<rect x="8" y="34" width="160" height="104" rx="10" class="b" style="fill:var(--g3)"/>'+t(88,22,'method','bold')+'<rect x="24" y="66" width="128" height="40" rx="6" class="b warnb"/>'+t(88,91,'ensures ...','mono spec')+t(88,162,'callers read the label','m')+
 '<rect x="192" y="34" width="160" height="104" rx="10" class="b dash" style="stroke-dasharray:none;stroke:var(--g1);fill:var(--bg)"/>'+t(272,22,'function','bold')+t(272,91,'x + x','mono bold')+'<path d="M206 58L222 42M206 76L240 42" class="ln" style="stroke:var(--g2);opacity:.6"/>'+t(272,162,'callers see inside','m'))
D['policy']=(236,'<rect x="8" y="8" width="344" height="220" rx="16" class="b ok"/><rect x="28" y="66" width="304" height="148" rx="14" class="b fill"/><rect x="48" y="124" width="264" height="76" rx="12" class="b warnb"/>'+
 t(28,34,'CanRead','mono bold','start')+t(28,54,'public, or theirs, or an editor','','start')+t(48,92,'CanEdit','mono bold','start')+t(48,112,'theirs, or an editor; admins if locked','','start')+t(68,154,'CanDelete','mono bold','start')+t(68,178,'their own, or an admin','','start'))
L=dict(policy='CanDelete inside CanEdit inside CanRead',glass='A closed box with a label for methods, a glass box for functions',chain='Tests link your intention to the contract, a proof links the contract to the code, integration tests link the code to the world',arrows='Total functions inside partial functions inside functions that read memory',foldsplit='Folding two halves and combining gives the same answer',share='Two versions of a tree sharing a node',pipeline='A Dafny file passes the verifier before it is translated',contract='A method body between a requires gate and an ensures gate',ghost='A ghost layer above a real layer; only the real one is compiled',invariant='The three checks on a loop invariant',stairs='A staircase descending to a floor',collections='The letters p e e p as seq, multiset, set and map',mirror='A tree and its mirror image',stuck='Decision steps for a failing proof',repr='Ghost contents tied by Valid to an object and its array inside Repr',shelf='A stack of books named after standard library modules',sort='Merge sort splitting, sorting and merging bars',rle='wwwwbbbw encoded as w4 b3 w1 and decoded back',ledger='Balances before and after a transfer with the same total',bucket='Allowed requests as steps under the limit line',rooms='A timeline from 9 to 14 with one clashing booking',compiler='Eval and compile-then-run give the same number',lock='Two states, free and held, with acquire and release',config='A file turned into settings, each step can fail')
def get(n): h,b=D[n]; return svg(h,b,L[n])
def leaf(l,w): return f'M0 0C{l*.18:.1f} {-w*.62:.1f} {l*.62:.1f} {-w*.62:.1f} {l} 0C{l*.62:.1f} {w*.62:.1f} {l*.18:.1f} {w*.62:.1f} 0 0z'
def wreath(titles):
    R=136;cx=cy=200;big='';small=''
    o=f'<path d="M{cx} {cy+R}A{R} {R} 0 0 1 {cx-62} {cy-R+15}M{cx} {cy+R}A{R} {R} 0 0 0 {cx+62} {cy-R+15}" class="stem"/>'
    for i in range(18):
        left=i<9; k=i if left else 17-i
        a=math.radians(90+(12+k*16.6)*(1 if left else -1))
        x=cx+R*math.cos(a);y=cy+R*math.sin(a)
        tang=math.degrees(a)+(90 if left else -90)
        rot=tang-(24 if left else -24);rin=tang+(38 if left else -38)
        small+=f'<path d="{leaf(46,24)}" transform="translate({x:.1f} {y:.1f}) rotate({rin:.1f})" class="lf in"/>'
        bx=cx+(R-20)*math.cos(a);by=cy+(R-20)*math.sin(a)
        r=math.radians(rot);mx=x+36*math.cos(r);my=y+36*math.sin(r)
        big+=f'<a href="#ch{i+1}" data-ch="{i+1}"><title>Chapter {i+1}: {esc(titles[i])}</title><g transform="translate({x:.1f} {y:.1f}) rotate({rot:.1f})"><path d="{leaf(72,39)}" class="lf c{i%3}"/><path d="M4 0H62" class="vein"/></g><circle cx="{bx:.1f}" cy="{by:.1f}" r="8" class="berry"/><text x="{mx:.1f}" y="{my+5.5:.1f}" text-anchor="middle" class="ln-t">{i+1}</text></a>'
    c='<path d="M168 180l22 24 44-52" class="tick"/><text x="200" y="242" text-anchor="middle" class="ctr">0 errors</text>'
    return f'<svg viewBox="0 0 400 400" class="wreath" role="group" aria-label="A laurel wreath. Each of its 18 leaves opens a chapter.">{o}{small}{big}{c}</svg>'
def sprig(n):
    o='<path d="M6 60Q130 30 262 40" class="stem"/>'
    for i in range(18):
        x=14+i*13.8; y=60-(x-6)*.14+ (x-6)**2*.00025
        up=i%2==0
        o+=f'<path d="{leaf(34,18)}" transform="translate({x:.1f} {y:.1f}) rotate({-52 if up else 34})" class="lf {"c%d"%(i%3) if i<n else "bud"}"/>'
    return f'<svg viewBox="0 0 290 84" class="sprig" aria-hidden="true">{o}</svg>'
