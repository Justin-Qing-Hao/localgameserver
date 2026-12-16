package localachievement
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class AchievementBridge
   {
      
      private static var state:Object = null;
      
      private static var epoch:uint = 0;
      
      private static var tasks:Object = {};
      
      private static var applied:Object = {};
      
      public function AchievementBridge()
      {
         super();
      }
      
      private static function cls(param1:String) : Object
      {
         return getDefinitionByName(param1);
      }
      
      private static function record() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function player() : Object
      {
         return cls("models.managers.UserModelManager").getIns().getCurretPlayerInfo();
      }
      
      public static function entry(param1:Object) : void
      {
         epoch = epoch + 1;
         state = null;
         tasks = {};
         applied = {};
         if(param1 != null && param1.localAchievement != null)
         {
            apply(param1.localAchievement);
         }
      }
      
      public static function apply(param1:Object) : Boolean
      {
         var _loc4_:Object = null;
         if(param1 == null || String(param1.record) != record())
         {
            return false;
         }
         if(state != null && String(state.record) == record() && Number(state.revision) > Number(param1.revision))
         {
            return false;
         }
         state = param1;
         tasks = {};
         var _loc3_:Class = Class(cls("com.ywxgame.models.vo.TaskDataVo"));
         for each(var _loc5_:Object in param1.tasks)
         {
            _loc4_ = new _loc3_();
            _loc4_.buildFromObject(_loc5_);
            tasks[_loc5_.id] = _loc4_;
         }
         var _loc2_:Object = player();
         if(_loc2_ != null)
         {
            _loc2_.achievementPoints = param1.achievementPoints;
            _loc2_.achievement = {"reward":param1.achieveReward};
         }
         cls("com.ywxgame.models.manager.AchieveManager").getIns().removeData();
         return true;
      }
      
      public static function task(param1:int) : Object
      {
         if(state == null || String(state.record) != record())
         {
            return null;
         }
         return tasks[param1];
      }
      
      public static function handles(param1:Object) : Boolean
      {
         return param1 != null && Number(param1.qId) >= 8800000 && Number(param1.qId) < 8900000;
      }
      
      private static function request(param1:Object) : Object
      {
         var _loc2_:Object = param1 == null ? {} : JSON.parse(JSON.stringify(param1));
         _loc2_.localRecord = state == null ? "" : String(state.record);
         _loc2_.localRevision = state == null ? -1 : state.revision;
         _loc2_.localOwner = state == null ? "" : String(state.owner);
         return _loc2_;
      }
      
      private static function send(param1:String, param2:Function, param3:Object) : void
      {
         var _loc4_:Class = Class(cls("models.proxys.RequestProxy"));
         var _loc5_:Object = new _loc4_();
         _loc5_.sendMessage(param1,param2,param3);
      }
      
      public static function refresh(param1:Object) : void
      {
         var proxy:Object = param1;
         var generation:uint = epoch;
         send("scene.questHandler.getLocalAchievement",function(param1:Object):void
         {
            if(generation != epoch)
            {
               return;
            }
            if(apply(param1.localAchievement))
            {
               proxy.sendNotification("UPDATE_ITEM");
               proxy.sendNotification("UPDATE_REWARD");
               proxy.sendNotification("UPDATE_RED_POINT");
            }
         },{});
      }
      
      public static function commit(param1:Object, param2:Object) : void
      {
         var proxy:Object = param1;
         var q:Object = param2;
         var generation:uint = epoch;
         send("scene.questHandler.commitLocalAchievement",function(param1:Object):void
         {
            if(generation == epoch)
            {
               back(proxy,param1);
            }
         },request(q));
      }
      
      public static function reward(param1:Object, param2:Object) : void
      {
         var proxy:Object = param1;
         var q:Object = param2;
         var generation:uint = epoch;
         send("scene.questHandler.getAchievementReward",function(param1:Object):void
         {
            if(generation == epoch)
            {
               back(proxy,param1);
            }
         },request(q));
      }
      
      public static function back(param1:Object, param2:Object) : void
      {
         var _loc3_:Object = param2.localAchievement;
         if(_loc3_ == null || String(_loc3_.record) != record())
         {
            return;
         }
         if(state == null || String(_loc3_.owner) != String(state.owner))
         {
            return;
         }
         var _loc6_:String = String(_loc3_.owner) + "/" + String(_loc3_.revision);
         if(applied[_loc6_])
         {
            return;
         }
         applied[_loc6_] = true;
         var _loc5_:Array = [];
         for each(var _loc4_:Object in param2.give)
         {
            if(_loc4_.type != "coin" || _loc4_.subType != "achievementPoints")
            {
               _loc5_.push(_loc4_);
            }
         }
         if(_loc5_.length > 0)
         {
            param1.sendNotification("CMD_GIVE_ITEM",{"give":_loc5_});
         }
         apply(_loc3_);
         param1.sendNotification("UPDATE_ITEM");
         param1.sendNotification("UPDATE_REWARD");
         param1.sendNotification("UPDATE_RED_POINT");
         if(param1.isShowItem)
         {
            param1.sendNotification("CMD_SHOW_ITEM",param2);
         }
         else
         {
            param1.sendNotification("GET_REWARD_SHOW_ALL",param2);
         }
      }
      
      public static function panel(param1:MovieClip) : void
      {
         if(param1 != null && param1["topBtn3"] != null)
         {
            param1["topBtn3"].visible = false;
            param1["topBtn3"].mouseEnabled = false;
         }
      }
      
      public static function filteredXML(param1:XML, param2:Object) : XML
      {
         var _loc3_:int = 0;
         var _loc7_:XML = null;
         var _loc4_:int = 0;
         var _loc6_:XML = null;
         var _loc5_:int = 0;
         _loc3_ = param1.children().length() - 1;
         while(_loc3_ >= 0)
         {
            _loc7_ = param1.children()[_loc3_];
            _loc4_ = _loc7_.children().length() - 1;
            while(_loc4_ >= 0)
            {
               _loc6_ = _loc7_.children()[_loc4_];
               if(param2.getChildVosByLabelType(String(_loc6_.@labelType)).length == 0)
               {
                  delete _loc7_.children()[_loc4_];
               }
               _loc4_--;
            }
            if(_loc7_.children().length() == 0)
            {
               delete param1.children()[_loc3_];
            }
            else
            {
               _loc5_ = 0;
               while(_loc5_ < _loc7_.children().length())
               {
                  _loc7_.children()[_loc5_].@id = String(_loc7_.@id) + (String(_loc5_ + 1));
                  _loc5_++;
               }
            }
            _loc3_--;
         }
         return param1;
      }
      
      public static function tierText(param1:TextField, param2:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Boolean = false;
         for each(var _loc6_:String in String(param2.subType).split(","))
         {
            if(_loc6_ == "101023042" || _loc6_ == "101022046" || _loc6_ == "101301001" || _loc6_ == "101301002" || _loc6_ == "101301003" || _loc6_ == "101704003" || _loc6_ == "101709002" || _loc6_ == "101709003" || _loc6_ == "101709004")
            {
               _loc5_ = true;
            }
         }
         var _loc3_:Boolean = Number(param2.achievementPoints) > 4705;
         if(!_loc3_ && !_loc5_)
         {
            return;
         }
         param1.width = 250;
         param1.height = 44;
         param1.y = 22;
         param1.multiline = true;
         param1.wordWrap = true;
         param1.text = (_loc3_ ? "后续开放：" + param2.achievementPoints + "分" : String(param2.describe)) + (_loc5_ ? "\n材料用途待接入" : "");
         var _loc4_:TextFormat = param1.defaultTextFormat;
         _loc4_.size = 16;
         param1.defaultTextFormat = _loc4_;
         param1.setTextFormat(_loc4_);
      }
   }
}

