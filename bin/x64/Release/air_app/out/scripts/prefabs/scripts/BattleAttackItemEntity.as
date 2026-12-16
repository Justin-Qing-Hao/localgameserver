package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import prefabs.controls.DamageControl;
   
   public class BattleAttackItemEntity extends CharEntity
   {
      
      private var obj:ObjectVO;
      
      private var _cd:Number = 0;
      
      private var _nowCd:Number = 0;
      
      private var currSkillIndex:int;
      
      private var currCd:Number;
      
      public function BattleAttackItemEntity(param1:ObjectVO, param2:Boolean, param3:ManConfigVO, param4:ManResourceVO, param5:Boolean, param6:Boolean, param7:int)
      {
         super(param2,param3,param4,param5,param6,param7);
         this.obj = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _cd = this.obj.properties["skillCd"];
         if(isNaN(_cd))
         {
            _cd = 1;
         }
         if(this.obj.properties.hasOwnProperty("autoTrigger"))
         {
            if(this.obj.properties["autoTrigger"])
            {
               this.gameObject.TriggerIn(this.gameObject);
            }
         }
      }
      
      private function ttt() : void
      {
         TestAction("skill1",false);
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = null;
         if(this.obj.properties.hasOwnProperty("skillId"))
         {
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(this.obj.properties["skillId"]);
         }
         else if(this.obj.properties.hasOwnProperty("skillIds"))
         {
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(this.userVo.getTakeSkillByAc("skill" + this.currSkillIndex).skid);
         }
         if(!_loc2_)
         {
            return null;
         }
         _loc2_.level = 1;
         return _loc2_;
      }
      
      override protected function getDamageControl(param1:SkillParam) : Class
      {
         return DamageControl;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(isinTrigger)
         {
            _nowCd += param1;
            if(_nowCd >= _cd)
            {
               _nowCd -= _cd;
               ToAttack("skill1");
               if(!getSkillConfigVo("skill1"))
               {
                  this.ToPlay("skill1");
               }
               if(obj.properties.hasOwnProperty("afterTriggerToOut"))
               {
                  this.TriggerOut(null);
               }
            }
         }
         if(this.currCd > 0)
         {
            this.currCd -= param1;
            if(this.currCd <= 0)
            {
               StartAttack("skill" + this.currSkillIndex,this.currSkillIndex);
            }
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         Debug.Log(" ",param1.name);
      }
      
      override public function TriggerOut(param1:Object) : void
      {
         super.TriggerOut(param1);
         Debug.Log("TriggerOut=",param1 && param1.name);
      }
      
      public function DelayToAttack(param1:Number) : void
      {
         GameFrame.juggler.delayCall(this.ToAttack,param1,"skill1");
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         var _loc1_:Array = null;
         if(obj.properties.hasOwnProperty("skill1AcNext") && CurrentState == "skill1")
         {
            _loc1_ = obj.properties.skill1AcNext.split(",");
            this.ToPlay(_loc1_[0]);
            return;
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      public function StartAttack(param1:String, param2:int) : void
      {
         var _loc3_:Array = null;
         this.currSkillIndex = param2;
         ToAttack(param1);
         if(this.obj.properties.hasOwnProperty("skillCds"))
         {
            _loc3_ = this.obj.properties.skillCds.split(";");
            this.currCd = _loc3_[param2 - 1];
         }
      }
   }
}

