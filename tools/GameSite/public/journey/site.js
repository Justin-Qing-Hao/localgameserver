'use strict';
const byId=id=>document.getElementById(id);
const img=(name,alt='')=>`<img loading="lazy" src="journey/${name}.webp" alt="${alt}">`;
const menu=byId('menu');
function toggleNav(open){
  byId('links').classList.toggle('open',open);
  menu.setAttribute('aria-expanded',String(open));
  menu.textContent=open?'×':'☰';
}
menu.onclick=()=>toggleNav(menu.getAttribute('aria-expanded')!=='true');
document.addEventListener('click',e=>{if(!menu.contains(e.target))toggleNav(false)});
const links=[...document.querySelectorAll('nav a')];
function highlight(){
  const atEnd=window.scrollY+innerHeight>=document.documentElement.scrollHeight-3;
  const active=atEnd?links.at(-1):links.filter(a=>document.querySelector(a.hash).getBoundingClientRect().top<=110).at(-1);
  for(const a of links)if(a===active)a.setAttribute('aria-current','location');else a.removeAttribute('aria-current');
}
window.addEventListener('scroll',highlight,{passive:true});
window.addEventListener('resize',highlight);
function choices(id,list,label,update){
  const container=byId(id);
  container.innerHTML=list.map((x,i)=>`<button aria-pressed="false">${label(x,i)}</button>`).join('');
  const buttons=[...container.children];
  function choose(i){
    buttons.forEach((btn,j)=>btn.setAttribute('aria-pressed',String(j===i)));
    update(list[i],i);
  }
  buttons.forEach((btn,i)=>btn.onclick=()=>choose(i));
  choose(0);
  return buttons;
}
const roles=[
 ['孙悟空','金箍棒','迎着敌阵冲上去，试着用升龙斩挑起敌人。烈焰闪留给贴身追击，或在首领出招前拉开身位。','升龙斩 烈焰闪 火眼金睛','#ffbd65','#862d24'],
 ['唐三藏','禅杖','给自己留一点施法距离。玄冰破和圣光球轮流出手，敌人近身时用水幻影调整位置。','玄冰破 水幻影 圣光球','#91edff','#234678'],
 ['小龙女','双刃','在空中和地面之间切换，观察飞旋龙与落龙刺的落点。让每一次跃起，都为下一次出手留好位置。','飞旋龙 龙影刃 落龙刺','#ffc3fc','#642e72'],
 ['二郎神','三尖两刃刀','风卷残云起手，疾风刺追击。面对出招频繁的对手，试着把三眼封印留到关键时刻。','风卷残云 疾风刺 三眼封印','#ffe18b','#7a5027'],
 ['猪八戒','九齿钉耙','等敌人聚拢，再挥出旋空斩。若被前后夹击，换个站位，试试把狂沙吼接进连招。','破军斩 旋空斩 狂沙吼','#ffa79a','#8f3532'],
 ['沙悟净','月牙铲','月牙划过身前，枯木桩拔地而起。先摸清两招的有效距离，再用心魔摄取衔接。','飞轮斩 枯木桩 心魔摄取','#87f2d8','#15585a'],
 ['小白龙','长剑','先看清敌人的朝向，再以迅雷刺切入。换着使用翔龙击和逆鳞击，找出适合你的连招顺序。','翔龙击 迅雷刺 逆鳞击','#a9bfff','#373677'],
 ['瑶瑶','花伞','撑一把花伞，用粉色的伞影划出招式轨迹。先在熟悉的关卡里观察伞面展开的范围，再挑战成群的敌人。','招式一 招式二 招式三','#ffcede','#932c5f']
];
const portraits=choices('portraits',roles,([name],i)=>img('hero'+(i+1))+`<span>${name}</span>`,([name,weapon,desc,skills],i)=>{
  const n=i+1;
  byId('hero').innerHTML=img('hero'+n)+`<div><h3>${name}<span>${weapon}</span></h3><p>${desc}</p>
    <div class="skills">${[weapon,...skills.split(' ')].map((label,k)=>`<figure>${img(k?'skill'+n+k:'weapon'+n)}<figcaption>${label}</figcaption></figure>`).join('')}</div></div>`;
});
portraits.forEach((btn,i)=>{
  btn.style.setProperty('--light',roles[i][4]);btn.style.setProperty('--dark',roles[i][5]);
});
const maps=[
 [1,'碧玉径',1],[10,'蟠桃园',1],[16,'灭劫天',2],[31,'繁星海',3],
 [32,'永月榭',1],[45,'鲲腹莲池',2],[54,'方丈岛',2],[60,'长洲',1],
 [65,'幻夜星云',3],[70,'玄虚殿',3],[75,'银月深竹',2],[78,'议秤塔',3]
];
let selected=[],current=0;
const viewer=byId('viewer');
function showMap(index){
  current=(index+selected.length)%selected.length;
  const [id,name]=selected[current];
  byId('large').src=`journey/map${id}.webp`;
  byId('large').alt=name+'场景';
  byId('caption').textContent=`${name} · ${current+1} / ${selected.length}`;
  if(!viewer.open)viewer.showModal();
}
byId('previous').onclick=()=>showMap(current-1);
byId('next').onclick=()=>showMap(current+1);
document.addEventListener('keydown',e=>{
  if(e.key==='Escape')toggleNav(false);
  if(!viewer.open)return;
  if(e.key==='ArrowLeft')showMap(current-1);
  if(e.key==='ArrowRight')showMap(current+1);
});
choices('filters',['全部','仙境','异域','星宫'],x=>x,(_,filter)=>{
  selected=maps.filter(x=>!filter||x[2]===filter);
  byId('count').textContent=`共 ${selected.length} 处风景`;
  byId('gallery').innerHTML=selected.map(([id,name])=>`<button>${img('map'+id)}<span>${name}</span></button>`).join('');
  [...byId('gallery').children].forEach((btn,i)=>btn.onclick=()=>showMap(i));
});
const ideas=['九宫玄塔 · 先看法宝等级，再挑选可挑战的塔层。','十殿阎罗 · 从已解锁的殿堂开始，记得查看今天剩余的挑战次数。','天树王 · 先接好支线任务，过关后看看任务进度。','神兽森林 · 带上你的灵宠，进森林走一趟。','灵宠试炼 · 查看试炼商店，先选好想兑换的奖励。'];
let last=-1;
byId('pick').onclick=()=>{
  last=(last+1+Math.floor(Math.random()*(ideas.length-(last<0?0:1))))%ideas.length;
  byId('suggestion').hidden=false;
  byId('suggestion').textContent=ideas[last];
  byId('pick').textContent='换一个';
};
const paths=[
 ['法宝','从玄塔出发','从日常挑战进入九宫玄塔，逐层收集材料。选定常用法宝后，先看等级，再对照祝福前后的属性变化。','法宝升到 7 级后，可以尝试精英九宫玄塔。'],
 ['灵宠','养一位并肩作战的伙伴','在背包中使用宠物蛋，挑选新伙伴出战。携带它通过能获得经验的关卡，再用资质果和潜能培养调整成长方向。','真灵、装备与宝石都会影响灵宠战力。人物与灵宠分开计算。'],
 ['阵法','先定阵眼，再配精魄','检查阵法的装配状态，给阵法镶嵌阵眼，再搭配精魄。洗练时先确认要保留的属性，避免换掉有用的词条。','如果战力没有变化，先确认你调整的是当前装备的阵法。'],
 ['玄铸台','让趁手的装备再进一步','进入玄铸台，选中对应部位打造装备。强化提升基础能力，洗练调整词条，蕴玉则让灵玉的属性加入搭配。','上古蛮荒还有奖励次数时，宝箱会给出六种重铸材料，每种 100 份。']
];
choices('paths',paths,([name])=>name,([,title,copy,tip],i)=>{
  byId('guide').innerHTML=`<div class="treasures">${[0,1,2].map(k=>img('item'+(i*3+k))).join('')}</div>
  <div><h3>${title}</h3><p>${copy}</p><small>◆　${tip}</small></div>`;
});
document.querySelectorAll('[data-guide]').forEach(btn=>btn.onclick=()=>byId('start').showModal());
document.querySelectorAll('[data-close]').forEach(btn=>btn.onclick=()=>btn.closest('dialog').close());
highlight();
