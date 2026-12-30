import glob,csv,io,re,os,collections,json
def rd(f):
    b=open(f,'rb').read()
    for e in('utf-8-sig','cp1252','latin1'):
        try:t=b.decode(e);break
        except UnicodeDecodeError:pass
    t=t.replace('\r\n','\n').replace('\r','\n')
    return [[re.sub(r'\s+',' ',c).strip() for c in r] for r in csv.reader(io.StringIO(t))]
TAB={'enigh':{'concentradohogar':'concentrado','hogares':'hogares','poblacion':'poblacion','viviendas':'viviendas','vivienda':'viviendas','ingresos':'ingresos'},'enoe':{k:k for k in('viv','hog','sdem','coe1','coe2')},'envipe':{k:k for k in('tvivienda','thogar','tsdem','tper_vic1','tper_vic2','tmod_vic')}}
V=[];C=[];log=[]
for d in sorted(glob.glob('en*_*')):
    p=d.split('_');enc,ed,tr=p[0],int(p[1]),(p[2] if len(p)>2 else '')
    for t in sorted(os.listdir(d)):
        if not os.path.isdir(d+'/'+t): continue
        m=re.match(r'(?:conjunto_de_datos_)?(.+?)_en(?:igh|oe|oen|vipe)',t.lower()); n=TAB[enc].get(m[1] if m else '')
        if not n: continue
        sub=[x for x in os.listdir(f'{d}/{t}')]
        df=[f for x in sub if 'iccion' in x.lower() for f in glob.glob(f'{d}/{t}/{x}/*.csv')]
        cat={os.path.splitext(os.path.basename(f))[0].lower():f for x in sub if 'atalogo' in x.lower() for f in glob.glob(f'{d}/{t}/{x}/*.csv')}
        if not df: log.append((d,t,'sin dicc'));continue
        R=rd(df[0]); h=[c.lower() for c in R[0]]
        nv=0;nc=0;falt=[]
        if 'nombre_campo' in h[0]:
            if not any(re.match('nem|mnem|variable|campo',c) for c in h): print('ENC',d,t,h)
            iv=next((i for i,c in enumerate(h) if re.match('nem|mnem',c)),3); ic=next((i for i,c in enumerate(h) if c.startswith('cat')),4); ir=next((i for i,c in enumerate(h) if c.startswith('rango')),None); ine=next((i for i,c in enumerate(h) if 'especificado' in c),None)
            for r in R[1:]:
                if len(r)<=iv or not r[iv]: continue
                v=r[iv].lower(); V.append([enc,ed,tr,n,v,r[0],r[2][:1].upper(),r[ir] if ir is not None and len(r)>ir else '',r[ine] if ine is not None and len(r)>ine else '']);nv+=1
                k=re.sub(r'\.csv$','',r[ic].lower()) if len(r)>ic else ''
                k=k if k in cat else (v if v in cat else '')
                if k:
                    if len(cat)>0:
                        for q in rd(cat[k])[1:]:
                            if len(q)>1 and q[0]!='' and q[1]: C.append([enc,ed,tr,n,v,q[0],q[1]]);nc+=1
                elif len(r)>ic and r[ic]: falt.append(v)
        else:
            i0=next(i for i,r in enumerate(R) if any(c.lower()=='variable' for c in r)); cur=None
            for r in R[i0+2:]:
                r=r+['']*(6-len(r))
                if r[1]: cur=r[1].lower(); V.append([enc,ed,tr,n,cur,r[2],r[3][:1].upper(),'','']);nv+=1
                if cur in cat or not cur: pass
                elif r[4]!='' and r[5]!='' : C.append([enc,ed,tr,n,cur,r[4],r[5]]);nc+=1
            vv=[x for x in V if x[:4]==[enc,ed,tr,n]]
            for x in vv:
                if x[4] in cat:
                    for q in rd(cat[x[4]])[1:]:
                        if len(q)>1 and q[0]!='' and q[1]: C.append([enc,ed,tr,n,x[4],q[0],q[1]]);nc+=1
        log.append((d,n,nv,nc,len(cat),falt[:6]))
GEO={'loc','cve_loc','mun','cve_mun','cvegeo','ubica_geo','ubicageo','nom_ent','nom_mun','cve_ent','ent','ageb','nom_loc'}
C=[c for c in C if c[4] not in GEO]
for l in log:
    if l[0]=='enigh_2024': print(l)
print(len(V),len(C)); big=collections.Counter(tuple(c[:5]) for c in C).most_common(25);print(big)
json.dump({'V':V,'C':C},open('dic.json','w'),ensure_ascii=False)
