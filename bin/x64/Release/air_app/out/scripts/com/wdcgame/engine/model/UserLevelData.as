package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class UserLevelData extends VoBasic
   {
      
      public var Star:int;
      
      public var NeedStar:int;
      
      public var IsPass:Boolean;
      
      public var IsOpen:Boolean;
      
      private var Id:int;
      
      public function UserLevelData(param1:int, param2:int, param3:int, param4:Boolean, param5:Boolean)
      {
         super();
         this.Id = param1;
         this.Star = param2;
         this.NeedStar = param3;
         this.IsPass = param4;
         this.IsOpen = param5;
      }
      
      public function SetIsOpen(param1:Boolean) : void
      {
         this.IsOpen = param1;
      }
      
      public function UpdateStar(param1:int) : void
      {
         if(this.Star < param1)
         {
            this.Star = param1;
         }
      }
   }
}

