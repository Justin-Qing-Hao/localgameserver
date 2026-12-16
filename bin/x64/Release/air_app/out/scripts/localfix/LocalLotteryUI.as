package localfix
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalLotteryUI
   {
      
      private static var busy:Dictionary = new Dictionary(true);
      
      public function LocalLotteryUI()
      {
         super();
      }
      
      private static function cls(n:String) : Object
      {
         return getDefinitionByName(n);
      }
      
      private static function local() : Boolean
      {
         return Boolean(cls("models.GameData").isDevelopLocal);
      }
      
      private static function notice(s:String) : void
      {
         cls("modules.utils.Unify").alert(0,s);
      }
      
      private static function sync(r:Object) : void
      {
         if(!r || r.code != 200)
         {
            return;
         }
         cls("com.ywxgame.models.manager.EveryDaySetting").getIns().initData(r);
         if(r.petElfLottery)
         {
            for(var id:String in r.petElfLottery)
            {
               cls("com.ywxgame.models.manager.PetHorseManager").getIns().updatePetElfLotterIndex({
                  "id":int(id),
                  "petElfLotteryInfo":r.petElfLottery[id]
               });
            }
         }
      }
      
      public static function boot(p:Object) : void
      {
         if(!local())
         {
            return;
         }
         setTimeout(function():void
         {
            p.sendMessage("scene.petHandler.getLocalPetElfLottery",function(r:Object):void
            {
               sync(r);
               cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("GET_REWARD");
               cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("SELECT_REWARD");
            },{});
         },0);
      }
      
      public static function begin(p:Object) : Boolean
      {
         if(!local())
         {
            return true;
         }
         if(busy[p])
         {
            return false;
         }
         busy[p] = true;
         return true;
      }
      
      public static function request(p:Object, route:String, data:Object, done:Function) : void
      {
         var fail:Function;
         var always:Function;
         if(!local())
         {
            p.sendMessage(route,done,data);
            return;
         }
         fail = function(r:Object = null):void
         {
            busy[p] = false;
         };
         always = function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         };
         p.sendMessage("scene.petHandler.getLocalPetElfLottery",function(s:Object):void
         {
            var payload:Object;
            var k:String;
            sync(s);
            if(!s || s.code != 200 || !s.localLotteryToken)
            {
               fail();
               notice("聚灵状态读取失败，请重新打开聚灵池");
               return;
            }
            payload = {};
            for(k in data)
            {
               payload[k] = data[k];
            }
            payload.localLotteryToken = s.localLotteryToken;
            p.sendMessage(route,function(r:Object):void
            {
               busy[p] = false;
               sync(r);
               done(r);
            },payload,always,fail);
         },{},always,fail);
      }
      
      public static function label(panel:DisplayObjectContainer) : void
      {
         if(!local() || !panel)
         {
            return;
         }
         var t:TextField = new TextField();
         t.name = "localLotteryLabel";
         t.x = 214;
         t.y = 4;
         t.width = 510;
         t.height = 54;
         t.multiline = true;
         t.selectable = false;
         t.mouseEnabled = false;
         t.background = true;
         t.backgroundColor = 1587026;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",14,16771509,true,null,null,null,null,"center");
         t.text = "真灵聚灵池 · 单机配置\n真灵可穿戴；成长、进阶、重生、放生暂未接入";
         panel.addChild(t);
      }
   }
}

