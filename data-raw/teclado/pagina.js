const $=s=>document.querySelector(s),t=$('#t'),EJ=[
['Internet por estado, ENDUTIH','library(encuestasMX)\n\nleer_encuesta("endutih", 2025, "usuarios") |>\n  calcular_indicador("usuarios_internet", por = "cve_ent")\n'],
['Inseguridad en las ciudades, ENSU','library(encuestasMX)\n\nensu <- leer_encuesta("ensu", 2026, "cb", trimestre = 3)\nensu |> calcular_indicador("percepcion_inseguridad_ciudad")\n'],
['Porcentaje de cada respuesta, ENCIG','library(encuestasMX)\n\nleer_encuesta("encig", 2025, "principal") |>\n  codificar() |>\n  disenar() |>\n  estimar("p4_1a")\n'],
['Unir dos tablas, ENADID','library(encuestasMX)\n\npersonas <- leer_encuesta("enadid", 2023, "tsdem")\nviviendas <- leer_encuesta("enadid", 2023, "tvivienda")\njuntas <- unir_tablas(personas, viviendas)\n']];
let S={l:[]},tm=0;const esc=s=>s.replace(/[&<>]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;'}[c]));
function pinta(){const P=piezas(t.value);let h='';P.forEach((p,i)=>{const c=p.t==='com'?'c':p.t==='txt'?'s':p.t==='num'?'n':p.t==='id'&&P[i+1]&&P[i+1].x==='('?'f':'';h+=c?`<span class="${c}">${esc(p.x)}</span>`:esc(p.x)});
 $('#ver').innerHTML=(t.value?h:'<span class="g">Escribe una función o un tema: internet, violencia, agua…</span>')+'\n';try{localStorage.setItem('teclado_codigo',t.value)}catch(e){}}
function mira(){if(!D||sigue)return;S=t.selectionStart===t.selectionEnd?sugiere(t.value,t.selectionStart):{l:[],m:[]};muestra(lee(t.value+'\n').males)}
function muestra(males){const m=males[males.length-1]||'';$('#mal').hidden=!m;$('#mal').textContent=m;
 const T=$('#teclas');T.innerHTML='';for(let i=0;i<3;i++){const z=S.l[i],b=document.createElement('button');b.textContent=z?z.ver:'';b.disabled=!z;b.tabIndex=-1;if(z){b.title=z.d+(i?` (Alt+${i+1})`:' (Tab)');b.onclick=()=>elige(z)}T.append(b)}
 const L=$('#lista');L.innerHTML='';S.l.forEach(z=>{const b=document.createElement('button'),x=document.createElement('b'),s=document.createElement('span');x.textContent=z.ver;s.textContent=z.d;b.append(x,s);b.onclick=()=>elige(z);L.append(b)});L.scrollTop=0}
function elige(z){if(sigue)return escribe(z);const p=t.selectionStart+(z.tras||0),a=t.selectionStart-z.rep;aprende(S.k,z.ver);t.focus();t.setSelectionRange(a,p);
 // execCommand conserva el deshacer del navegador
 if(!(z.ins?document.execCommand('insertText',false,z.ins):a===p||document.execCommand('delete'))){t.setRangeText(z.ins,a,p,'end')}if(z.salta){const n=t.value.indexOf(')',t.selectionStart)+1;t.setSelectionRange(n,n)}cambia()}
function cambia(){pinta();mira();const h=$('#hoja');requestAnimationFrame(()=>{const l=t.value.slice(0,t.selectionStart).split('\n').length*parseFloat(getComputedStyle(t).lineHeight);if(l+50>h.scrollTop+h.clientHeight)h.scrollTop=l+60-h.clientHeight;const c=t.selectionStart-t.value.lastIndexOf('\n',t.selectionStart-1)-1;if(c*9.5+30<h.clientWidth)h.scrollLeft=0})}
function di(x){const m=$('#msg');m.textContent=x;m.hidden=false;clearTimeout(tm);tm=setTimeout(()=>m.hidden=true,2600)}
t.addEventListener('input',cambia);document.addEventListener('selectionchange',()=>{if(document.activeElement===t)mira()});
t.addEventListener('keydown',e=>{if(e.key==='Tab'&&!e.shiftKey&&!e.ctrlKey&&S.l[0]){e.preventDefault();elige(S.l[0])}
 else if(e.altKey&&/^Digit[1-3]$/.test(e.code)){const z=S.l[+e.code[5]-1];if(z){e.preventDefault();elige(z)}}
 else if(e.key==='ArrowDown'&&!t.value.slice(t.selectionStart).includes('\n')&&S.l[0]){e.preventDefault();$('#lista button').focus()}
 else if(e.key==='Escape')t.blur();
 else if((e.metaKey||e.ctrlKey)&&e.key==='Enter'&&!$('#r').hidden){e.preventDefault();manda()}});
$('#lista').addEventListener('keydown',e=>{const b=document.activeElement;if(e.key==='ArrowDown'&&b.nextSibling){e.preventDefault();b.nextSibling.focus()}else if(e.key==='ArrowUp'){e.preventDefault();b.previousSibling?b.previousSibling.focus():t.focus()}else if(e.key==='Escape'||e.key==='Tab'){e.preventDefault();t.focus()}});
$('#teclas').addEventListener('pointerdown',e=>e.preventDefault());
EJ.forEach(([n],i)=>$('#ej').add(new Option(n,i)));
const pon=x=>{t.focus();t.select();if(!(x?document.execCommand('insertText',false,x):document.execCommand('delete')))t.value=x;t.setSelectionRange(x.length,x.length);cambia()};
$('#ej').onchange=e=>{if(e.target.value!=='')pon(EJ[e.target.value][1]);e.target.value=''};$('#nuevo').onclick=()=>pon('');
$('#copia').onclick=async()=>{try{await navigator.clipboard.writeText(t.value)}catch(e){t.focus();t.select();document.execCommand('copy')}di('Copiado')};
$('#baja').onclick=()=>{const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([t.value],{type:'text/plain;charset=utf-8'}));a.download='encuestas.R';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),4000)};
async function manda(){if(!t.value.trim())return;try{const r=await fetch('codigo',{method:'POST',body:t.value});if(!r.ok)throw 0;di('Listo: está en tu consola de R')}catch(e){di('R ya no contesta. Vuelve a abrir teclado().')}}
if(location.protocol==='http:'&&new URLSearchParams(location.search).has('r')){$('#r').hidden=false;$('#r').onclick=manda}
// En RStudio: sigue el script abierto y escribe ahí
const EN=location.protocol==='http:'&&new URLSearchParams(location.search).has('s');let sigue=EN,gx={t:'',p:0},pide='?nuevo',ocup=false;
async function escucha(){if(sigue&&!document.hidden&&!ocup){try{const r=await fetch('script'+pide);if(r.status===200){pide='';const x=await r.text();if(x!=='='){const i=x.indexOf('\n'),[f,c]=(i<0?x:x.slice(0,i)).split(' ').map(Number),l=(i<0?'':x.slice(i+1)).split('\n');let p=c-1;for(let k=0;k<f-1;k++)p+=l[k].length+1;gx={t:l.join('\n'),p,l:l[f-1]||'',f};sigueScript()}if(r.headers.get('X-Acepta')==='si'&&S.l[0])await escribe(S.l[0])}
  else if(r.status===204)sinScript();$('#mal').dataset.r=''}catch(e){$('#mal').hidden=false;$('#mal').textContent='R está ocupado o se cerró el teclado.';pide='?nuevo'}}
 setTimeout(escucha,sigue?350:1500)}
function sigueScript(){S=sugiere(gx.t,gx.p);muestra(lee(gx.t+'\n').males);$('#sc').hidden=false;$('#nada').hidden=true;$('#sl').textContent=gx.l.trim()||'renglón '+gx.f;}
function sinScript(){S={l:[]};muestra([]);$('#sc').hidden=true;$('#nada').hidden=false}
async function escribe(z){ocup=true;aprende(S.k,z.ver);try{const r=await fetch('escribe',{method:'POST',body:[z.rep,z.tras||0,z.salta||0].join(' ')+'\n'+z.ins});if(r.status===409)di('El script cambió; intenta otra vez')}catch(e){}ocup=false;pide='?nuevo'}
function modo(){document.body.classList.toggle('script',sigue);$('#modo').textContent=sigue?'Editor propio':'Seguir mi script';pide='?nuevo';if(!sigue){$('#nada').hidden=true;t.focus();cambia()}}
if(EN){$('#modo').hidden=false;$('#modo').onclick=()=>{sigue=!sigue;modo()};$('#abre').onclick=()=>fetch('nuevo',{method:'POST'})}
(async()=>{const b=Uint8Array.from(atob($('#datos').textContent),c=>c.charCodeAt(0));const s=new Blob([b]).stream().pipeThrough(new DecompressionStream('gzip'));prepara(JSON.parse(await new Response(s).text()));
 try{t.value=localStorage.getItem('teclado_codigo')||''}catch(e){}t.setSelectionRange(t.value.length,t.value.length);pinta();if(EN){modo();escucha()}else{mira();t.focus()}})().catch(()=>{$('#mal').hidden=false;$('#mal').textContent='Este navegador es muy viejo para abrir el teclado. Prueba con una versión reciente de Chrome, Firefox, Edge o Safari.'});
