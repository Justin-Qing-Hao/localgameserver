package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E160701 extends MonsterEntity
   {
      
      private var rainDelay:Number;
      
      private var waterDelay:Number;
      
      private var rainName:String;
      
      private var waterName:String;
      
      public function E160701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.body.removeFluid();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(param1 == "skill2")
         {
            this.toSkill2();
         }
         else if(param1 == "skill4")
         {
            this.toSkill4();
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         if(this.rainDelay > 0)
         {
            this.rainDelay -= param1;
            if(this.rainDelay <= 0)
            {
               this.rainDelay = NaN;
               _loc3_ = GameObject.FindGameObjectByName(this.rainName);
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
            }
         }
         if(this.waterDelay > 0)
         {
            this.waterDelay -= param1;
            if(this.waterDelay <= 0)
            {
               this.waterDelay = NaN;
               _loc2_ = GameObject.FindGameObjectByName(this.waterName);
               if(_loc2_)
               {
                  _loc2_.TriggerIn(this.gameObject);
               }
            }
         }
      }
      
      private function toSkill2() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:Array = ["旋风1触发器","旋风2触发器","旋风3触发器","旋风4触发器"];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = GameObject.FindGameObjectByName(_loc1_[_loc3_]);
            if(_loc2_)
            {
               _loc2_.active = true;
               _loc2_.TriggerIn(this.gameObject);
            }
            _loc3_++;
         }
      }
      
      private function toSkill4() : void
      {
         var _loc1_:Object = this.getSkillByAc("skill4").custom;
         _loc1_ ||= {};
         this.rainName = _loc1_.rainName || "下雨触发器";
         this.waterName = _loc1_.waterName || "triggerMovewater";
         this.rainDelay = _loc1_.rainDelay || 1.1;
         this.waterDelay = _loc1_.waterDelay || 1.6;
      }
   }
}

