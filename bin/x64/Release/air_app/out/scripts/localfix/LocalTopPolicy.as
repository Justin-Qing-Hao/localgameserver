package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public final class LocalTopPolicy
   {
      
      private static var openConfigs:Object;
      
      private static const SELECTED:Object = {"shopMore":true,"starSeal":true};
      
      private static const MENUS:Object = {
         "arena":"竞技场",
         "arenaPet":"斗宠大会",
         "btn_fls":"福禄寿",
         "nineTower":"九宫玄塔",
         "forest":"神兽森林",
         "tenYama":"十殿阎罗",
         "treeKing":"天树王",
         "petTower":"宠物试练",
         "demonTower":"镇妖塔",
         "worldBoss":"世界BOSS",
         "tenFight":"十绝阵",
         "cardHouse":"藏宝洞",
         "starMaze":"星斗幻境",
         "freeMaze":"造梦迷宫",
         "petWorldCup":"斗宠擂台",
         "petWar":"灵宠乱斗"
      };
      
      private static const READY:Object = {"nineTower":true,"btn_fls":true};
      
      private static const CORE:Array = ["level","dungeonId","taskId","hideAfterDungeonId","roleConditions"];
      
      private static var panels:Dictionary = new Dictionary(true);
      
      public function LocalTopPolicy()
      {
         super();
      }
      
      public static function isLocal() : Boolean
      {
         return Boolean(getDefinitionByName("models.GameData").isDevelopLocal);
      }
      
      private static function config(name:String) : Object
      {
         var rows:Array = null;
         if(name == "double11")
         {
            name = "btn_s11_0";
         }
         if(name == "schoolOpen")
         {
            name = "giftBag";
         }
         if(openConfigs == null)
         {
            rows = getDefinitionByName("modules.utils.Unify").vos("FunctionOpen");
            if(!rows || !rows.length)
            {
               return null;
            }
            openConfigs = {};
            for each(var row:Object in rows)
            {
               openConfigs[String(row.name)] = row;
            }
         }
         return openConfigs[name];
      }
      
      private static function coreOpen(name:String) : Boolean
      {
         var row:Object = config(name);
         return row != null && Boolean(getDefinitionByName("modules.utils.Unify").checkOpen(row,CORE));
      }
      
      public static function allowed(name:String) : Boolean
      {
         var _loc5_:Boolean;
         if(!isLocal())
         {
            return true;
         }
         if(["dailyFight","starBox","monthCard","btn_czlb"].indexOf(name) >= 0) return true;
         if(MENUS[name] != null)
         {
            return READY[name] === true;
         }
         if(SELECTED[name] !== true)
         {
            return false;
         }
         if(name == "btn_hd")
         {
            return true;
         }
         try
         {
            if(name == "growth")
            {
               return getDefinitionByName("models.managers.UserModelManager").getIns().getCurretPlayerInfo() != null;
            }
            return coreOpen(name) && (name != "starBox" || coreOpen("cardHouse"));
         }
         catch(e:Error)
         {
            _loc5_ = false;
         }
         return _loc5_;
      }
      
      public static function lockedText(name:String) : String
      {
         if(name == "petWar")
         {
            return "灵宠乱斗缺少匹配房间、对手宠物编队属性与实时同步服务，暂不可用";
         }
         if(name == "petWorldCup")
         {
            return "斗宠擂台缺少赛程、报名对手编队与比赛结果服务，暂不可用";
         }
         if(name == "arena")
         {
            return "竞技场缺少完整角色对手快照，暂不可用";
         }
         if(name == "arenaPet")
         {
            return "斗宠大会缺少对手宠物编队与属性，暂不可用";
         }
         if(name == "worldBoss")
         {
            return "世界BOSS缺少全服房间血量、排行与结算服务，暂不可用";
         }
         if(MENUS[name] != null && READY[name] !== true)
         {
            return String(MENUS[name]) + "在本地版本尚未接入，暂不可用";
         }
         var r:Object = config(name);
         if(!r)
         {
            return "解锁条件暂未读取";
         }
         return "需等级" + r.level + "，通关指定关卡并完成前置任务";
      }
      
      public static function apply(panel:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var child:SimpleButton = null;
         var show:Boolean = false;
         if(!panel || !isLocal())
         {
            return;
         }
         
         getDefinitionByName("localfix.LocalDailyUI").bind(panel);
         var buttons:Array = panels[panel] as Array;
         if(buttons == null)
         {
            buttons = [];
            panels[panel] = buttons;
         }
         i = 0;
         while(i < panel.numChildren)
         {
            child = panel.getChildAt(i) as SimpleButton;
            if(child && buttons.indexOf(child) < 0)
            {
               buttons.push(child);
            }
            i++;
         }
         for each(var button:SimpleButton in buttons)
         {
            show = allowed(button.name);
            button.visible = show;
            button.mouseEnabled = show;
         }
      }
      
      public static function menuUnavailable(name:String) : Boolean
      {
         return isLocal() && MENUS[name] != null && READY[name] !== true;
      }
      
      public static function decorateMenu(node:DisplayObjectContainer) : void
      {
         if(!node || !isLocal())
         {
            return;
         }
         var i:int = 0;
         while(i < node.numChildren)
         {
            var child:DisplayObject = node.getChildAt(i);
            if(child is SimpleButton && menuUnavailable(child.name))
            {
               child.visible = false;
               SimpleButton(child).mouseEnabled = false;
            }
            else if(child is DisplayObjectContainer)
            {
               decorateMenu(child as DisplayObjectContainer);
            }
            i++;
         }
      }
   }
}

