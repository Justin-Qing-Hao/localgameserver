package models.vo
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.utils.VoBasic;
   import models.managers.UserModelManager;
   
   public class TeamVO extends VoBasic
   {
      
      public var roomId:String;
      
      public var members:Vector.<TeamMemberVO> = new Vector.<TeamMemberVO>();
      
      public var dungeonId:int;
      
      public function TeamVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         updateRoom(param1);
         if(this.dungeonId == 0)
         {
            this.dungeonId = 1;
         }
      }
      
      public function updateRoom(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TeamMemberVO = null;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            this.members.length = 0;
            _loc3_ = 0;
            while(_loc3_ < param1.players.length)
            {
               _loc2_ = new TeamMemberVO();
               _loc2_.buildFromObject(param1.players[_loc3_]);
               if(_loc3_ == 0)
               {
                  _loc2_.isCaptain = true;
                  if(_loc2_.playerId == UserModelManager.getIns().playerUserVo1.userId)
                  {
                  }
               }
               _loc2_.roomId = this.roomId;
               members.push(_loc2_);
               _loc3_++;
            }
         }
      }
      
      public function RemovePlayerId(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TeamMemberVO = null;
         _loc3_ = 0;
         while(_loc3_ < members.length)
         {
            _loc2_ = members[_loc3_];
            if(_loc2_.playerId == param1)
            {
               members.splice(_loc3_,1);
            }
            _loc3_++;
         }
      }
      
      public function getLeveName() : String
      {
         return LevelModelManager.getIns().getLevelByID(this.dungeonId).name;
      }
      
      public function getLeveIcon() : String
      {
         return null;
      }
   }
}

