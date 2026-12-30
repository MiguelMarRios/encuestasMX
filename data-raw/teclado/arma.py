import base64,re,gzip
r=lambda p:open(p,encoding='utf-8').read()
L=''.join('@font-face{font-family:"Libre Franklin";font-weight:%s;src:url(data:font/woff2;base64,%s) format("woff2")}\n'%(w,base64.b64encode(open(f'trabajo/graf/npm/node_modules/@fontsource/libre-franklin/files/libre-franklin-latin-{w}-normal.woff2','rb').read()).decode()) for w in('400','700'))
d=base64.b64encode(gzip.compress(open('datos.json','rb').read(),9,mtime=0)).decode()
h=f'<script type="application/octet-stream" id="datos">{d}</script>\n<script>{r("motor.js")}</script>\n<script>{r("pagina.js")}</script>\n'
a,b=r('plantilla.html').replace('/*LETRA*/',L).split('<!--GUIONES-->'); open('teclado.html','w',encoding='utf-8').write(a+h+b); print(len(a+h+b)//1024,'KB')
