package com.ywxgame.models.vo.union
{
   import com.wdcgame.utils.VoBasic;
   import models.managers.DateModelManager;
   
   public class UnionListVo extends VoBasic
   {
      
      public var id:String;
      
      public var leaderName:String;
      
      public var leaderId:Number;
      
      public var name:String;
      
      public var rank:int;
      
      public var level:int;
      
      public var exp:int;
      
      public var userNum:int;
      
      public var numMax:int;
      
      public var camp:int;
      
      public var introduce:String = "这个盟主有点懒";
      
      public var introduceNum:int = 0;
      
      public var password:int = 0;
      
      public var rolePower:int = 0;
      
      public var roleLevel:int = 0;
      
      public var autoAdd:int = 0;
      
      public var vitality:int;
      
      public var recommendTime:Number = 0;
      
      public function UnionListVo()
      {
         super();
      }
      
      public function get campName() : String
      {
         var _loc1_:Array = ["无","青龙","白虎","朱雀","玄武"];
         return _loc1_[camp];
      }
      
      public function setIntroduce(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         introduceNum = 1;
         if(param1 != "")
         {
            introduce = "";
            _loc2_ = 10;
            _loc3_ = Math.ceil(param1.length / _loc2_);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               introduce += param1.substr(_loc4_ * _loc2_,_loc2_) + "\n";
               _loc4_++;
            }
         }
      }
      
      public function getRecommendTime(param1:int) : String
      {
         var _loc2_:String = "";
         if(param1 == 1)
         {
            _loc2_ = DateModelManager.getIns().getRemainDayAndTimeOther(recommendTime);
         }
         else
         {
            _loc2_ = "截止时间：" + DateModelManager.getIns().getFullDateTimeHz(recommendTime);
         }
         return _loc2_;
      }
   }
}

