const fs=require('node:fs'), path=require('node:path'), http=require('node:http')
const {execFileSync,execFile}=require('node:child_process')
const {randomUUID}=require('node:crypto')
const client='air_app/', script='modules/mall/model/MallProxy.as'
const tables=['config/cg1_20261214_1_newConfig/Mall.json','config/game-config/Mall.json','config/game-config/MallClientContract.json']
const files=[...tables,client+'out/scripts/'+script,client+'game.swf',client+'index.html']
const check=(ok,message)=>{if(!ok)throw Error(message)}
const propTables=['config/game-config/Prop.json','config/cg1_20261214_1_newConfig/Prop.json']
function locate(file,name){
 let dir=path.dirname(file)
 while(true){
   if(fs.existsSync(path.join(dir,name)))return dir
   const parent=path.dirname(dir)
   if(parent===dir)return null
   dir=parent
 }
}
function autoEditor(base=__dirname){
 const parent=path.dirname(base)
 const root=[base,parent,path.dirname(parent)].find(dir=>
   ['air_app','config'].every(name=>fs.existsSync(path.join(dir,name))))
 const release=root||path.resolve(base,'../../bin/x64/Release')
 check(root||fs.existsSync(path.join(release,files[3])),'请将编辑器放在含 air_app 和 config 的游戏目录下')
 return createEditor(path.join(release,files[3]),path.join(release,propTables[0]))
}
function createEditor(proxy,prop){
 function selected(file,name){
   check(typeof file==='string' && path.isAbsolute(file) && path.basename(file).toLowerCase()===name.toLowerCase(), '请选择 '+name)
   check(fs.statSync(file).isFile(),'找不到 '+name)
   return fs.realpathSync(file)
 }
 proxy=selected(proxy,'MallProxy.as')
 prop=selected(prop,'Prop.json')
 const app=locate(proxy,'game.swf')
 const config=locate(prop,'game-config/Mall.json')
 check(!app||!config||path.dirname(app)===path.dirname(config),'请选择同一套游戏的脚本和物品表')
 const configDir=config || (app && path.join(app,'../config'))
 const appDir=app || (config && path.join(config,'../air_app'))
 check(appDir && configDir,'请从游戏的 air_app 和 config 文件夹中选择对应文件')
 const candidates=fs.readdirSync(configDir,{withFileTypes:true}).filter(d=>d.isDirectory()&&/^cg1_.*_newConfig$/i.test(d.name)&&
   ['Mall.json','Prop.json'].every(f=>fs.existsSync(path.join(configDir,d.name,f)))).map(d=>d.name)
 const selectedDir=candidates.find(d=>path.dirname(prop)===path.join(configDir,d))
 check(selectedDir||candidates.length===1,candidates.length?'发现多套配置，请选择目标 cg1 目录中的 Prop.json':'没有找到 cg1 配置目录中的 Mall.json 和 Prop.json')
 const versionDir=selectedDir||candidates[0]
 function destFor(f){
   if(f===files[3])return proxy
   if(f.startsWith(client))return path.join(appDir,f.slice(client.length))
   return path.join(configDir,f.slice('config/'.length).replace(/^cg1_[^/]+/,versionDir))
 }
 for(const f of [...files,...propTables])check(fs.existsSync(destFor(f)),'缺少配套文件 '+destFor(f))
 const get=f=>fs.readFileSync(destFor(f),'utf8').replace(/^\uFEFF/,'')
 const read=f=>JSON.parse(get(f))
 const readProps=()=>JSON.parse(fs.readFileSync(prop,'utf8').replace(/^\uFEFF/,''))
 const ff=[process.env.FFDEC_CLI,...[process.env['ProgramFiles(x86)'],process.env.ProgramFiles].filter(Boolean).map(dir=>path.join(dir,'FFDec/ffdec-cli.exe'))].find(f=>f&&fs.existsSync(f))||'ffdec-cli.exe'
function catalog(){
 const props=readProps(), references=propTables.map(read)
 const mall=read(tables[0]), listed=new Map()
 for(const r of Object.values(mall))if(r.sell_type==='item'){
   let key=String(r.sell_subType)
   if(!listed.has(key)||r.underTime=='-1')listed.set(key,r)
 }
 return Object.values(props).map(p=>{
   let id=String(p.id), r=listed.get(id)
   return {id,name:p.name,kind:p.nameType||String(p.propType),quality:p.quality,desc:p.describe||'',valid:references.every(t=>t[id]?.name===p.name),listed:r?r.id:null,price:r?.consume_count,currency:r?.consume_subType,limited:r&&r.underTime!='-1'}
 })
}
function shelf(){
 const local=new Set(JSON.parse(get(files[3]).match(/var supplies:Array = (\[[^\r\n]+\]);/) [1]).map(x=>x[0]))
 return Object.values(read(tables[0])).map(r=>({...r,local:local.has(String(r.id)),off:Object.hasOwn(r,'localOriginalLevel')}))
}
function change(ids,off,test=false){
 check(Array.isArray(ids)&&ids.length&&new Set(ids).size===ids.length&&typeof off==='boolean','请选择商品')
 const docs=tables.map(read)
 for(const id of ids){
   check(typeof id==='string'&&/^\d+$/.test(id),'无效商品编号')
   for(const d of docs){
     const r=d[id]
     check(r&&String(r.id)===id&&Object.hasOwn(r,'localOriginalLevel')!==off,'商品状态已变化，请刷新 '+id)
     if(off){
       r.localOriginalLevel=r.showLevel
       r.showLevel=2147483647
     }else{
       r.showLevel=r.localOriginalLevel
       delete r.localOriginalLevel
     }
   }
 }
 const hidden=Object.values(docs[0]).filter(r=>Object.hasOwn(r,'localOriginalLevel')).map(r=>String(r.id))
 const mark='         // Local shelf filter'
 const loop='         for(var _loc11_:String in _loc4_)'
 let src=get(files[3])
 const start=src.indexOf(mark)
 if(start>=0){
   const end=src.indexOf(loop,start)
   check(end>start,'商城脚本不匹配')
   src=src.slice(0,start)+src.slice(end)
 }
 const anchor=/for\(var _loc11_:String in _loc4_\)\s*\{/
 check(src.includes(loop)&&anchor.test(src),'未找到商城商品循环')
 const guard=/\s*if\(LocalTopPolicy\.isLocal\(\) && hiddenGoods\[_loc11_\]\)\s*\{\s*continue;\s*\}/
 src=src.replace(guard,'')
 if(hidden.length){
   const map=Object.fromEntries(hidden.map(id=>[id,true]))
   src=src.replace(loop,mark+'\n         var hiddenGoods:Object = '+JSON.stringify(map)+';\n'+loop)
     .replace(anchor,'$&\n            if(LocalTopPolicy.isLocal() && hiddenGoods[_loc11_])\n            {\n               continue;\n            }')
 }
 const data=docs.map(d=>'{\n'+Object.entries(d).map(([k,v])=>JSON.stringify(k)+': '+JSON.stringify(v)).join(',\n')+'\n}\n')
 return build(src,data,(off?'已下架 ':'已恢复 ')+ids.length,output=>{
   check(hidden.every(id=>output.includes('"'+id+'"'))&&!output.includes('decompilation error'),'下架配置回读失败')
 },test)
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
   if(Object.hasOwn(r,'localOriginalLevel')){r.showLevel=r.localOriginalLevel;delete r.localOriginalLevel}
   additions.push(r)
   supplies.push([r.id,id,r.consume_count,r.order])
 }
 const lines=additions.map(r=>',\n"'+r.id+'": '+JSON.stringify(r)).join('')
 const configs=tables.map(f=>{
   const data=get(f).trimEnd().slice(0,-1)+lines+'\n}\n'
   check(JSON.parse(data)[additions.at(-1).id].name===additions.at(-1).name,'配置校验失败')
   return data
 })
 const updated=src.replace(pattern,'var supplies:Array = '+JSON.stringify(supplies)+';')
 return build(updated,configs,'已上架 '+items.length,output=>{
   check(additions.every(r=>output.includes('"'+r.id+'"')&&output.includes('"'+r.sell_subType+'"')),'客户端回读未找到新商品')
 },test)
}
function build(updated,configs,message,verify,test){
 const work=fs.mkdtempSync(path.join(ensure(path.join(configDir,'../mall-editor-backups')),'run-'))
 function ensure(dir){fs.mkdirSync(dir,{recursive:true});return dir}
 function stage(f,data){const dest=path.join(work,f);ensure(path.dirname(dest));fs.writeFileSync(dest,data)}
 tables.forEach((f,i)=>stage(f,configs[i]))
 stage(files[3],updated)
 stage('import/scripts/'+script,updated)
 const html=get(files[5]), version=Number(html.match(/game\.swf\?v=(\d+)/)?.[1])+1
 check(Number.isSafeInteger(version),'未找到客户端版本')
 stage(files[5],html.replace(/game\.swf\?v=\d+/g,'game.swf?v='+version))
 function run(args){
   try{execFileSync(ff,args,{cwd:work,windowsHide:true,timeout:180000})}
   catch(e){if(e.code==='ENOENT')throw Error('未找到 FFDec，请安装或设置 FFDEC_CLI 为 ffdec-cli.exe 完整路径');throw e}
 }
 const live=files.map(f=>fs.readFileSync(destFor(f)))
 files.forEach((f,i)=>stage('backup/'+f,live[i]))
 run(['-importScript','backup/'+files[4],files[4],'import'])
 run(['-selectclass','modules.mall.model.MallProxy','-export','script','verify',files[4]])
 const output=fs.readFileSync(path.join(work,'verify/scripts',script),'utf8')
 verify(output)
 if(test)return work
 check(files.every((f,i)=>live[i].equals(fs.readFileSync(destFor(f)))),'打包期间配置发生变化，请刷新重试')
 let written=[]
 try{
   for(const f of files){
     const dest=destFor(f)
     fs.copyFileSync(path.join(work,f),dest+'.malltmp',fs.constants.COPYFILE_EXCL)
     fs.renameSync(dest+'.malltmp',dest)
     written.push(f)
   }
 }catch(e){
   for(const f of written.reverse())fs.copyFileSync(path.join(work,'backup',f),destFor(f))
   throw e
 }
 return message+' 种商品。请重启服务端并按 Ctrl+F5 刷新游戏。备份位于 '+path.join(work,'backup')
}
 check(/var supplies:Array = (\[[^\r\n]+\]);/.test(get(files[3])),'MallProxy.as 缺少本地商城商品列表，请选择本版本的脚本')
 check(catalog().some(p=>p.valid),'Prop.json 中没有与游戏匹配的物品')
 shelf()
 return {catalog,shelf,publish,change,paths:{proxy,prop,swf:destFor(files[4]),html:destFor(files[5]),tables:tables.map(destFor)}}
}
function selfTest(){
 const release=path.resolve(__dirname,'../../bin/x64/Release')
 const {catalog,shelf,change,publish}=createEditor(process.argv[3]||path.join(release,files[3]),process.argv[4]||path.join(release,propTables[0]))
if(process.argv.includes('--check-shelf')){
 const original=shelf()
 const ids=['3','91001']
 const tmp=change(ids,true,true)
 console.log(original.length,tmp)
 for(const f of tables)check(ids.every(id=>JSON.parse(fs.readFileSync(path.join(tmp,f)))[id].showLevel===2147483647),'下架校验失败')
}else if(process.argv.includes('--check')){
 const all=catalog(), p=all.filter(x=>x.valid&&!x.listed).slice(0,2)
 console.log('Prop',all.length,'available',all.filter(x=>x.valid&&!x.listed).length)
 for(const bad of [[{id:p[0].id,price:0}],[{id:'101002001',price:5}]]){
   let rejected=false
   try{publish(bad,true)}catch{rejected=true}
   check(rejected,'校验失效')
 }
 const result=publish(p.map((x,i)=>({id:x.id,price:i+12})),true)
 console.log('verified',result)
}
}
function pick(name){
 const ps=`Add-Type -AssemblyName System.Windows.Forms
 $d=New-Object System.Windows.Forms.OpenFileDialog
 $d.Filter='${name}|${name}'
 $d.Title='Select ${name}'
 $owner=New-Object System.Windows.Forms.Form
 $owner.TopMost=$true
 if($d.ShowDialog($owner) -eq 'OK'){[Console]::Write([Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($d.FileName)))}
 $d.Dispose()
 $owner.Dispose()`
 return new Promise((resolve,reject)=>execFile('powershell.exe',['-NoProfile','-STA','-Command',ps],{windowsHide:true},
   (err,out)=>err?reject(Error('无法打开文件窗口，请直接粘贴完整路径')):resolve(Buffer.from(out.trim(),'base64').toString())))
}
module.exports={createEditor,autoEditor}
if(require.main===module){
 if(process.argv.includes('--check')||process.argv.includes('--check-shelf')){selfTest();return}
 const port=Number(process.env.MALL_EDITOR_PORT||17865),host='127.0.0.1:'+port
 const sessions=new Map()
 http.createServer(async(req,res)=>{
  res.setHeader('Cache-Control','no-store')
  res.setHeader('X-Frame-Options','DENY')
  try{
   check(req.headers.host===host,'仅允许本机访问')
   if(req.method==='GET'&&req.url==='/session.js'){
     res.setHeader('Content-Type','text/javascript; charset=utf-8')
     return res.end(fs.readFileSync(path.join(__dirname,'session.js')))
   }
   if(req.method==='GET'&&['/','/files'].includes(req.url)){
     res.setHeader('Content-Type','text/html; charset=utf-8')
     return res.end(fs.readFileSync(path.join(__dirname,req.url==='/'?'index.html':'files.html')))
   }
   const editor=sessions.get(req.headers['x-mall-session'])
   if(req.method==='GET'&&['/items','/shelf','/paths'].includes(req.url)){
     check(editor,'请重新选择商城文件')
     res.setHeader('Content-Type','application/json')
     return res.end(JSON.stringify(req.url==='/paths'?editor.paths:req.url==='/items'?editor.catalog():editor.shelf()))
   }
   if(req.method==='GET'&&req.url==='/manage'){
     res.setHeader('Content-Type','text/html; charset=utf-8')
     return res.end(fs.readFileSync(path.join(__dirname,'manage.html')))
   }
   if(req.method==='POST'&&['/publish','/shelf','/pick','/open','/auto'].includes(req.url)&&req.headers.origin==='http://'+host&&req.headers['content-type']==='application/json'){
     req.setEncoding('utf8')
     let body=''
     for await(const chunk of req){body+=chunk;check(body.length<1000000,'数据过大')}
     const data=JSON.parse(body)
     if(req.url==='/pick')return res.end(await pick(data.kind==='proxy'?'MallProxy.as':'Prop.json'))
     if(req.url==='/open'||req.url==='/auto'){
       const selected=req.url==='/auto'?autoEditor():createEditor(data.proxy,data.prop),id=randomUUID()
       if(sessions.size>=64)sessions.delete(sessions.keys().next().value)
       sessions.set(id,selected)
       return res.end(JSON.stringify({id,...selected.paths}))
     }
     check(editor,'请重新选择商城文件')
     return res.end(req.url==='/publish'?editor.publish(data):editor.change(data.ids,data.off))
   }
   res.writeHead(404).end()
  }catch(e){res.writeHead(400,{'Content-Type':'text/plain;charset=utf-8'});res.end(e.message.slice(0,600))}
 }).listen(port,'127.0.0.1',()=>{
   const url='http://'+host+'/'
   console.log(url)
   if(process.argv.includes('--open'))execFile('explorer.exe',[url])
 })
}

