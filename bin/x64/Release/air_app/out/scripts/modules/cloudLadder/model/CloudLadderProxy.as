package modules.cloudLadder.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import models.vo.module.CloudLadderHelpVo;
   import models.vo.module.ItemVoManager;
   
   public class CloudLadderProxy extends RequestProxy
   {
      
      public static const NAME:String = "CloudLadderProxy";
      
      private static var _helpVo:CloudLadderHelpVo;
      
      public static var cloudLadder:Object = {};
      
      public function CloudLadderProxy(param1:String = null, param2:Object = null)
      {
         super("CloudLadderProxy",param2);
      }
      
      public static function get helpVo() : CloudLadderHelpVo
      {
         if(_helpVo == null)
         {
            _helpVo = ItemVoManager.getIns().getConfigVoById(1,"CloudLadderHelp") as CloudLadderHelpVo;
         }
         return _helpVo;
      }
      
      public static function get isGetAllReward() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         if(cloudLadder.hasOwnProperty("reward"))
         {
            _loc2_ = 0;
            for(var _loc3_:String in cloudLadder.reward)
            {
               _loc2_++;
            }
            if(_loc2_ == helpVo.rewardId.split(";").length)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public static function get hasFreeNum() : Boolean
      {
         if(EveryDaySetting.getIns().cloudLadderCount == 0)
         {
            return true;
         }
         return false;
      }
      
      public static function get isCanGetReward() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = {};
         if(cloudLadder.hasOwnProperty("pos"))
         {
            _loc3_ = int(cloudLadder.pos);
         }
         if(cloudLadder.hasOwnProperty("reward"))
         {
            _loc2_ = cloudLadder.reward;
         }
         var _loc1_:Array = helpVo.cloudLadder.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc4_ = int(_loc1_[_loc5_]);
            if(_loc3_ >= _loc4_)
            {
               if(!_loc2_.hasOwnProperty(_loc5_))
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.activityHandler.cloudLadder",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:CLDataVo = null;
         trace(param1);
         EveryDaySetting.getIns().initData(param1);
         cloudLadder = param1.cloudLadder;
         var _loc2_:Array = [];
         var _loc5_:int = int(param1.operate.length);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = param1.operate[_loc6_];
            _loc4_ = new CLDataVo();
            _loc4_.buildFromObject(_loc3_);
            _loc4_.give = _loc3_.give;
            _loc2_.push(_loc4_);
            facade.sendNotification("CMD_GIVE_ITEM",_loc4_);
            _loc6_++;
         }
         facade.sendNotification("CLSTART",_loc2_);
      }
      
      public function startTicket(param1:Object) : void
      {
         var data:Object = param1;
         var send:* = function():void
         {
            sendMessage("scene.activityHandler.cloudLadderWithTicket",startTicketBack,data);
         };
         var ticket:int = helpVo.challengeAgainTicket;
         var id:int = 436;
         var str:String = ItemVoManager.getIns().getTipReplace(id,ticket);
         if(data.type == 0)
         {
            againSure(0,str).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  send();
               };
            })();
         }
         else
         {
            send();
         }
      }
      
      private function startTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         startBack(param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCloudLadderReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         cloudLadder = param1.cloudLadder;
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_REWARD");
      }
   }
}

