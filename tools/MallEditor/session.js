const sessionId=sessionStorage.getItem('mallSession')
function mallRequest(url,options={}){
 return fetch(url,{...options,headers:{...options.headers,'X-Mall-Session':sessionId}})
}
async function openMall(){
 if(!sessionId)return location.replace('/files')
 const response=await mallRequest('/paths')
 if(!response.ok)return location.replace('/files')
 const paths=await response.json()
 const link=document.createElement('a')
 link.href='/files'
 link.textContent='重新选择文件'
 link.title=paths.proxy+'\n'+paths.prop
 link.style.color='#9ee5d7'
 document.querySelector('header').append(link)
 await load()
}
