package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class UserData extends VoBasic
   {
      
      public static var MAX_STAGE:int = 25;
      
      private var nextLvdata:UserLevelData;
      
      public var currentStage:int;
      
      public var lasetStage:int;
      
      public var sound:Boolean;
      
      public var first:Boolean;
      
      public var LevelData:Vector.<UserLevelData>;
      
      public function UserData()
      {
         super();
      }
      
      public function NextStage() : void
      {
         this.LevelData[this.currentStage - 1].IsPass = true;
         nextLvdata = this.LevelData[this.currentStage];
         if(nextLvdata.NeedStar <= getTotalStar())
         {
            nextLvdata.SetIsOpen(true);
            this.currentStage++;
            if(this.currentStage >= MAX_STAGE)
            {
            }
         }
      }
      
      private function getTotalStar() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_:UserLevelData in LevelData)
         {
            _loc1_ += _loc2_.Star;
         }
         return _loc1_;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:int = 0;
         super.buildFromObject(param1);
         _loc2_ = 0;
         while(_loc2_ < this.LevelData.length)
         {
            this.LevelData[_loc2_].buildFromObject(param1.LevelData[_loc2_]);
            _loc2_++;
         }
      }
      
      public function Save() : void
      {
      }
      
      public function CanNextState() : Boolean
      {
         if(nextLvdata)
         {
            return nextLvdata.IsOpen;
         }
         return false;
      }
   }
}

