// node render.cjs  (katex and marked)
const fs = require('node:fs'), katex = require(process.env.KATEX || 'katex'), {marked} = require(process.env.MARKED || 'marked')
const math = []
const input=fs.readFileSync('证明稿.md','utf8').replace(/\\\[([\s\S]*?)\\\]|\\\(([\s\S]*?)\\\)/g,(_,d,i)=>{
 const displayMode = d!==undefined
 const item=katex.renderToString((d||i).trim(),{displayMode,output:'mathml',throwOnError:true,strict:'error'})
 math.push(displayMode?'<span class="equation">'+item+'</span>':item)
 return 'QFORMULA'+(math.length-1)+'END'
})
const links=[]
const doc=marked.parse(input).replace(/<h2>(.*?)<\/h2>/g,(_,title)=>{
 links.push('<a href="#sec'+links.length+'">'+title+'</a>')
 return '<h2 id="sec'+(links.length-1)+'">'+title+'</h2>'
}).replace(/QFORMULA(\d+)END/g,(_,i)=>math[Number(i)]).replaceAll('<table>', '<div class="wide"><table>').replaceAll('</table>','</table></div>')
if (doc.includes('QFORMULA') || (doc.match(/<math /g)||[]).length!==math.length) throw Error('incomplete math')
const page=`<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>秩三 Davenport 常数 · 计算机辅助证明稿</title>
<style>
* {box-sizing:border-box} body{color:#182933;background:#f8f7f3;font:17px/1.94 "Songti SC","Noto Serif SC",serif;margin:0}
article{max-width:910px;margin:auto;padding:5vh 5vw 10vh;background:white;border-top:5px solid #145a56}
h1,h2,h3,nav,th,.tag{font-family:system-ui,"PingFang SC",sans-serif;line-height:1.5;font-weight:600}
h1{font-size:1.78em;letter-spacing:.02em} h2{font-size:1.36em;color:#144f4b;border-top:1px solid #b8cdca;padding-top:1.2em;margin-top:2em} h3{font-size:1.1em;margin-top:1.7em}
a{color:#056b67;text-decoration-thickness:1px;text-underline-offset:.23em}
nav{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:.58em;background:#f2f7f5;padding:1.2em;font-size:.84em}
.tag{letter-spacing:.16em;color:#356c66;font-size:.76em} strong{color:#103d49}
p,li{overflow-wrap:break-word}math{font-size:1.05em}.equation,.wide{display:block;overflow:auto;padding:.6em .2em;margin:.5em 0}
table{width:100%;border-collapse:collapse;font:14px/1.6 system-ui;font-variant-numeric:tabular-nums}th,td{padding:.6em;border-bottom:1px solid #cbdad8}th{background:#eff5f4}
code{font:.95em/1.7 ui-monospace,monospace}hr{border:0;border-top:1px solid #b8cdca;margin:2em 0}
@media print{body{background:white;font-size:11pt} article{padding:0;max-width:none}nav{display:none}h2,h3{break-after:avoid}table{font-size:8pt;break-inside:avoid}.wide,.equation{overflow:visible}math{font-size:.97em}}
</style></head><body><article><div class="tag">加法数论　 /　 零和序列</div>`+
doc.replace('</h1>', '</h1><nav>'+links.join('')+'</nav>')+
'</article></body></html>'
fs.writeFileSync('证明稿.html',page)
console.log(math.length,'math expressions,', links.length,'sections,', Buffer.byteLength(page),'bytes')

