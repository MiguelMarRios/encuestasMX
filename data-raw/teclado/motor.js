'use strict';
let D=null;const plano=s=>s.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase();
const FN={},ENC={},TB={},VL=[];
function prepara(d){D=d;d.enc.forEach((e,i)=>ENC[e[0]]={i,n:e[1],t:e[2],q:plano(e.join(' '))});
 d.fn.forEach(f=>{f.q=plano(f.n.replace(/_/g,' ')+' '+f.t);FN[f.n]=f});
 d.tb.forEach((t,i)=>{const e=d.enc[t[0]][0];(TB[e]||(TB[e]=[])).push({e,y:t[1],q:t[2],t:t[3],u:d.un[t[4]],d:t[5],l:t[6],i})});
 d.li=d.li.map(x=>{let a=0;return x.map(z=>a+=z)});d.dq=d.de.map(plano);d.nq=d.vn;d.cq=null}
const vars=l=>VL[l]||(VL[l]=D.li[l].map(i=>({i,n:D.vn[i],d:D.de[D.vd[i]],q:D.dq[D.vd[i]],c:D.vc[i]})));
const codigos=v=>{if(!v||!D.co[v.c])return[];const l=D.co[v.c].split('\u001e').map(x=>x.split('\u001f'));return l.some(x=>x[1]&&!/^(no (sabe|resp|espec|aplica|cont)|blanco|ns\b|nr\b)|no especificad/i.test(x[1]))?l:[]};
const EDOS='Aguascalientes,Baja California,Baja California Sur,Campeche,Coahuila,Colima,Chiapas,Chihuahua,Ciudad de México,Durango,Guanajuato,Guerrero,Hidalgo,Jalisco,Estado de México,Michoacán,Morelos,Nayarit,Nuevo León,Oaxaca,Puebla,Querétaro,Quintana Roo,San Luis Potosí,Sinaloa,Sonora,Tabasco,Tamaulipas,Tlaxcala,Veracruz,Yucatán,Zacatecas'.split(',').map((e,i)=>[(''+(i+1)).padStart(2,'0'),e]);
const claves=/^(upm|est|fac|id_|llave|nom_|viv_sel|folio|control|hogar$|n_ren|numren|num_ren|cve_|cvegeo|per$|v_sel|n_hog|estrato$|factor|upm_dis)/;
const CASA=['cve_ent','sexo','sex','sexo_jefe','edad','eda','estrato','tloc','t_loc','tam_loc','dominio','nivel','niv','escolari','clase1'];

// Texto en piezas
const RE=/#[^\n]*|"(?:\\.|[^"\\])*"?|'(?:\\.|[^'\\])*'?|`[^`]*`?|[A-Za-z_.\u00C0-\u024F][\w.\u00C0-\u024F]*|\d+\.?\d*(?:[eE][-+]?\d+)?L?|\|>|%[^%\s]*%|<-|==|!=|<=|>=|&&|\|\||\n|[ \t]+|[^]/g;
function piezas(s){const o=[];let m;RE.lastIndex=0;while((m=RE.exec(s))){const x=m[0],c=x[0];
 o.push({x,i:m.index,t:c==='#'?'com':c==='"'||c==="'"?'txt':/[A-Za-z_.`\u00C0-\u024F]/.test(c)?'id':/\d/.test(c)?'num':x==='\n'?'nl':/\s/.test(c)?'esp':'op'})}return o}
const abierta=p=>p.t==='txt'&&(p.x.length<2||p.x[p.x.length-1]!==p.x[0]||/(^|[^\\])(\\\\)*\\["']$/.test(p.x));
const suelta=x=>x.replace(/^["']|["']$/g,'');

// Qué tabla queda después de cada función
function tablaDe(e,y,t,q){const l=TB[e];if(!l)return null;const c=l.filter(x=>x.y==y&&x.t===t);return c.find(x=>x.q==(q||0))||c[0]||null}
// Un argumento puede ser un objeto o una llamada: disenar(codificar(x))
function valor(x,objs){x=(x||'').trim();if(!x)return null;if(objs[x])return objs[x];return/^[\w.:]+\s*\(.*\)$/s.test(x)?lee(x,objs).est:null}
function aplica(est,f,objs){const a={};let k=0;const orden=(FN[f.fn]||{a:[]}).a.map(z=>z[0]);const libres=orden.filter(z=>!f.args.some(b=>b.n===z));
 if(f.tubo)k=1;f.args.forEach(b=>{a[b.n||libres[k++]||('#'+k)]=b.v});
 const ob=x=>valor(x,objs);let base=f.tubo?est:ob(a[orden[0]])||ob(f.args[0]&&f.args[0].v);
 switch(f.fn){
  case'leer_encuesta':case'marcar_encuesta':{const e=suelta((a.encuesta||'').trim()).toLowerCase(),y=+(a.edicion||0),t=suelta((a.tabla||'').trim()).toLowerCase(),q=+(a.trimestre||0);const tb=tablaDe(e,y,t,q);
   return{k:'tabla',tb,e,cod:/TRUE|T\b/.test(a.codificar||''),mal:revisaLectura(e,y,t,q,a)}}
  case'leer_ensanut':{const y=+(a.anio||0),t=suelta((a.tabla||'').trim());return{k:'tabla',tb:tablaDe('ensanut',y,t,0),e:'ensanut',cod:!/FALSE/.test(a.codificar||''),mal:y&&t?revisaLectura('ensanut',y,t,0,{encuesta:'"',edicion:1,tabla:1}):''}}
  case'codificar':return base&&{...base,cod:true};case'corregir_datos':case'armonizar':case'grupos_edad':case'poner_diccionario':return base;
  case'unir_tablas':{const o=ob(f.tubo?f.args[0]&&f.args[0].v:a.y);return base&&{...base,mas:[...(base.mas||[]),...(o&&o.tb?[o.tb]:[])]}}
  case'apilar_ediciones':{const o=ob((f.args[0]||{}).v);return o||base||{k:'tabla'}}
  case'disenar':case'disenar_calibrado':return{...(base||{}),k:'diseno'};
  case'estimar':case'calcular_indicador':case'comparar_ediciones':case'estimar_areas':case'encuestas_disponibles':case'resumen_encuestas':case'consultar_diccionario':case'indicadores_disponibles':return{k:'res',de:f.fn,tb:base&&base.tb};
  case'revisar_datos':return{k:'rev',tb:base&&base.tb};
  case'filter':case'mutate':case'select':case'subset':case'transform':case'arrange':case'head':return base;
  default:return FN[f.fn]?{k:'res',de:f.fn}:base&&f.tubo?base:null}}
function rango(a){a=[...new Set(a)].sort((x,y)=>x-y);const o=[];let i=0;while(i<a.length){let j=i;while(a[j+1]===a[j]+1)j++;o.push(j>i+1?a[i]+' a '+a[j]:j>i?a[i]+' y '+a[j]:''+a[i]);i=j+1}return o.join(', ')}
function revisaLectura(e,y,t,q,a){if(!a.encuesta||!/^["']/.test(a.encuesta.trim()))return'';const l=TB[e];if(!l)return`No conozco la encuesta “${e}”.`;const n=ENC[e].n;
 if(!a.edicion||!y)return'';const ly=l.filter(x=>x.y==y);if(!ly.length)return`La ${n} está disponible para ${rango(l.map(x=>x.y))}.`;
 if(!a.tabla||!t)return'';const lt=ly.filter(x=>x.t===t);if(!lt.length)return`La ${n} ${y} no tiene la tabla “${t}”. Tiene ${[...new Set(ly.map(x=>x.t))].slice(0,8).join(', ')}.`;
 if(lt[0].q&&!q)return`A la ${n} le falta el trimestre.`;if(lt[0].q&&!lt.some(x=>x.q==q))return`La ${n} ${y} no tiene el trimestre ${q}.`;return''}

// Recorre el código hasta el cursor
function lee(txt,previos){const P=piezas(txt),objs={...(previos||{})},males=[];let pila=[],est=null,ini=true,asig=null,cad=null,ult=null,primero=null,tubo=false,hubo=false;
 const cierra=()=>{if(asig&&est)objs[asig]=est;est=null;ini=true;asig=null;primero=null;tubo=false;hubo=false};
 const marco=()=>pila[pila.length-1];
 for(let k=0;k<P.length;k++){const p=P[k],m=marco();if(p.t==='esp'||p.t==='com')continue;
  if(p.t==='nl'){if(!pila.length&&!(ult&&ult.t==='op'&&!/[)\]}]/.test(ult.x)))cierra();continue}
  if(p.x==='('||p.x==='['||p.x==='{'){const fn=p.x==='('&&ult&&ult.t==='id'&&ult.i+ult.x.length===p.i?ult.x:'';pila.push({fn,c:p.x,args:[],a:{n:null,v:'',i:p.i+1},tubo:!!fn&&tubo&&!pila.length||!!fn&&m&&m.tubo2,est,i:p.i});tubo=false;if(!pila[pila.length-2])hubo=true}
  else if(p.x===')'||p.x===']'||p.x==='}'){const f=pila.pop();if(f){if(f.a.v.trim()||f.a.n)f.args.push(f.a);if(f.fn&&!pila.length){est=aplica(f.est,f,objs);if(est&&est.mal)males.push(est.mal);revisaVars(f,f.est,objs,males)}
     else if(pila.length){marco().a.v+=txt.slice(f.i,p.i+1)}}}
  else if(m){if(p.x===','){m.args.push(m.a);m.a={n:null,v:'',i:p.i+1}}else if(p.x==='='&&m.fn&&/^[\w.]+$/.test(m.a.v.trim())){m.a.n=m.a.v.trim();m.a.v=''}else m.a.v+=(m.a.v&&p.t!=='op'?' ':'')+p.x}
  else{if(p.x==='<-'||p.x==='='&&ult&&ult.t==='id'){asig=ult&&ult.x;est=null;ini=true;hubo=false}
   else if(p.x==='|>'||p.x==='%>%')tubo=true;
   else if(p.t==='id'){if(!hubo&&!tubo){primero=p.x;if(objs[p.x]&&txt[p.i+p.x.length]!=='(')est=objs[p.x]}}
   ini=false}
  ult=p}
 return{P,objs,pila,est,ini,asig,ult,tubo,males,hubo,cierra}}
function revisaVars(f,est,objs,males){const b=f.tubo?est:valor(f.args[0]&&f.args[0].v,objs);if(!b||!b.tb)return;
 if(f.fn==='calcular_indicador'){const a=f.args.find(x=>x.n==='indicador')||f.args[f.tubo?0:1];const v=a&&suelta(a.v.trim());if(v&&!D.ind.some(i=>i[2]===v))males.push(`No hay un indicador “${v}”.`);if(b.cod)males.push('calcular_indicador() va antes de codificar().');if(b.k==='diseno')males.push('calcular_indicador() usa la tabla, no el diseño: quita disenar().');return}
 if(f.fn!=='estimar')return;const nm=nombres(b);if(!nm.size)return;const a=f.args.find(x=>x.n==='variable')||f.args.filter(x=>!x.n)[f.tubo?0:1];const v=a&&/^["']/.test(a.v.trim())&&suelta(a.v.trim());
 if(v&&!nm.has(v)&&!b.arm)males.push(`“${v}” no está en la tabla ${b.tb.t} de la ${ENC[b.tb.e].n} ${b.tb.y}.`);if(b.k==='tabla')males.push('estimar() necesita el diseño: pon disenar() antes.')}
const listaDe=b=>b&&b.tb?[...vars(b.tb.l),...(b.mas||[]).flatMap(t=>vars(t.l))]:[];
const nombres=b=>new Set(listaDe(b).map(v=>v.n));

// Aprende de lo que eliges
let uso={};try{uso=JSON.parse(localStorage.getItem('teclado_uso')||'{}')}catch(e){}
function aprende(k,x){if(!k)return;const c=k+'|'+x;uso[c]=(uso[c]||0)+1;try{localStorage.setItem('teclado_uso',JSON.stringify(uso))}catch(e){}}
const veces=(k,x)=>!k?0:Math.min(3,uso[k+'|'+x]||0);
function punt(q,ws,nom){if(!ws.length)return 1;let s=0;const pl=plano(nom);for(const w of ws){if(pl===w)s+=12;else if(pl.startsWith(w))s+=7;else if(pl.includes(w))s+=4;else{const i=(' '+q).search(new RegExp('[^a-z0-9]'+w.replace(/[^a-z0-9]/g,'.')));if(i>=0)s+=3.5-Math.min(1.5,i/80);else if(w.length>3&&q.includes(w))s+=1;else return 0}}return s}
const palabras=s=>plano(s).split(/[^a-z0-9_]+/).filter(w=>w&&!['de','la','el','los','las','en','y','por','del','con','que','un','una','a'].includes(w));

function sugiere(txt,pos){const antes=txt.slice(0,pos),des=txt.slice(pos),C=lee(antes),P=C.P;let par='',u=P[P.length-1],enTxt=false;
 if(u&&u.t==='com')return{l:[],m:C.males,k:'com'};
 if(u&&(abierta(u))){par=u.x.slice(1);enTxt=true}else if(u&&(u.t==='id'||u.t==='num'))par=u.x;
 const rep=enTxt?par.length+1:par.length,tras=enTxt&&des[0]===u.x[0]?1:0,sig=des.slice(tras).replace(/^ +/,'')[0]||'';let L=[],key='';
 const pon=(ver,ins,d,s=1,extra={})=>{L.push({ver,ins,d:d||'',s:s+veces(key,ver)*1.5,rep,tras,...extra})};
 const f=C.pila[C.pila.length-1],ws=palabras(par);
 // --- dentro de una función
 if(f){let F=f,nivel=C.pila.length-1;while(F&&(!F.fn||F.fn==='c'||F.fn==='as.numeric')&&nivel>0){F=C.pila[--nivel]}
  const fd=FN[F.fn],dadas=F.args.map(a=>a.n).filter(Boolean),pos0=F.args.filter(a=>!a.n).length;
  const orden=(fd?fd.a.map(a=>a[0]):[]).slice(F.tubo?1:0).filter(n=>!dadas.includes(n));const arg=F.a.n||orden[pos0]||'';key=F.fn+':'+arg;
  if(/^(edicion|anio|trimestre)$/.test(arg))key='';
  let base=F.tubo?F.est:null;if(!base){const a=F.args.find(z=>!z.n);base=a&&valor(a.v,C.objs)}if(!base&&F!==f)base=null;
  const fin=f.fn==='c'?'':')',val=F.a.v.trim(),resto=val.slice(0,val.length-(enTxt?par.length+1:par.length)).trim();
  // un valor ya completo: sigue la coma o el cierre
  if(val&&!par&&!enTxt&&arg!=='filtro'&&f.fn!=='c'&&/["'\w)]$/.test(val)&&f===F&&fd){const sg=fd.a.find(z=>z[0]===orden[pos0+1]),pideMas=/^leer_/.test(F.fn)&&sg&&['edicion','tabla','anio'].includes(sg[0]);pon(')',')','cerrar '+F.fn+'()',pideMas?1:5);if(sg)pon(',',', ','otro argumento: '+orden.slice(pos0+1).filter(n=>n!=='mensajes').slice(0,4).join(', '),3);return fina()}
  if(F.fn==='library'){[['encuestasMX','encuestas del INEGI'],['ensanutMX','ENSANUT del INSP'],['hwiseMX','agua'],['territorioMX','claves y mapas'],['contextoMX','contexto municipal'],['graficasMX','editor de gráficas'],['dplyr',''],['ggplot2','']].forEach(([a,b],i)=>{if(plano(a).startsWith(plano(par)))pon(a,a+fin,b,9-i)});return fina()}
  if((F.fn==='leer_encuesta'||F.fn==='marcar_encuesta')){const ae=F.args.find(a=>a.n==='encuesta')||F.args.filter(a=>!a.n)[F.fn==='marcar_encuesta'&&!F.tubo?1:0],e=ae&&suelta(ae.v.trim()).toLowerCase();
   if(arg==='encuesta'){D.enc.forEach((x,i)=>{let s=ws.length?punt(ENC[x[0]].q,ws,x[0]):5-i*.05;if(!s&&ws.length&&buscaEnc(x[0],ws))s=1.2;if(s)pon(`"${x[0]}"`,`"${x[0]}"`+(sig===','?'':', '),`${x[1]} · ${x[2]} · ${rango(TB[x[0]].map(t=>t.y))}`,s)});return fina()}
   if(arg==='edicion'&&TB[e]){[...new Set(TB[e].map(t=>t.y))].sort((a,b)=>b-a).forEach((y,i)=>{if((''+y).startsWith(par))pon(''+y,y+(sig===','?'':', '),i?'':'la más reciente',90-i)});return fina(12)}
   const ay=F.args.find(a=>a.n==='edicion')||F.args.filter(a=>!a.n)[F.fn==='marcar_encuesta'&&!F.tubo?2:1],y=ay&&+ay.v;
   if(arg==='tabla'&&TB[e]){const vis=new Set();TB[e].filter(t=>t.y===y&&(e!=='ensanut'||/^(hogar|integrantes)$/.test(t.t))).forEach(t=>{if(vis.has(t.t))return;vis.add(t.t);let s=ws.length?punt(plano(t.t+' '+t.u),ws,t.t):2,nota='';if(ws.length&&!s){const v=mejorVar(t.l,ws);if(v){s=v.s/3;nota=`${v.v.n}: ${v.v.d}`}}
      if(!s)return;if(!ws.length)s+=t.d?1:0,s+=/usuarios$|^cb$|concentrado|principal|tmodulo$|tper_vic1|^sdem|tcoe|personas|tenbiare/.test(t.t)?3:0;const q=t.q&&!dadas.includes('trimestre');
      pon(`"${t.t}"`,`"${t.t}"`+(q?', trimestre = ':fin),nota||t.u+(D.li[t.l].length?` · ${D.li[t.l].length} variables`:''),s)});return fina(14)}
   if(arg==='trimestre'&&TB[e]){const at=F.args.find(a=>a.n==='tabla')||F.args.filter(a=>!a.n)[2],t=at&&suelta(at.v.trim());TB[e].filter(x=>x.y===y&&(!t||x.t===t)).forEach(x=>{if(x.q&&(''+x.q).startsWith(par))pon(''+x.q,x.q+fin,['','enero a marzo','abril a junio','julio a septiembre','octubre a diciembre'][x.q],9-x.q*.1+(0))});L.sort((a,b)=>b.ver-a.ver).forEach((z,i)=>z.s=9-i);return fina()}}
  if(F.fn==='leer_ensanut'){if(arg==='anio'){[...new Set(TB.ensanut.map(t=>t.y))].sort((a,b)=>b-a).forEach((y,i)=>{if((''+y).startsWith(par))pon(''+y,y+', ','',90-i)});return fina(12)}
   const ay=F.args.find(a=>a.n==='anio')||F.args.filter(a=>!a.n)[0],y=ay&&+ay.v;if(arg==='tabla'){TB.ensanut.filter(t=>t.y===y).forEach((t,i)=>{let s=ws.length?punt(plano(t.t.replace(/_/g,' ')),ws,t.t):t.t==='hogar'?6:t.t==='integrantes'?5:3-i*.02,nota='';if(ws.length&&!s){const v=mejorVar(t.l,ws);if(v){s=v.s/3;nota=`${v.v.n}: ${v.v.d}`}}if(s)pon(`"${t.t}"`,`"${t.t}"`+fin,nota||`${D.li[t.l].length} preguntas`,s)});return fina(14)}}
  if(/^(calcular_indicador)$/.test(F.fn)&&arg==='indicador'){const e=base&&base.tb&&base.tb.e,t=base&&base.tb&&base.tb.t,fa=/^enigh/.test(e||'')?'enigh':e;D.ind.forEach(i=>{if(e&&i[0]!==fa)return;let s=ws.length?punt(plano(i[2].replace(/_/g,' ')+' '+i[3]),ws,i[2]):3;if(t&&i[1]!==t)s-=2;if(s>0){pon(`"${i[2]}"`,`"${i[2]}"`+fin,i[3]+(t&&i[1]!==t?` · se calcula con la tabla ${i[1]}`:''),s);if(!t||i[1]===t)pon(`"${i[2]}" por estado`,`"${i[2]}", por = "cve_ent"`+fin,i[3]+', cada entidad',s-.6)}});return fina()}
  if(F.fn==='indicadores_disponibles'||F.fn==='encuestas_disponibles'){D.enc.forEach((x,i)=>{const s=ws.length?punt(ENC[x[0]].q,ws,x[0]):5-i*.1;if(s)pon(`"${x[0]}"`,`"${x[0]}"`+fin,x[1]+' · '+x[2],s)});return fina()}
  // comparación con un código: sexo == "Mujer"
  const comp=resto.match(/([A-Za-z_][\w.]*)\s*\)?\s*(==|!=|%in%)\s*(c\(?[^)&|]*)?$/);
  if(comp&&base){const v=listaDe(base).find(z=>z.n===comp[1]);if(v){const geo=/^(cve_ent|ent|entidad)$/.test(v.n);(geo?EDOS:codigos(v)).forEach(([a,b],i)=>{if(!b)return;const t=base.cod&&!geo?b:a;if(!ws.length||punt(plano(a+' '+b),ws,a))pon(`"${t}"`,`"${t}"`,base.cod&&!geo?`código ${a}`:b,8-i*.1)});if(L.length)return fina(32)}}
  const texto=/^(variable|variables|por|denominador|columnas|x|y)$/.test(arg)&&F.fn!=='unir_tablas'&&F.fn!=='apilar_ediciones'||arg==='columnas';
  if(base&&base.tb&&(texto||arg==='filtro'||arg==='buscar'||!fd)){const yaOp=resto&&!/(&|\||\(|,|!)$/.test(resto);
   if(!yaOp){const l=listaDe(base),vis=new Set();l.forEach((v,i)=>{if(vis.has(v.n))return;let s=ws.length?punt(v.q,ws,v.n):0;if(!ws.length){const h=CASA.indexOf(v.n);s=arg==='por'||arg==='filtro'?(h>=0?6-h*.2:claves.test(v.n)||!codigos(v).length?0:1-i/2000):claves.test(v.n)?0:2-i/2000}else if(claves.test(v.n)&&arg!=='por')s*=.4;
      if(s<=0)return;vis.add(v.n);const c=codigos(v),des_=v.d+(c.length?' · '+c.slice(0,3).map(z=>z[1]).join(', ')+(c.length>3?'…':''):'');
      if(arg==='buscar')return;
      if(texto){const f2=f.fn==='c'?'':fin;pon(`"${v.n}"`,`"${v.n}"`+f2,des_,s);if(arg==='variable'&&F.fn==='estimar'&&s>5)pon(`"${v.n}" por estado`,`"${v.n}", por = "cve_ent"`+f2,v.d,s-3)}
      else{const g=/^(cve_ent|ent|entidad)$/.test(v.n);if(!base.cod&&!c.length&&!g)pon(v.n,`as.numeric(${v.n}) >= `,des_,s);else pon(v.n,v.n+(c.length||g?' == ':' >= '),des_,s)}})}
   else if(!par){[[' & ','y además'],[' | ','o bien']].forEach(([a,b],i)=>pon(a.trim(),a,b,3-i));if(fin)pon(')',')','cerrar',4)}
   if(arg==='buscar'){['ingreso','edad','agua','internet','violencia','escolaridad','trabajo','salud'].forEach((w,i)=>{if(w.startsWith(plano(par))&&listaDe(base).some(v=>v.q.includes(w)))pon(`"${w}"`,`"${w}"`+fin,`${listaDe(base).filter(v=>v.q.includes(w)).length} columnas`,5-i*.1)})}}
  // objetos y argumentos
  if(fd&&!enTxt&&!resto){const pide=fd.a.find(a=>a[0]===arg);if(!F.a.n&&/^(datos|diseno|x|y|\.\.\.)$/.test(arg)||arg==='')Object.keys(C.objs).forEach((o,i)=>{if(!par||o.startsWith(par))pon(o,o,describe(C.objs[o]),6-i*.1)});
   if(F.a.n||!par){const op=pide&&pide[2]||'';const m=op.match(/^c\((".*")\)$/);if(m)m[1].split(/,\s*/).forEach((z,i)=>pon(z,z+fin,i?'':'por omisión',4-i*.1));else if(/^(TRUE|FALSE)$/.test(op))['TRUE','FALSE'].forEach(z=>pon(z,z+fin,z===op?'por omisión':'',z===op?2:3))}
   if(!F.a.n)orden.slice(F.args.length||F.tubo?0:1).filter(n=>!fd.a.slice(0,F.tubo?F.args.length+1:F.args.length).some(z=>z[0]===n&&!F.args.some(q=>q.n))).forEach((n,i)=>{const a=fd.a.find(z=>z[0]===n);if(n!=='mensajes'&&n!=='...'&&n!==arg&&(!ws.length||n.startsWith(plano(par))))pon(n+' =',n+' = ',a[1],(ws.length?5:1.4)-i*.1)});
   const sg=fd.a.find(z=>z[0]===orden[pos0]);if(!par&&fin&&(!sg||sg[2]!==''||F.a.n))pon(')',')','cerrar '+F.fn+'()',base||pos0?(arg==='filtro'||arg==='variables'||arg==='buscar'?7:3):2)}
  if(!L.length&&!par&&fin)pon(')',')','cerrar',1);return fina()}
 // --- datos$variable
 const ant=P[P.length-(par?2:1)],ant2=P[P.length-(par?3:2)];
 if(ant&&ant.x==='$'&&ant2&&C.objs[ant2.x]){key='$';const l=listaDe(C.objs[ant2.x]);l.forEach((v,i)=>{const s=ws.length?punt(v.q,ws,v.n):claves.test(v.n)?0:1-i/3000;if(s>0)pon(v.n,v.n,v.d,s)});return fina()}
 // --- después de |>
 const prev=par?C.P.slice(0,-1).filter(p=>p.t!=='esp'&&p.t!=='nl'&&p.t!=='com').pop():C.ult;
 if(prev&&(prev.x==='|>'||prev.x==='%>%')){key='tubo:'+(C.est?C.est.k:'');pasos(C.est).forEach(([ins,d],i)=>{const n=ins.match(/([\w.]+)\(/)[1];const s=ws.length?punt(FN[n]?FN[n].q:plano(d),ws,n):9-i*.5;if(s)pon(ins,ins,d,s)});
  if(ws.length)D.fn.forEach(g=>{if(!L.some(z=>z.ver.startsWith(g.n+'('))){const s=punt(g.q,ws,g.n);if(s)pon(g.n+'(',cual(g,txt)+'(',g.t+(g.p!=='encuestasMX'?' · '+g.p:''),s-1)}});return fina()}
 // --- una línea terminada
 const lin=antes.slice(antes.lastIndexOf('\n')+1);
 if(!par&&prev&&/[)\w"'\]]$/.test(prev.x)&&lin.trim()){key='sigue:'+(C.est?C.est.k+(C.est.de||''):'');const s=lin.endsWith(' ')?'':' ';if(C.est)pasos(C.est).forEach(([ins,d],i)=>pon('|> '+ins,`${s}|>\n  ${ins}`,d,8-i*.5));pon('otra línea ↵','\n','terminar aquí',C.est&&C.est.k==='res'?9:4.2);return fina()}
 // --- línea nueva: funciones, tablas que ya tienes y búsqueda por tema
 const as=lin.match(/^\s*[\w.]+\s*<-\s*/),lib=/library\((encuestasMX)\)/.test(txt);const frase=as?lin.slice(as[0].length):lin.trimStart();const libre=/^[\wÀ-ɏ ,.¿?]*$/.test(frase);const wf=libre?palabras(frase):ws;const r2=libre?frase.length:rep;
 key='inicio';const nue=(ver,ins,d,s)=>L.push({ver,ins,d,s:s+veces(key,ver)*1.5,rep:r2});
 const nom=as?'':nuevoNombre(C.objs);
 if(!wf.length){if(!lib&&!as)nue('library(encuestasMX)','library(encuestasMX)\n','para empezar',12);
  nue(as?'leer_encuesta(':`${nom} <- leer_encuesta(`,as?'leer_encuesta(':`${nom} <- leer_encuesta(`,'leer una encuesta del INEGI',10);if(!as)nue(nom+' <- leer_ensanut(',nom+' <- ensanutMX::leer_ensanut(','leer la ENSANUT del INSP',6.5);
  if(!as||1)Object.keys(C.objs).reverse().slice(0,4).forEach((o,i)=>nue(o+' |>',o+' |>\n  ',describe(C.objs[o]),10.6-i*.3));
  if(!as){nue('resumen_encuestas()','resumen_encuestas()','qué encuestas hay y de qué años',7);nue('indicadores_disponibles()','indicadores_disponibles()','cifras oficiales que se reproducen',5)}
  const o=Object.keys(C.objs).filter(z=>C.objs[z].k==='tabla');if(o.length>1){nue(`unir_tablas(${o[0]}, ${o[1]})`,`${as?'':'juntas <- '}unir_tablas(${o[0]}, ${o[1]})`,'pegar dos tablas de la misma encuesta',6)}return fina()}
 D.fn.forEach(g=>{const s=punt(g.q,wf,g.n);if(s)nue(g.n+'(',cual(g,txt)+'('+(g.a.length?'':')'),g.t+(g.p!=='encuestasMX'?' · '+g.p:''),s-(g.p==='encuestasMX'?0:1))});
 Object.keys(C.objs).forEach(o=>{if(plano(o).startsWith(wf[0])&&wf.length===1)nue(o,o,describe(C.objs[o]),11)});
 D.enc.forEach(x=>{const s=punt(ENC[x[0]].q+' '+plano(x[1]),wf,x[0]);if(s)nue(x[1],(as?'':nom+' <- ')+(x[0]==='ensanut'?'ensanutMX::leer_ensanut(':`leer_encuesta("${x[0]}", `),x[2]+' · '+rango(TB[x[0]].map(t=>t.y)),s+4)});
 if(wf.join('').length>2){buscaTodo(wf).forEach(z=>nue(z.ver,(as?'':nom+' <- ')+z.ins,z.d,z.s))}
 return fina();
 function fina(n=12){const vis=new Set();L.forEach(z=>{if(sig===')'&&/\)$/.test(z.ins)&&f&&!/\(\)$|\(.*\)$/s.test(z.ins)){z.ins=z.ins.slice(0,-1);z.salta=1}});L=L.filter(z=>z.s>0&&!vis.has(z.ver+z.d)&&vis.add(z.ver+z.d)).sort((a,b)=>b.s-a.s).slice(0,n);return{l:L,m:C.males,k:key}}}
function mejorVar(l,ws){let b=null;for(const v of vars(l)){if(claves.test(v.n))continue;const s=punt(v.q,ws,v.n);if(s&&(!b||s>b.s))b={v,s}}return b}
const buscaEnc=(e,ws)=>{const l=TB[e],y=Math.max(...l.map(t=>t.y));return l.some(t=>t.y===y&&mejorVar(t.l,ws))};
function buscaTodo(ws){const an=ws.filter(w=>/^(19|20)\d\d$/.test(w)).map(Number),q=ws.filter(w=>!/^(19|20)\d\d$/.test(w)),o=[];if(!q.length)return o;
 D.ind.forEach(i=>{const s=punt(plano(i[2].replace(/_/g,' ')+' '+i[3]),q,i[2]);if(!s)return;const l=(TB[i[0]]||[]).filter(t=>t.t===i[1]&&(!an.length||an.includes(t.y))&&!(i[2]==='activa_fisicamente'&&t.y>2024)).sort((a,b)=>b.y-a.y||b.q-a.q)[0];if(l)o.push({ver:i[3],ins:lectura(l)+` |>\n  calcular_indicador("${i[2]}")`,d:`cifra oficial · ${ENC[i[0]].n} ${l.y}${l.q?' trimestre '+l.q:''}`,s:s+7})});
 for(const e in TB){const l=TB[e];let ys=[...new Set(l.map(t=>t.y))].sort((a,b)=>b-a);if(an.length)ys=ys.filter(y=>an.includes(y));const y=ys[0];if(!y)continue;const qm=Math.max(...l.filter(t=>t.y===y).map(t=>t.q));const B=[];l.forEach(t=>{if(t.y!==y||t.q!==qm)return;let n=0;for(const v of vars(t.l)){if(claves.test(v.n))continue;const s=punt(v.q,q,v.n);if(s)B.push({v,s:s-(++n)*.001,t})}});B.sort((x,z)=>z.s-x.s);const vis=new Set();let k=0;
  for(const b of B){if(k>4)break;if(vis.has(b.v.q)||vis.has(b.v.n))continue;vis.add(b.v.q);vis.add(b.v.n);
   o.push({ver:`${ENC[e].n} ${y} ${b.v.n}`,ins:lectura(b.t)+(e==='ensanut'?'':' |>\n  codificar()')+(b.t.d?` |>\n  disenar() |>\n  estimar("${b.v.n}")`:''),d:b.v.d+` · tabla ${b.t.t}`,s:b.s+3-(k?1.5+k*.3:0)});k++}}
 return o}
const lectura=t=>t.e==='ensanut'?`ensanutMX::leer_ensanut(${t.y}, "${t.t}")`:`leer_encuesta("${t.e}", ${t.y}, "${t.t}"${t.q?`, trimestre = ${t.q}`:''})`;
const cual=(g,txt)=>g.p==='encuestasMX'||new RegExp('library\\('+g.p+'\\)').test(txt)?g.n:g.p+'::'+g.n;
const describe=o=>!o?'':o.tb?`${ENC[o.tb.e].n} ${o.tb.y}${o.tb.q?' T'+o.tb.q:''}, ${o.tb.t}${o.k==='diseno'?' · diseño listo':o.cod?' · codificada':''}`:o.k==='res'?'resultado':'tabla';
function nuevoNombre(o){for(const n of['datos','datos2','datos3','datos4'])if(!o[n])return n;return'x'}
function pasos(e){if(!e)return[['codificar()','pone las respuestas en vez de los números'],['disenar()','arma el diseño muestral'],['calcular_indicador(','cifra oficial con su error']];
 const ind=e.tb&&D.ind.some(i=>i[1]===e.tb.t&&(i[0]===e.tb.e));
 if(e.k==='diseno')return[['estimar(','media, porcentaje o total con su error'],['tamano_efectivo()','cuánta información trae la muestra'],['correlacion_policorica(','para preguntas ordinales'],['ajustar_sem(','modelo de medición con diseño complejo']].filter(z=>FN[z[0].match(/\w+/)[0]]);
 if(e.k==='res')return[['graficasMX::graficar()','abrir en el editor de gráficas']];
 if(e.k==='rev')return[['print()','ver los problemas']];
 const p=[];if(!e.cod){if(ind)p.push(['calcular_indicador(','cifra oficial con su error']);p.push(['codificar()','pone las respuestas en vez de los números'],['revisar_datos()','busca errores y propone arreglos']);p.push(['consultar_diccionario(','qué significa cada columna'])}
 if(!e.tb||e.tb.d)p.push(['disenar()','arma el diseño muestral']);if(!e.cod)p.push(['armonizar()','estado, sexo y edad con el mismo nombre'],['corregir_datos()','aplica los arreglos']);else p.push(['consultar_diccionario(','qué significa cada columna'],['graficasMX::graficar()','abrir en el editor de gráficas']);if(e.cod&&p[0][0]!=='disenar()')p.sort((a,b)=>(b[0]==='disenar()')-(a[0]==='disenar()'));return p}
if(typeof module!=='undefined')module.exports={prepara,sugiere,lee};
