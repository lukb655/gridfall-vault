import io,sys
out,items=sys.argv[1],sys.argv[2:]
S=[]
for f in items:
    R={};J=[];M=None
    for l in io.open(f,encoding='utf-8'):
        if l[:2]=='M ': M=l.split()[1:]
        elif l[:2]=='R ': _,j,d=l.split(); R[int(j)]=d
        elif l[:2]=='J ': J.append(l[2:].strip())
    S.append('(()=>{const D={blocks:[],decks:[],trees:[],gar:[],pads:[],marks:[],caves:[],camps:[],roads:[]};%s D.W=%s;D.H=%s;D.HX=%s;D.HZ=%s;D.src="%s";return D})()'%(''.join(J),*M,''.join(R[j] for j in range(int(M[1])))))
JS=r'''
const COL=[[116,142,66],[62,88,46],[196,154,80],[150,162,82],[206,184,92],[134,128,118],[212,196,146],[196,164,118],[238,236,230],[70,64,58],[158,154,146],[236,224,190]];
function land(D){const{W,H,HX,src}=D,n=W*H,h=new Float32Array(n),m=new Uint8Array(n);for(let i=0;i<n;i++){h[i]=parseInt(src.substr(i*5,4),16)/10-100;m[i]=parseInt(src[i*5+4],16)}
const c=document.createElement('canvas');c.width=W;c.height=H;const g=c.getContext('2d'),im=g.createImageData(W,H),cell=2*HX/W;
for(let y=0;y<H;y++)for(let x=0;x<W;x++){const i=y*W+x,e=h[i],o=i*4;let r;if(e<-24){const d=Math.min(1,(-24-e)/34);r=[78-30*d,132-36*d,166-26*d]}else{r=COL[m[i]];const L=x?h[i-1]:e,R=x<W-1?h[i+1]:e,U=y?h[i-W]:e,B=y<H-1?h[i+W]:e,dx=(R-L)/(2*cell),dy=(B-U)/(2*cell),s=1/Math.hypot(1,dx*1.5,dy*1.5);let l=Math.max(.42,Math.min(1.3,.5+.55*((dx+dy)*.82+.9)*s));if(m[i]==8||m[i]==11||m[i]==7)l=1;r=r.map(v=>v*l)}
im.data[o]=r[0];im.data[o+1]=r[1];im.data[o+2]=r[2];im.data[o+3]=255}g.putImageData(im,0,0);return c}
function draw(D,q,ox,oy,K,o){const X=x=>ox+(x+D.HX)*K,Y=z=>oy+(z+D.HZ)*K;q.imageSmoothingQuality='high';q.drawImage(land(D),ox,oy,2*D.HX*K,2*D.HZ*K);
for(const[ax,az,bx,bz,w]of D.decks){q.strokeStyle='#eeece6';q.lineWidth=Math.max(w*K,2);q.beginPath();q.moveTo(X(ax),Y(az));q.lineTo(X(bx),Y(bz));q.stroke()}
for(const[x,z,s]of D.trees){q.fillStyle='rgba(44,72,34,.8)';q.beginPath();q.arc(X(x),Y(z),s/2*K,0,7);q.fill()}
for(const[x,z,w,d,t,r,c]of D.blocks){q.save();q.translate(X(x),Y(z));q.rotate(-t*Math.PI/180);q.fillStyle=`rgb(${c})`;q.strokeStyle='rgba(0,0,0,.5)';q.lineWidth=.8;const ww=Math.max(w*K,2),dd=Math.max(d*K,2);q.beginPath();r?q.ellipse(0,0,ww/2,dd/2,0,0,7):q.rect(-ww/2,-dd/2,ww,dd);q.fill();q.stroke();q.restore()}
const F=o.font||15,txt=(t,x,y,c)=>{q.font=`700 ${F}px Segoe UI`;q.textAlign='center';q.lineWidth=4;q.strokeStyle='#111';q.lineJoin='round';q.strokeText(t,x,y);q.fillStyle=c;q.fillText(t,x,y)};
if(o.loop){const link=D.roads.find(r=>r[0]=='River road');if(link){q.strokeStyle='#ff7a1a';q.lineWidth=5;q.setLineDash([12,8]);q.beginPath();link[2].forEach((p,i)=>i?q.lineTo(X(p[0]),Y(p[1])):q.moveTo(X(p[0]),Y(p[1])));q.stroke();q.setLineDash([]);const p=link[2][Math.floor(link[2].length*.62)];txt('NEW: River road',X(p[0]),Y(p[1])+30,'#ffb27a')}}
for(const[x,z]of D.camps){q.fillStyle='#e02c22';q.strokeStyle='#fff';q.lineWidth=1.5;q.beginPath();q.moveTo(X(x),Y(z)-8);q.lineTo(X(x)+8,Y(z)+6);q.lineTo(X(x)-8,Y(z)+6);q.closePath();q.fill();q.stroke()}
for(const[x,z]of D.caves){q.fillStyle='#111';q.strokeStyle='#fff';q.beginPath();q.arc(X(x),Y(z),6,Math.PI,0);q.lineTo(X(x)+6,Y(z)+6);q.lineTo(X(x)-6,Y(z)+6);q.closePath();q.fill();q.stroke()}
for(const[x,z,i]of D.gar){q.fillStyle='#ff7a1a';q.strokeStyle='#111';q.lineWidth=2;q.beginPath();q.arc(X(x),Y(z),o.dot||11,0,7);q.fill();q.stroke();q.fillStyle='#fff';q.font=`800 ${(o.dot||11)*1.2}px Segoe UI`;q.textAlign='center';q.fillText(i,X(x),Y(z)+(o.dot||11)*.42)}
if(o.labels){for(const[x,z,hz,n]of D.pads){if(/Town (north|south-east)|Test range/.test(n))continue;txt(n=='Town south-west'?'Town':n,X(x),Y(z-hz)-6,/Datac|Nuclear/.test(n)?'#ff9a8f':'#fff')}
for(const[x,z,n]of D.marks){q.fillStyle='#ff8af0';q.beginPath();q.arc(X(x),Y(z),6,0,7);q.fill();txt(n,X(x),Y(z)+22,'#ffc4f7')}txt('Quarry',X((901-600)*13.5*D.HX*2/16200),Y(((339-(D.HZ>5000?700:640))*13.5*D.HX*2/16200))-34,'#fff');txt('Big beach',X((900-600)*13.5*D.HX*2/16200),Y((872-640)*13.5*D.HX*2/16200)+6,'#fff');txt('The Summit',X(D.summit[0]),Y(D.summit[1])-10,'#ff9a8f')}}
'''
page=r'''
const c=document.createElement('canvas');document.body.append(c);const M=location.hash.slice(1),q=c.getContext('2d');document.body.style.cssText='margin:0;background:#1d1f22';c.style.display='block';
const cap=(t,x,y,s,col)=>{q.font=`${s} Segoe UI`;q.textAlign='left';q.fillStyle=col;q.fillText(t,x,y)};
if(M=='one'){const D=A[A.length-1],w=1600,K=w/(2*D.HX),h=2*D.HZ*K;c.width=w;c.height=h+120;q.fillStyle='#1d1f22';q.fillRect(0,0,w,h+120);draw(D,q,0,0,K,{labels:1,loop:1,font:19,dot:15});q.strokeStyle='rgba(0,0,0,.18)';q.lineWidth=1;for(let g=1000;g<2*D.HX;g+=1000){q.beginPath();q.moveTo(g*K,0);q.lineTo(g*K,h);q.stroke()}for(let g=1000;g<2*D.HZ;g+=1000){q.beginPath();q.moveTo(0,g*K);q.lineTo(w,g*K);q.stroke()}
cap('Kessler Valley, map draft 13: smaller, flatter, wider roads',20,h+42,'700 30px','#ff7a1a');cap(`${2*D.HX} x ${2*D.HZ} studs. Squares are 1,000 studs = 25 s in the starter truck. Made from the game's own ground code.`,20,h+74,'20px','#ddd');cap('Orange = garage   Pink = landmark   Red triangle = raider camp spot   Black arch = cave',20,h+102,'20px','#ddd')}
else{const K=780/(2*A[0].HX),h0=2*A[0].HZ*K;c.width=1600;c.height=h0+70;q.fillStyle='#1d1f22';q.fillRect(0,0,1600,h0+70);draw(A[0],q,0,0,K,{dot:7});const w1=2*A[1].HX*K,h1=2*A[1].HZ*K;draw(A[1],q,820+(780-w1)/2,(h0-h1)/2,K,{dot:7});cap('Now: 11,264 x 13,312',20,h0+44,'700 26px','#fff');cap(`Draft 13: ${2*A[1].HX} x ${2*A[1].HZ}, same scale`,840,h0+44,'700 26px','#ff7a1a')}
'''
io.open(out,'w',encoding='utf-8').write('<!doctype html><meta charset=utf-8><body><script>const A=['+','.join(S)+'];'+JS+page+'</script>')
