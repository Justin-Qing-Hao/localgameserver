const fs=require('node:fs'), path=require('node:path'), http=require('node:http')
const {execFileSync}=require('node:child_process')
const root=path.resolve(__dirname,'../..')
const release=path.join(root,'bin/x64/Release')
const client='air_app/', script='modules/mall/model/MallProxy.as'
const tables=['config/cg1_20261214_1_newConfig/Mall.json','config/game-config/Mall.json','config/game-config/MallClientContract.json']
const files=[...tables,client+'out/scripts/'+script,client+'game.swf',client+'index.html']
const ff=path.join(process.env['ProgramFiles(x86)'],'FFDec/ffdec-cli.exe')
const get=f=>fs.readFileSync(path.join(release,f),'utf8').replace(/^\uFEFF/,'')
const read=f=>JSON.parse(get(f))
const check=(ok,message)=>{if(!ok)throw Error(message)}
function catalog(){
 const props=read('config/game-config/Prop.json'), other=read('config/cg1_20261214_1_newConfig/Prop.json')
 const mall=read(tables[0]), listed=new Map()
 for(const r of Object.values(mall))if(r.sell_type==='item'){
   let key=String(r.sell_subType)
   if(!listed.has(key)||r.underTime=='-1')listed.set(key,r)
 }
 return Object.values(props).map(p=>{
   let id=String(p.id), r=listed.get(id)
   return {id,name:p.name,kind:p.nameType||String(p.propType),quality:p.quality,desc:p.describe||'',valid:!!other[id]&&other[id].name===p.name,listed:r?r.id:null,price:r?.consume_count,currency:r?.consume_subType,limited:r&&r.underTime!='-1'}
 })
}
function publish(items,test=false){
 check(Array.isArray(items)&&items.length,'请先选择物品')
 const props=new Map(catalog().map(p=>[p.id,p]))
 const docs=tables.map(read), mall=docs[0], ids=new Set(), additions=[]
 let next=91019
 for(const {id,price} of items){
   const p=props.get(id)
   check(p?.valid&&!ids.has(id),'物品重复或两端物品不一致 '+id)
   check(Number.isSafeInteger(price)&&price>=1&&price<=1000000,'请输入 1 至 1000000 的整数单价')
   ids.add(id)
 }
 for(const d of docs){
   check(JSON.stringify(d[3])===JSON.stringify(mall[3])&&mall[3].sell_subType==='101001001','基础商品配置异常')
   for(const r of Object.values(d))check(r.sell_type!=='item'||!ids.has(String(r.sell_subType)),'已有商城配置 '+r.name)
 }
 const src=get(files[3]), pattern=/var supplies:Array = (\[[^\r\n]+\]);/
 const supplies=JSON.parse(src.match(pattern)?.[1]||'null')
 check(supplies?.length>=18,'客户端商城脚本版本不匹配')
 for(const {id,price} of items){
   while(docs.some(d=>d[next]))next++
   const r={...mall[3],id:String(next++),sell_subType:id,name:props.get(id).name,consume_count:String(price),order:501+supplies.length,recommend:0,recommendOrder:9999,label:0}
   additions.push(r)
   supplies.push([r.id,id,r.consume_count,r.order])
 }
 const work=fs.mkdtempSync(path.join(ensure(path.join(root,'_analysis','mall-editor')),'run-'))
 function ensure(dir){fs.mkdirSync(dir,{recursive:true});return dir}
 function stage(f,data){const dest=path.join(work,f);ensure(path.dirname(dest));fs.writeFileSync(dest,data)}
 const lines=additions.map(r=>',\n"'+r.id+'": '+JSON.stringify(r)).join('')
 for(const f of tables){
   const data=get(f).trimEnd().slice(0,-1)+lines+'\n}\n'
   check(JSON.parse(data)[additions.at(-1).id].name===additions.at(-1).name,'配置校验失败')
   stage(f,data)
 }
 const updated=src.replace(pattern,'var supplies:Array = '+JSON.stringify(supplies)+';')
 stage(files[3],updated)
 stage('import/scripts/'+script,updated)
 const html=get(files[5]), version=Number(html.match(/game\.swf\?v=(\d+)/)?.[1])+1
 check(Number.isSafeInteger(version),'未找到客户端版本')
 stage(files[5],html.replace(/game\.swf\?v=\d+/g,'game.swf?v='+version))
 const run=args=>execFileSync(ff,args,{cwd:work,windowsHide:true,timeout:180000})
 const live=files.map(f=>fs.readFileSync(path.join(release,f)))
 files.forEach((f,i)=>stage('backup/'+f,live[i]))
 run(['-importScript','backup/'+files[4],files[4],'import'])
 run(['-selectclass','modules.mall.model.MallProxy','-export','script','verify',files[4]])
 const output=fs.readFileSync(path.join(work,'verify/scripts',script),'utf8')
 check(additions.every(r=>output.includes('"'+r.id+'"')&&output.includes('"'+r.sell_subType+'"')),'客户端回读未找到新商品')
 if(test)return work
 check(files.every((f,i)=>live[i].equals(fs.readFileSync(path.join(release,f)))),'打包期间配置发生变化，请刷新重试')
 let written=[]
 try{
   for(const f of files){
     const dest=path.join(release,f)
     fs.copyFileSync(path.join(work,f),dest+'.malltmp',fs.constants.COPYFILE_EXCL)
     fs.renameSync(dest+'.malltmp',dest)
     written.push(f)
   }
 }catch(e){
   for(const f of written.reverse())fs.copyFileSync(path.join(work,'backup',f),path.join(release,f))
   throw e
 }
 return '已上架 '+items.length+' 种商品。请重启服务端并按 Ctrl+F5 刷新游戏。备份位于 '+path.join(work,'backup')
}
if(process.argv.includes('--check')){
 const all=catalog(), p=all.filter(x=>x.valid&&!x.listed).slice(0,2)
 console.log('Prop',all.length,'available',all.filter(x=>x.valid&&!x.listed).length)
 for(const bad of [[{id:p[0].id,price:0}],[{id:'101002001',price:5}]]){
   let rejected=false
   try{publish(bad,true)}catch{rejected=true}
   check(rejected,'校验失效')
 }
 const result=publish(p.map((x,i)=>({id:x.id,price:i+12})),true)
 console.log('verified',result)
}else{
 const host='127.0.0.1:17865'
 http.createServer(async(req,res)=>{
  res.setHeader('Cache-Control','no-store')
  res.setHeader('X-Frame-Options','DENY')
  try{
   check(req.headers.host===host,'仅允许本机访问')
   if(req.method==='GET'&&req.url==='/'){
     res.setHeader('Content-Type','text/html; charset=utf-8')
     return res.end(fs.readFileSync(path.join(__dirname,'index.html')))
   }
   if(req.method==='GET'&&req.url==='/items'){
     res.setHeader('Content-Type','application/json')
     return res.end(JSON.stringify(catalog()))
   }
   if(req.method==='POST'&&req.url==='/publish'&&req.headers.origin==='http://'+host&&req.headers['content-type']==='application/json'){
     let body=''
     for await(const chunk of req){body+=chunk;check(body.length<1000000,'数据过大')}
     return res.end(publish(JSON.parse(body)))
   }
   res.writeHead(404).end()
  }catch(e){res.writeHead(400,{'Content-Type':'text/plain;charset=utf-8'});res.end(e.message.slice(0,600))}
 }).listen(17865,'127.0.0.1',()=>console.log('http://'+host))
}

