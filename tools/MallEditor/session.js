let sessionId=sessionStorage.getItem('mallSession')
function mallRequest(url,options={}){
 return fetch(url,{...options,headers:{...options.headers,'X-Mall-Session':sessionId}})
}
async function openMall(){
 let response=sessionId && await mallRequest('/paths')
 if(!response?.ok){
  response=await fetch('/auto',{method:'POST',headers:{'Content-Type':'application/json'},body:'{}'})
  if(!response.ok){
   sessionStorage.setItem('mallError',await response.text())
   return location.replace('/files')
  }
 }
 const paths=await response.json()
 if(paths.id){
  sessionId=paths.id
  sessionStorage.setItem('mallSession',sessionId)
 }
 const link=document.createElement('a')
 link.href='/files'
 link.textContent='重新选择文件'
 link.title=paths.proxy+'\n'+paths.prop
 link.style.color='#9ee5d7'
 document.querySelector('header').append(link)
 await load()
}
