package modules.social.model
{
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   
   public class SocialProxy extends RequestProxy
   {
      
      public static const NAME:String = "SocialProxy";
      
      public static var btnIndex:int = 0;
      
      public var isOnline:Boolean = false;
      
      private var currArray:Array;
      
      private var unions:Array;
      
      private var teacherStudents:Array;
      
      private var friends:Array;
      
      public function SocialProxy(param1:String = null, param2:Object = null)
      {
         super("SocialProxy",param2);
      }
      
      public function getUnions(param1:Object) : void
      {
         if(getTimerCountDown("getUnions",countdown).time == countdown)
         {
            sendMessage("league.leagueHandler.getLeagueMember",getUnionsBack,param1);
         }
         else
         {
            doData(unions);
         }
      }
      
      private function getUnionsBack(param1:Object) : void
      {
         unions = param1.league;
         doData(unions);
      }
      
      public function getTeacherStudents(param1:Object) : void
      {
         if(getTimerCountDown("getTeacherStudents",countdown).time == countdown)
         {
            sendMessage("league.leagueHandler.getLeagueMember",getTeacherStudentsBack,param1);
         }
         else
         {
            doData(teacherStudents);
         }
      }
      
      private function getTeacherStudentsBack(param1:Object) : void
      {
         teacherStudents = param1.league;
         doData(teacherStudents);
      }
      
      public function getFriends(param1:Object) : void
      {
         if(getTimerCountDown("getFriends",countdown).time == countdown)
         {
            sendMessage("social.socialHandler.getSocialInfo",getFriendsBack,param1);
         }
         else
         {
            doData(friends);
         }
      }
      
      private function getFriendsBack(param1:Object) : void
      {
         friends = param1.social;
         doData(friends);
      }
      
      private function doData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         currArray = param1 as Array;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < currArray.length)
         {
            _loc2_ = currArray[_loc4_];
            if(GameData.uid != _loc2_.uid)
            {
               _loc3_.push(_loc2_);
               if(_loc2_.hasOwnProperty("online") == false)
               {
                  _loc2_["online"] = 0;
               }
            }
            _loc2_["order"] = _loc2_.uid;
            if(_loc2_["online"] == 1)
            {
               _loc2_["order"] = 0;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(isOnline && _loc2_.online == 0)
            {
               _loc3_.splice(_loc4_--,1);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(_loc3_,"order");
         facade.sendNotification("SOCIAL_LIST_REFRESH",_loc3_);
      }
      
      public function checkPerson(param1:Object) : void
      {
         facade.sendNotification("CMD_PERSON_SHOW",param1,"person");
      }
      
      public function goPk(param1:Object) : void
      {
         CommandModelManager.RequestQc({
            "userId":param1.uid,
            "name":param1.name
         });
      }
      
      public function setOnLine(param1:int) : void
      {
         isOnline = param1 == 1;
         doData(currArray);
      }
      
      public function removeFriend(param1:Object) : void
      {
         sendMessage("social.socialHandler.removeSocialFriend",removeFriendBack,param1);
      }
      
      private function removeFriendBack(param1:Object) : void
      {
         trace(param1);
         getFriendsBack(param1);
         alert(0,"解除好友成功");
      }
      
      public function updateName(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < currArray.length)
         {
            _loc2_ = currArray[_loc3_];
            if(_loc2_.uid == param1.uid)
            {
               currArray[_loc3_] = param1;
               break;
            }
            _loc3_++;
         }
         doData(currArray);
      }
      
      override public function onRemove() : void
      {
         TimeFactory.getIns().removeTime("getUnions");
         TimeFactory.getIns().removeTime("getTeacherStudents");
         TimeFactory.getIns().removeTime("getFriends");
      }
   }
}

