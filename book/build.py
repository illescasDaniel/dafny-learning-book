"""Builds docs/index.html from book/chapters/*.md and the Dafny files in src/.

Every code example is run through Dafny, and the build stops if an example
that should verify is rejected, or the other way round. Results are kept in
book/dafny-cache.json, so unchanged examples are not checked again.
Use `python3 book/build.py --fresh` to ignore the cache and check everything.
"""
import re,html,json,subprocess,os,sys,glob,markdown
HERE=os.path.dirname(os.path.abspath(__file__));os.chdir(os.path.dirname(HERE));sys.path.insert(0,HERE)
import svg
CACHE='book/dafny-cache.json'
PATHS={os.path.basename(p)[:-4]:p for p in sorted(glob.glob('src/*/*.dfy'))}
esc=lambda s:html.escape(s,quote=False)
cache=json.load(open(CACHE)) if os.path.exists(CACHE) and '--fresh' not in sys.argv else {}
env=dict(os.environ,PATH=os.environ['PATH']+os.pathsep+os.path.expanduser('~/.dotnet/tools'))
def save(): json.dump(cache,open(CACHE,'w'),indent=0,sort_keys=True)
def disp(n): return re.sub(r'^(bad|good|p|ex|q|std|fp|t|fn)_','',n)+'.dfy'
def src(n): return open(PATHS[n]).read().rstrip()+'\n'
def run(kind,n):
    s=src(n);key=kind+n
    if cache.get(key,{}).get('src')==s: return cache[key]
    std=['--standard-libraries'] if 'Std.' in s else []
    a=['dafny',kind]+std+(['--show-snippets:false'] if kind=='verify' else [])+[PATHS[n]]
    r=subprocess.run(a,capture_output=True,text=True,env=env)
    out='\n'.join(l for l in (r.stdout+r.stderr).splitlines() if l.strip())
    out=out.replace(PATHS[n],disp(n)).replace(n+'.dfy',disp(n))
    cache[key]=dict(src=s,out=out,rc=r.returncode);save();return cache[key]
used=set()
def part(n):
    name,_,reg=n.partition('#');s=src(name);used.add(name)
    if reg: s=re.search(r'//@begin '+reg+r'\n(.*?)//@end',s,re.S).group(1)
    return re.sub(r'(?m)^//@.*\n','',s).strip('\n')
def code(n,status=None,plain=False):
    name=n.split('#')[0];rc=run('verify',name)['rc']
    if status is None: status='ok' if rc==0 else 'no'
    assert (rc==0)==(status=='ok'),n
    assert 'unusual' not in run('verify',name)['out'],n
    regs=re.findall(r'//@begin (\w+)',src(name));reg=n.partition('#')[2]
    cap=disp(name)+(f' (part {regs.index(reg)+1} of {len(regs)})' if reg else '')
    if plain: cap='';
    st={'ok':'<span class="st ok">verified</span>','no':'<span class="st no">rejected</span>'}[status] if not plain else ''
    d={}
    if status=='no' or n=='bad_assume':
        for x in re.finditer(r'\.dfy\((\d+),\d+\): (Error|Warning|Related)',run('verify',name)['out']): d.setdefault(x[1],x[1]+('r' if x[2]=='Related' else ''))
    er=f' data-err="{",".join(d.values())}"' if d else ''
    return f'<figure class="code"><figcaption><b>{cap}</b>{st}<button type="button" class="copy">Copy</button></figcaption><pre tabindex="0"><code class="dfy"{er}>{esc(part(n))}</code></pre></figure>'
def errs(n):
    r=run('verify',n);assert r['rc'] or 'Warning' in r['out'],n
    o=[]
    for l in r['out'].splitlines():
        m=re.match(r'^(\S+\.dfy)\((\d+),\d+\): (Error|Warning|Related location): (.*)$',l)
        if m:
            k={'Error':'e','Warning':'w','Related location':'r'}[m[3]]
            li=f'<li class="{k}"><b>Line {m[2]}</b> {esc(m[4])}</li>'
            if li not in o: o.append(li)
    return '<ul class="says" aria-label="What the verifier says">'+''.join(o)+'</ul>'
def macro(l):
    m=re.match(r'^@@(\w+) (.*)$',l)
    k=m[1];a=[x.strip() for x in m[2].split('|')] if k!='ex' else None
    if k=='code': return code(a[0])
    if k=='out':
        r=run('run',a[0]);assert r['rc']==0,(a[0],r['out'])
        o='\n'.join(x.rstrip() for x in r['out'].splitlines() if 'program verifier' not in x)
        return f'<div class="out"><span>dafny run {disp(a[0])}</span><pre>{esc(o)}</pre></div>'
    if k=='test':
        n=a[0];s=src(n);key='test'+n
        if cache.get(key,{}).get('src')!=s:
            x=subprocess.run(['dafny','test']+(['--standard-libraries'] if 'Std.' in s else [])+[PATHS[n]],capture_output=True,text=True,env=env)
            cache[key]=dict(src=s,out=x.stdout);save()
        o='\n'.join(l.replace('\t','  ').replace(os.path.dirname(PATHS[n])+'/','').replace(n+'.dfy',disp(n)) for l in cache[key]['out'].splitlines() if l.strip() and 'program verifier' not in l and 'halted' not in l)
        assert 'PASSED' in o,o
        return f'<div class="out"><span>dafny test {disp(n)}</span><pre>'+esc(o).replace('PASSED','<b class="p">PASSED</b>').replace('FAILED','<b class="f">FAILED</b>')+'</pre></div>'
    if k=='err':
        txt=m[2].partition('|');n=txt[0].strip()
        return f'<div class="errb">{code(n,"no")}{errs(n)}<p>{inl(txt[2].strip())}</p></div>'
    if k=='fix':
        return f'<div class="fix"><div class="was">{code(a[0],"no")}{errs(a[0])}</div><div class="now">{code(a[1],"ok")}</div></div>'
    if k=='fn':
        n,_,c=m[2].partition('|')
        return f'<aside class="asfn"><h3>As a function</h3><p>{inl(c.strip())}</p>{code(n.strip())}</aside>'
    if k=='svg':
        n,_,c=m[2].partition('|')
        return f'<figure class="pic">{svg.get(n.strip())}<figcaption>{inl(c.strip())}</figcaption></figure>'
    if k=='widget': return W[a[0]]
    if k=='quiz':
        n,ans,ex=[x.strip() for x in m[2].split('|',2)]
        rc=run('verify',n)['rc'];assert (rc==0)==(ans=='yes'),n;used.add(n)
        return (f'<section class="quiz" data-a="{ans}"><h3>Will it verify?</h3><figure class="code"><pre tabindex="0"><code class="dfy">{esc(part(n))}</code></pre></figure>'
          f'<div class="btns"><button type="button" data-v="yes">Yes, verified</button><button type="button" data-v="no">No, rejected</button></div>'
          f'<details><summary>Show the answer</summary><p><b>{"Verified." if ans=="yes" else "Rejected."}</b> {inl(ex)}</p></details></section>')
    if k=='ex':
        ti,rest=m[2].split('|',1);p,n=rest.rsplit('|',1)
        return f'<section class="ex"><h3>Your turn: {esc(ti.strip()[0].lower()+ti.strip()[1:])}</h3><p>{inl(p.strip())}</p><details><summary>Show a solution</summary>{code(n.strip())}</details></section>'
    raise Exception(l)
def md(s): return markdown.markdown(s,extensions=['tables','fenced_code','sane_lists'])
def inl(s): return re.sub(r'^<p>|</p>$','',md(s))
W=json.load(open('book/widgets.json'))
def say(t):
    rows=[l.split(' ~~ ',1) for l in t.strip().split('\n')]
    return '<aside class="say"><h3>Read it aloud</h3><dl>'+''.join(f'<dt><code>{esc(c)}</code></dt><dd>{inl(w)}</dd>' for c,w in rows)+'</dl></aside>'
def chapter(path):
    s=open(path).read();h,s=s.split('\n',1)
    num,title,lead=[x.strip() for x in h[2:].split('|')]
    B={}
    def put(x): k=f'QQBLOCK{len(B)}QQ';B[k]=x;return '\n\n'+k+'\n\n'
    s=re.sub(r'(?ms)^:::(tip|warn) (.*?)\n(.*?)^:::$',lambda m:put(f'<aside class="{m[1]}"><h3>{inl(m[2])}</h3>{md(m[3])}</aside>'),s)
    s=re.sub(r'(?ms)^:::say\n(.*?)^:::$',lambda m:put(say(m[1])),s)
    s=re.sub(r'(?m)^@@.*$',lambda m:put(macro(m[0])),s)
    h=md(s)
    for k,v in B.items(): h=h.replace(f'<p>{k}</p>',v)
    assert 'QQBLOCK' not in h
    def fence(m):
        lang=m[1] or '';return f'<figure class="code"><figcaption><b>{ {"sh":"Terminal","toml":"dfyconfig.toml","python":"Python","csharp":"C#","dafny":"Dafny"}.get(lang,"")}</b><button type="button" class="copy">Copy</button></figcaption><pre tabindex="0"><code class="{ {"dafny":"dfy"}.get(lang,"sh")}">{m[2].rstrip()}</code></pre></figure>'
    h=re.sub(r'<pre><code(?: class="language-(\w+)")?>(.*?)</code></pre>',fence,h,flags=re.S)
    def tab(m):
        x=m[0];n=x.split('</tr>')[0].count('<th>')
        return f'<div class="tw"><table class="{"stack" if n>2 else ""}">'+x[7:]+'</div>'
    h=re.sub(r'<table>.*?</table>',tab,h,flags=re.S)
    i=0
    def hid(m):
        nonlocal i;i+=1;return f'<h2 id="ch{num}-{i}">'
    h=re.sub(r'<h2>',hid,h)
    return int(num),title,lead,h
C=[chapter(p) for p in sorted(glob.glob('book/chapters/*.md'))]
titles=[c[1] for c in C]
nav=''.join(f'<li><a href="#ch{n}" data-ch="{n}"><span>{n}</span>{esc(t)}</a></li>' for n,t,_,_ in C)
lst=''.join(f'<li><a href="#ch{n}" data-ch="{n}"><b>{n}. {esc(t)}</b><span>{inl(l)}</span></a></li>' for n,t,l,_ in C)
body=''
for n,t,l,h in C:
    nx=f'<a class="next" href="#ch{n+1}">Next: {esc(titles[n])}</a>' if n<len(C) else '<a class="next" href="#top">Back to the cover</a>'
    body+=f'''
<article id="ch{n}" aria-labelledby="t{n}">
<header class="open">{svg.sprig(n)}<p class="no">Chapter {n}</p><h1 id="t{n}">{esc(t)}</h1><p class="lead">{inl(l)}</p></header>
<div class="col">
{h}
<footer class="end"><button type="button" class="done" data-ch="{n}" aria-pressed="false">Mark chapter {n} as finished</button>{nx}</footer>
</div></article>'''
n_ok=sum(1 for u in used if run('verify',u)['rc']==0)
print('snippets',len(used),'verified',n_ok,'rejected on purpose',len(used)-n_ok)
page=open('book/template.html').read()
for k,v in dict(NAV=nav,LIST=lst,BODY=body,WREATH=svg.wreath(titles),NPROG=str(len(used)),NOK=str(n_ok),NBAD=str(len(used)-n_ok)).items(): page=page.replace('{{'+k+'}}',v)
open('docs/index.html','w').write(page);print(len(page)//1024,'KB', len(re.sub('<[^>]+>',' ',re.sub(r'(?s)<pre.*?</pre>|<svg.*?</svg>|<script.*?</script>|<style.*?</style>','',page)).split()),'words')
# Dafny and the file test leave a few things behind; tidy up
import shutil
for p in glob.glob('src/*/*'):
    if os.path.isdir(p): shutil.rmtree(p,ignore_errors=True)
    elif not p.endswith('.dfy'): os.remove(p)
if os.path.exists('notes-test.txt'): os.remove('notes-test.txt')
