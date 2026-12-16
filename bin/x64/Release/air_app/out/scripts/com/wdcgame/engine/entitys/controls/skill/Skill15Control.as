package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill15Control extends SkillControl
   {
      
      public function Skill15Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:CharEntity = null;
         15;
         var _loc3_:int = 0;
         if(param1.body == this.rigidbody)
         {
            if(param1.otherGameObject.campId > 0)
            {
               if(param1.otherGameObject.campId == this.gameObject.parentGameObject.campId && this.skill.buffTo1Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo1Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     BuffManager.getIns().removeEntityBuffBySend(this.gameObject,_loc2_);
                     _loc3_++;
                  }
               }
               if(param1.otherGameObject.campId != this.gameObject.parentGameObject.campId && this.skill.buffTo2Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo2Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     BuffManager.getIns().removeEntityBuffBySend(this.gameObject,_loc2_);
                     _loc3_++;
                  }
               }
               this._parent.OnSensorEnterBySkill15(this.skill,param1.otherGameObject);
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc3_:int = 0;
         var _loc2_:CharEntity = null;
         super.OnSensorExit(param1);
         if(param1.body == this.rigidbody)
         {
            if(this.skill.removeEnter == false)
            {
               return;
            }
            _loc3_ = 0;
            if(param1.otherGameObject.campId > 0)
            {
               this.skill.buffId;
               if(param1.otherGameObject.campId == this.gameObject.parentGameObject.campId && this.skill.buffTo1Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo1Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     BuffManager.getIns().createBuffs(this.skill.buffTo1Ids[_loc3_],this.gameObject,_loc2_);
                     _loc3_++;
                  }
               }
               if(param1.otherGameObject.campId != this.gameObject.parentGameObject.campId && this.skill.buffTo2Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo2Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     BuffManager.getIns().createBuffs(this.skill.buffTo2Ids[_loc3_],this.gameObject,_loc2_);
                     _loc3_++;
                  }
               }
               this._parent.OnSensorExitBySkill15(this.skill,param1.otherGameObject);
            }
         }
      }
      
      override protected function Destroy1() : void
      {
         if(this.skill.removeEnter)
         {
            BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
         }
         super.Destroy1();
      }
      
      override protected function DestroyOnAnimationComplete() : void
      {
         super.DestroyOnAnimationComplete();
      }
   }
}

