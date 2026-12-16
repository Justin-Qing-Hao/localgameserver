package models.vo
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffVO;
   import flash.display.MovieClip;
   import prefabs.scripts.ManEntity;
   
   public class EnvTimeBuff implements IAnimatable
   {
      
      public var growTime:Number = 0;
      
      public var growTotalTime:Number;
      
      public var buffVo:BuffVO;
      
      public var gameObject:GameObject;
      
      public var icon:MovieClip;
      
      public var buffId:Number;
      
      private var char:ManEntity;
      
      private var isUseTime:Boolean;
      
      private var maxPower:int;
      
      private var isUsecamp2:Boolean;
      
      private var subTimeByBuff:Boolean;
      
      public function EnvTimeBuff(param1:GameObject, param2:Number, param3:Boolean, param4:int, param5:Boolean, param6:Boolean = true)
      {
         super();
         this.subTimeByBuff = param6;
         this.isUsecamp2 = param5;
         this.maxPower = param4;
         this.isUseTime = param3;
         this.gameObject = param1;
         this.growTotalTime = param2;
         char = param1.getComponent(ManEntity) as ManEntity;
      }
      
      public function subtract(param1:Number) : void
      {
         if(buffVo)
         {
            buffVo.totalTime -= param1;
         }
         else
         {
            growTime -= param1;
            if(growTime < 0)
            {
               growTime = 0;
            }
            if(this.isUsecamp2 && this.maxPower > 0)
            {
               UserVO(this.char.userVo).hurtPowerNum = UserVO(this.char.userVo).hurtPowerNum - param1;
               if(UserVO(this.char.userVo).hurtPowerNum < 0)
               {
                  UserVO(this.char.userVo).hurtPowerNum = 0;
               }
            }
         }
      }
      
      public function getTimePer() : Number
      {
         var _loc1_:Number = NaN;
         if(buffVo)
         {
            return (buffVo.config.totalTime - buffVo.currentTime) / buffVo.config.totalTime;
         }
         if(this.isUseTime)
         {
            return growTime / growTotalTime;
         }
         if(this.maxPower > 0)
         {
            _loc1_ = growTime / maxPower;
            if(_loc1_ > 1)
            {
               _loc1_ = 1;
            }
            if(this.isUsecamp2 && this.maxPower > 0 && _loc1_ >= 1)
            {
               growTime = 0;
            }
            return _loc1_;
         }
         return 0;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(!buffVo)
         {
            if(this.isUseTime)
            {
               growTime += param1;
               if(growTime >= growTotalTime)
               {
                  growTime = growTotalTime;
               }
               if(growTime < 0)
               {
                  growTime = 0;
               }
            }
            else if(this.maxPower > 0)
            {
               growTime = UserVO(this.char.userVo).getPower(this.isUsecamp2);
            }
         }
      }
   }
}

