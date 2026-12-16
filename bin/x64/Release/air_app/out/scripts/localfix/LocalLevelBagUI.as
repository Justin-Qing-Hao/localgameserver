package localfix
{
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalLevelBagUI
   {
      
      private static var active:Object;
      
      private static var states:Dictionary = new Dictionary(true);
      
      public function LocalLevelBagUI()
      {
         super();
      }
      
      private static function cls(n:String) : Object
      {
         return getDefinitionByName(n);
      }
      
      public static function isLocal() : Boolean
      {
         return Boolean(cls("models.GameData").isDevelopLocal);
      }
      
      private static function owner() : Object
      {
         return cls("models.managers.UserModelManager").getIns().playerUserVo1;
      }
      
      private static function rid() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function same(s:Object) : Boolean
      {
         return owner() === s.owner && rid() == s.rid;
      }
      
      private static function live(s:Object) : Boolean
      {
         return states[s.view] === s && same(s);
      }
      
      private static function warn(t:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(t);
      }
      
      public static function detach(h:Object) : void
      {
         var s:Object = states[h];
         if(s)
         {
            if(active === s)
            {
               active = null;
            }
            delete states[h];
         }
      }
      
      public static function power() : Number
      {
         return active && live(active) && active.data ? Number(active.data.power) : 0;
      }
      
      public static function level() : Number
      {
         return active && live(active) && active.data ? Number(active.data.level) : 0;
      }
      
      private static function sort(s:Object) : void
      {
         var gifts:Object = cls("com.ywxgame.models.manager.GiftBagManager").getIns();
         for each(var vo:Object in s.vos)
         {
            vo.order = gifts.hasGiftById("lvbag_" + vo.id) ? vo.id : 0;
         }
         cls("modules.utils.Unify").arraySortByParams(s.vos,["order","id"]);
      }
      
      public static function update(h:Object, txt:TextField, icon:Object, vos:Array) : void
      {
         var icons:Array = null;
         var s:Object = states[h];
         if(!s || !same(s))
         {
            detach(h);
            s = {
               "view":h,
               "owner":owner(),
               "rid":rid(),
               "txt":txt,
               "icon":icon,
               "vos":vos,
               "data":null,
               "busy":false,
               "failed":false
            };
            states[h] = s;
         }
         active = s;
         if(s.data)
         {
            txt.text = "当前战力：" + s.data.power;
            icons = String(vos[0].icon).split(";");
            icon.load(icon.getIconUrlByType("activity",Number(s.data.level) < 60 ? icons[0] : icons[1]));
         }
         else if(!s.busy && !s.failed)
         {
            txt.text = "正在读取战力…";
            request(s,false,0);
         }
      }
      
      private static function request(s:Object, claim:Boolean, id:int) : void
      {
         var p:Object;
         var delivered:Boolean;
         var c:Class;
         var q:Object;
         var fail:Function;
         var watchdog:Number = 0;
         if(s.busy)
         {
            return;
         }
         s.busy = true;
         c = cls("models.proxys.RequestProxy") as Class;
         p = new c();
         delivered = false;
         q = claim ? {
            "id":id,
            "localRecord":s.data.record,
            "localOwner":s.data.owner,
            "localToken":s.data.token,
            "localConfig":s.data.config
         } : {};
         fail = function(r:Object = null):void
         {
            if(watchdog != 0)
            {
               clearTimeout(watchdog);
               watchdog = 0;
            }
            if(!live(s))
            {
               return;
            }
            s.busy = false;
            s.failed = true;
            s.data = null;
            s.txt.text = "读取失败，请重开";
            try
            {
               warn(r && r.msg ? String(r.msg) : "等级礼包读取失败，请关闭后重新打开");
            }
            catch(e1:Error)
            {
            }
         };
         watchdog = setTimeout(function():void
         {
            if(!delivered && live(s))
            {
               delivered = true;
               fail(null);
            }
         },15000);
         p.sendMessage(claim ? "scene.giftHandler.getLevelGift" : "scene.giftHandler.getLocalLevelBag",function(r:Object):void
         {
            var d:Object;
            if(delivered || !same(s))
            {
               return;
            }
            delivered = true;
            if(watchdog != 0)
            {
               clearTimeout(watchdog);
               watchdog = 0;
            }
            if(!r || r.code != 200 || !r.localLevelBag || !r.gift)
            {
               fail(r);
               return;
            }
            d = r.localLevelBag;
            if(!d.record || !d.owner || String(d.token).length != 32 || !d.config || !isFinite(Number(d.power)) || Number(d.power) < 0)
            {
               fail();
               return;
            }
            if(claim && (!s.data || d.record != s.data.record || d.owner != s.data.owner))
            {
               fail();
               return;
            }
            try
            {
               cls("com.ywxgame.models.manager.GiftBagManager").getIns().initData(r);
            }
            catch(e2:Error)
            {
            }
            s.busy = false;
            s.failed = false;
            s.data = d;
            if(live(s))
            {
               try
               {
                  sort(s);
                  s.view.updateView();
               }
               catch(e3:Error)
               {
               }
            }
            if(claim && r.give && r.give.length)
            {
               try
               {
                  p.updateSaveData(r);
               }
               catch(e4:Error)
               {
                  try
                  {
                     warn("奖励已发放，展示失败时请重开游戏查看背包");
                  }
                  catch(e5:Error)
                  {
                  }
               }
            }
         },q,function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
      }
      
      public static function claim(h:Object, q:Object) : void
      {
         var s:Object = states[h];
         if(!s || !live(s) || !s.data || s.busy)
         {
            return;
         }
         request(s,true,int(q.id));
      }
   }
}

