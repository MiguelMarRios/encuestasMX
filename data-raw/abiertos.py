# Registro y diccionarios de las encuestas con datos abiertos. Lee los zips que baja abiertos_descarga.sh,
# comprueba que las llaves sean únicas y escribe abiertos.json, que abiertos.R compacta en R/sysdata.rda
import zipfile,re,csv,io,os,json,collections,sys
from concurrent.futures import ProcessPoolExecutor
import pandas as pd
csv.field_size_limit(10**9)
def dec(b,cp=None):
    for e in ([cp] if cp else []) + ['utf-8-sig','cp1252','latin1']:
        try: return b.decode(e).replace('\r\n','\n').replace('\r','\n')
        except UnicodeDecodeError: pass
def filas(b,cp=None): return [[re.sub(r'\s+',' ',c).strip() for c in r] for r in csv.reader(io.StringIO(dec(b,cp)))]
OMITE=('indice_tablas','bitacora')
def tabla(enc,base):
    b=re.sub(r'\.csv$','',base.lower()).strip()
    b=re.sub(r'conjunto_(de_)?datos_','',b); b=re.sub(r'^encig\d+_\d+_','',b); b=re.sub(r'^(tr_)?'+enc+r'_','',b)
    b=re.sub(r'_(ensasic|'+enc+r')(_?\d+)*','',b); b=re.sub(r'_anual','',b); b=re.sub(r'^(20\d\d|\d\d)_(?=[a-z])','',b); b=re.sub(r'(_\d{4}|_\d\d)+$','',b) if enc=='ensu' else re.sub(r'_20\d\d(_\d\d)?$','',b)
    b=b.replace('.','_')
    m={'endutih':{'hogar':'hogares','residente':'residentes','usuario':'usuarios','usuario2':'usuarios2','vivienda':'viviendas'},'enadid':{'tfec_hemb':'tfechisemb','tmmujer1':'tmujer1','tmmujer2':'tmujer2'},
       'encig':{'residentes_sec_2':'residentes'},'mopradef':{},'envipe':{'tviv':'tvivienda'},'enasic':{}}.get(enc,{})
    if enc=='ensu': b=re.sub(r'^ensu_','',b); b=re.sub(r'^(cb|cs|viv)t$',r'\1',b)
    if enc=='encig' and re.match(r'sec1_',b): b='principal'
    if enc=='mopradef' and (re.match(r'mopradef|20|$',b)): b='tmopradef'
    if enc=='molec' and re.match(r'20|molec',b): b='tmolec'
    return m.get(b,b)
ID=lambda c:re.search(r'^(nt_tipo|nd_tipo|u_eve|n_mig|renglon|entidad|num_hog|upm|viv_sel|hogar|hog_mud|n_ren\w*|num_?ren|folio|control|id_\w+|llave\w*|cd_a|ent|cve_ent|con|v_sel|n_hog|h_mud|per|tipo|mes_cal|ca|d_sem|n_pro_viv|ap7_\w*|p7_tra|n_tra|r_def)$',c)
NIV=['viv','hog','per','ev']
SIS=[dict(viv=['id_viv'],hog=['id_hog'],per=['id_per'],ev=[['id_tra'],['id_tra','nt_tipo'],['id_del'],['id_del','nd_tipo']])]
for b in ('upm','folio','control'): SIS.append(dict(viv=[b,'viv_sel'],hog=['hogar'],per=[['n_ren'],['num_ren'],['numren']],ev=[['n_mig'],['renglon']]))
SIS+= [dict(viv=['upm','viv_sel'],hog=['hogar'],per=[['n_ren']],ev=[['id_del']]),dict(viv=['llaveviv'],hog=['llavehog'],per=[['llavesde'],['llavemod'],['llaveper']],ev=[]),
 dict(viv=['ent','con','v_sel'],hog=['n_hog'],per=['n_ren'],ev=[]),dict(viv=['ent','con','upm','n_pro_viv','v_sel'],hog=['n_hog'],per=['n_ren'],ev=[]),
 dict(viv=['upm','v_sel'],hog=['-'],per=['n_ren'],ev=[['n_tra'],['n_tra','u_eve']]),dict(viv=['folio','entidad','control','viv_sel'],hog=['-'],per=['-'],ev=[]),dict(viv=['folio'],hog=['-'],per=['n_ren'],ev=[]),
 dict(viv=['folio','control','viv_sel'],hog=['hog_mud'],per=['-'],ev=[]),dict(viv=['folio','viv_sel','control','entidad'],hog=['num_hog','hog_mud'],per=['-'],ev=[])]
def alt(x): return [] if not x else x if isinstance(x[0],list) else [x]
def llave(d,t,S):
    ok=lambda q: all(c in d for c in q)
    if not ok(S['viv']): return None
    v=S['viv']; hv=re.search(r'^t?(viv|hog)',t) and not t.startswith('thog_unip'); h=[x for x in alt(S['hog']) if ok(x)]; H=h[0] if h else []
    p=[] if hv else [x for x in alt(S['per']) if ok(x)]; c=[]
    for x in p: c+=[v+H+x]
    c+=([v] if re.search('^t?viv',t) else [])+[v+H,v]
    for x in alt(S['ev']):
        if ok(x): c+= [v+H+(p[0] if p else [])+x, v+H+x]
    ev=[x for x in c if re.search('id_tra|id_del|renglon|n_mig',' '.join(x))]
    if re.search('tfec|tmigr|tmod_vic|sec_[678]',t): c=ev+c
    for q in c:
        if not d.duplicated(q).any(): return q
    return None
def catalogo(v,desc,c,cat): return cat.get(c) or cat.get(v)
def una(n):
    p=n.split('_'); enc=p[0]; ed=int(p[1]); tr=p[2] if len(p)>2 else ''
    Z=zipfile.ZipFile(f'zip/{n}.zip'); N={i.filename.replace('\\','/'):i for i in Z.infolist() if i.filename.lower().endswith('.csv')}
    datos=[f for f in N if not re.search(r'dicci|catalogo|metadat',f.lower()) and not any(o in f.lower() for o in OMITE)]
    dics=[f for f in N if 'dicci' in f.lower().rsplit('/',2)[-2 if '/' in f else 0] or 'dicci' in os.path.basename(f).lower()]
    p0={x.split('/')[0] for x in N}; pre=p0.pop()+'/' if len(p0)==1 and 'conjunto' not in list(N)[0].split('/')[0].lower() else ''
    rz=lambda x:x[len(pre):].split('/')[0]
    T=[];V=[];C=[];log=[];D={}
    for f in datos:
        t=tabla(enc,os.path.basename(f)); raiz=rz(f)
        b=Z.read(N[f]); head=next(csv.reader(io.StringIO(dec(b[:200000])))); cols=[c.strip().strip('"\ufeff').lower() for c in head]
        ids=[c for c in cols if ID(c)]
        d=pd.read_csv(io.BytesIO(b),dtype=str,encoding='latin1',header=0,names=cols,usecols=ids+[c for c in cols if re.match(r'upm|est_|fac',c)] if len(set(cols))==len(cols) else None,keep_default_na=False,low_memory=False)
        if d.iloc[:5].map(lambda x:x!=x.strip()).any().any(): d=d.apply(lambda c:c.str.strip())
        D[t]=d; k=None
        fac=[c for c in cols if re.match(r'fac',c) and not c.endswith('_am')]
        upm='upm_dis' if 'upm_dis' in cols else 'upm' if enc=='enti' else None; est='est_dis' if 'est_dis' in cols else 'est_d' if 'est_d' in cols else None
        T.append(dict(encuesta=enc,edicion=ed,trimestre=tr,tabla=t,archivo=f,llaves=', '.join(k) if k else '',upm=upm,estrato=est,factores=fac,nupm=int(d[upm].nunique()) if upm in d else 0,nest=int(d[est].nunique()) if est in d else 0,n=len(d),cols=len(cols)))
        # diccionario de esta tabla
        Dn=lambda x: re.sub(r'__+','_',re.sub(r'diccionario_(de_)?datos_','',os.path.basename(x).lower()))
        mio=[x for x in dics if rz(x)==raiz] if '/' in f and raiz.lower() not in('conjunto_de_datos',) and any(rz(x)==raiz for x in dics) else []
        if len(mio)!=1:
            z=[x for x in (mio or dics) if tabla(enc,Dn(x))==t]; mio=z or (dics if len(dics)==1 else [])
        if not mio: log.append((n,t,'SIN DICCIONARIO',[os.path.basename(x) for x in dics][:3])); continue
        cp=None; arregla=(lambda x:x.encode('latin1','replace').decode('cp850')) if n=='mopradef_2023' else (lambda x:x)
        R=filas(Z.read(N[mio[0]]),cp); cat={re.sub(r'\.csv$','',os.path.basename(x)).strip().lower():x for x in N if 'catalogo' in x.lower().rsplit('/',1)[0] and (rz(x)==raiz or not '/conjunto' in f and raiz=='conjunto_de_datos')}
        if not cat: cat={re.sub(r'\.csv$','',os.path.basename(x)).strip().lower():x for x in N if 'catalogo' in x.lower().rsplit('/',1)[0] and x.count('/')==1}
        if R[0][0]=='RANGO_CLAVES': R[0]=R[0][1:]+R[0][:1]
        h=[re.sub(r'[^a-z_]','',c.lower().replace('ó','o').replace('á','a').replace('é','e')) for c in R[0]]; vistos={}
        ix=lambda *p:next((i for i,c in enumerate(h) if any(re.match(q,c) for q in p)),None)
        if h[0] in('campo','columna') or 'metadatos' in h:
            iv,ide,ty,ra,me=0,1,ix('tipo'),ix('rango','codigo_val','codigoval'),ix('metadat')
            for r in R[1:]:
                if len(r)<2 or not r[0]: continue
                v=r[0].lower(); m=r[me] if me is not None and me<len(r) else ''; x='N' if re.match('num',(r[ty] or '').lower()) else 'C'
                if v in vistos: continue
                vistos[v]=1; V.append([enc,ed,tr,t,v,r[ide],x,(r[ra] if ra is not None and ra<len(r) else '').strip('[]')])
                m=re.sub(r',?"\s*(?=\d)',', ',m); m=re.sub(r'([,;]\s*)(\d{1,2})(?=[A-Za-zÁÉÍÓÚÑáéíóúñ¿])',r'\1\2 ',m).replace('215,000 a','2 15,000 a')  # erratas del INEGI: "2No", "215,000"
                M=[]; ult=-1
                for w in re.finditer(r'(^|(?<!\d)[,;]\s*|[,;]\s+|\s)(\d{1,3}(?:\s*-\s*\d{1,3})?)\s*[=.]?\s+(?=[A-Za-zÁÉÍÓÚÑáéíóúñ¿"“(]|\d{1,3},\d{3})',m):
                    c0=int(re.match(r'\d+',w[2])[0]); sig=m[w.end():w.end()+1]
                    if c0>ult and (w[1]=='' or w[1].strip() or sig.isupper() or sig in '¿"“('): M.append(w); ult=c0
                for i,w in enumerate(M):
                    et=m[w.end():M[i+1].start() if i+1<len(M) else len(m)].strip(' ,;')
                    C.append([enc,ed,tr,t,v,w[2],et])
                if v=='sexo' and [x[6] for x in C[-2:]]==['Sí','No'] and C[-1][4]=='sexo': C[-2][6]='Hombre'; C[-1][6]='Mujer'
        elif re.match('nombre',h[0]):
            iv=ix('nem','mnem','mne','n?emon') ; iv=iv if iv is not None else next((i for i,c in enumerate(R[0]) if re.search('NEM|MNEM',c.upper())),3); ic=ix('cat'); ty=ix('tipo'); ra=ix('rango'); usados=set()
            for r in R[1:]:
                r=r+['']*(len(h)-len(r)); v=r[iv].lower()
                if not v or v in vistos: continue
                vistos[v]=1; pr=ix('pregunta'); ds=r[0]+(' '+r[pr] if pr and r[pr] else ''); rg=r[ra] if ra is not None else ''
                x='N' if re.match('n',(r[ty] or '').lower()) else 'C'; V.append([enc,ed,tr,t,v,arregla(ds),x,rg if len(rg)<40 else ''])
                c=re.sub(r'\.csv$','',r[ic].lower()) if ic is not None else ''; a=cat.get(c) or cat.get(v) or cat.get('c_'+c)
                if a:
                    for q in filas(Z.read(N[a]),cp)[1:]:
                        if len(q)>1 and q[0]!='' and q[1]!='': C.append([enc,ed,tr,t,v,q[0],q[1]])
        else:
            i0=next((i for i,r in enumerate(R) if any(c.lower() in('variable','mnemónico','nemónico') for c in r)),None)
            if i0 is None: log.append((n,t,'FORMATO',R[14:18])); continue
            cur=None; preg=''
            for r in R[i0+1:]:
                r=r+['']*(10-len(r))
                if r[1] and not r[4]: preg=r[1]
                if r[4] and r[4].lower() in('nemónico','(3)'): continue
                if r[4] and re.match(r'[A-Za-z]\w*$',r[4]):
                    cur=r[4].lower()
                    if cur in vistos: cur=None; continue
                    vistos[cur]=1; V.append([enc,ed,tr,t,cur,(preg+' ' if re.match(r'[\d(]',preg) and preg not in r[3] else '')+(r[3] if not re.match(r'[\d(]',preg) or r[3].lower() not in preg.lower() else ''),'N' if r[5].lower().startswith('n') else 'C',r[7] if len(r[7])<40 else ''])
                if cur and re.match(r'\d{1,3}$',r[7]) and len(r)>8 and r[8]: C.append([enc,ed,tr,t,cur,r[7],r[8]])
        falt=[c for c in cols if c not in vistos]
        log.append((n,t,'ok',len(cols),'sin dic:',falt[:8],len(falt),'cat:',len(cat),'llave:','','fac:',fac))
    mej=None
    for S in SIS:
        K={t:llave(d,t,S) for t,d in D.items()}; m=sum(x is not None for x in K.values())
        if m and (mej is None or m>mej[0]): mej=(m,K)
        if m==len(D): break
    K=mej[1] if mej else {}
    for t in T: t['llaves']=', '.join(K.get(t['tabla']) or [])
    sd=next((x for x in('tsdem','tcsdempo','sdem','sd','cs','residentes') if x in D),None)
    for t in T:
        k=K.get(t['tabla']); 
        if not k: log.append((n,'!!',t['tabla'],'SIN LLAVE')); continue
        if sd and t['tabla']!=sd:
            q=[c for c in k if c in (K[sd] or [])]; a=set(map(tuple,D[sd][q].values)); b=D[t['tabla']][q].drop_duplicates(); p_=sum(tuple(x) in a for x in b.values)/len(b)
            if p_<.999 or len(q)<len(k): log.append((n,'~~',t['tabla'],k,'en',sd,round(p_,3),'propias',[c for c in k if c not in q]))
    return T,V,C,log
if __name__=='__main__':
    L=[l.split()[0] for l in open('lista.txt') if not re.match('enasem',l)]
    if len(sys.argv)>1: L=[x for x in L if re.search(sys.argv[1],x)]
    T=[];V=[];C=[];G=[]
    with ProcessPoolExecutor(2,max_tasks_per_child=1) as e:
        for a,b,c,d in e.map(una,L): T+=a;V+=b;C+=c;G+=d
    for g in G: print(*g)
    print(len(T),len(V),len(C)); json.dump(dict(T=T,V=V,C=C),open('abiertos.json','w'),ensure_ascii=False)
