package localthreehit
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class ThreeHitBridge
   {
      
      private static var closed:Dictionary = new Dictionary(true);
      
      private static var applied:Dictionary = new Dictionary(true);
      
      public function ThreeHitBridge()
      {
         super();
      }
      
      private static function cls(param1:String) : Object
      {
         return getDefinitionByName(param1);
      }
      
      private static function manager() : Object
      {
         return cls("com.ywxgame.models.manager.EveryDayActivity").getIns();
      }
      
      public static function request(param1:Object) : Object
      {
         var _loc2_:Object = param1 == null ? {} : JSON.parse(JSON.stringify(param1));
         var _loc3_:Object = manager().eliminateAct;
         _loc2_.localToken = _loc3_.localToken;
         _loc2_.sessionId = _loc3_.localSession;
         _loc2_.seq = _loc3_.localSeq;
         return _loc2_;
      }
      
      public static function start(param1:Boolean) : Object
      {
         return request({"payConfirmed":(param1 ? 1 : 0)});
      }
      
      public static function receive(param1:Object) : Boolean
      {
         var _loc3_:Object = param1.localStatus;
         if(_loc3_ == null || String(_loc3_.localRecord) != String(cls("modules.utils.Unify").rid))
         {
            return false;
         }
         var _loc2_:Object = manager().eliminateAct;
         if(_loc2_ != null && String(_loc2_.localRecord) == String(_loc3_.localRecord) && Number(_loc2_.localRevision) > Number(_loc3_.localRevision))
         {
            return false;
         }
         manager().initData({"eliminateAct":_loc3_});
         return true;
      }
      
      public static function startBack(param1:Object, param2:Object, param3:Object) : void
      {
         if(!receive(param3))
         {
            return;
         }
         if(param3.consume != null)
         {
            param1.updateSaveData({"consume":param3.consume});
            delete param3.consume;
         }
         if(closed[param2])
         {
            settle(param2,param3);
            return;
         }
         param2.startGame(param3);
      }
      
      public static function moveBack(param1:Object, param2:Object, param3:Object) : void
      {
         if(!receive(param3))
         {
            return;
         }
         if(closed[param2])
         {
            settle(param2,param3);
            return;
         }
         param2.updateBtn();
         param2.initMove(param3);
      }
      
      public static function claimBack(param1:Object, param2:Object, param3:Object) : void
      {
         if(!receive(param3))
         {
            return;
         }
         param1.updateSaveData(param3);
         if(!closed[param2])
         {
            param2.updateReward();
         }
      }
      
      public static function laterGive(param1:Object, param2:Object) : void
      {
         setTimeout(settle,3300,param1,param2);
      }
      
      public static function settle(param1:Object, param2:Object) : void
      {
         if(param2 == null || param2.give == null || applied[param2])
         {
            return;
         }
         if(param2.localStatus == null || String(param2.localStatus.localRecord) != String(cls("modules.utils.Unify").rid))
         {
            return;
         }
         applied[param2] = true;
         var _loc4_:Class = Class(cls("models.proxys.RequestProxy"));
         var _loc3_:Object = new _loc4_();
         _loc3_.updateSaveData({"give":param2.give});
      }
      
      public static function buttons(param1:Object, param2:TextField) : void
      {
         var _loc3_:Object = manager().eliminateAct;
         if(_loc3_ != null && _loc3_.localPending)
         {
            param1.gotoBtn(0);
            if(param2 != null)
            {
               param2.text = "续";
            }
         }
      }
      
      public static function timeText(param1:Object, param2:Number) : String
      {
         return String(Math.max(0,param2 - (param1 != null && param1.costTime != null ? Number(param1.costTime) : 0)));
      }
      
      public static function refresh(param1:Object) : void
      {
         var viewer:Object = param1;
         var constructor:Class = Class(cls("models.proxys.RequestProxy"));
         var proxy:Object = new constructor();
         proxy.sendMessage("scene.activityHandler.getLocalEliminate",function(param1:Object):void
         {
            if(!closed[viewer] && receive(param1))
            {
               viewer.updateText();
               viewer.updateReward();
            }
         },{});
      }
      
      public static function panel(param1:MovieClip) : void
      {
         if(param1 != null && param1["btnRank"] != null)
         {
            param1["btnRank"].visible = false;
            param1["btnRank"].mouseEnabled = false;
         }
      }
      
      public static function close(param1:Object) : void
      {
         closed[param1] = true;
         cls("modules.utils.time.TimeFactory").getIns().removeTime(param1.name);
      }
      
      public static function isClosed(param1:Object) : Boolean
      {
         return closed[param1] === true;
      }
   }
}

