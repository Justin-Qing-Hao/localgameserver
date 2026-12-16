package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import prefabs.scripts.MonsterEntity;
   
   public class E970132 extends MonsterEntity
   {
      
      private var _currXiChar:CharEntity;
      
      public function E970132(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         SimpleTextLog.getIns().log("event=",param1.frameLabel);
         if(param1.frameLabel != "skill_xiying")
         {
            if(param1.frameLabel == "skill_damage")
            {
               if(this._currXiChar && this._currXiChar.isDie == false)
               {
                  this._currXiChar.canManual = true;
                  _loc3_ = this.manConfig.custom;
                  if(_loc3_ && _loc3_.hasOwnProperty("damageBuffId"))
                  {
                     _loc4_ = int(_loc3_.damageBuffId);
                     BuffManager.getIns().createBuffs(_loc4_,this,this._currXiChar);
                  }
                  _loc2_ = 0;
                  if(_loc3_ && _loc3_.hasOwnProperty("batiBuffId"))
                  {
                     _loc2_ = int(_loc3_.batiBuffId);
                  }
                  if(_loc2_ > 0)
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(this._currXiChar,[_loc2_]);
                  }
               }
            }
            else if(param1.frameLabel == "monster_dead")
            {
               this.gameObject.visible = false;
               this.userVo.updateHP(-this.userVo.allhpMax,false,"byself");
            }
         }
      }
      
      override public function isWudi() : Boolean
      {
         if(CurrentState == "skill1")
         {
            return true;
         }
         return super.isWudi();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      public function SetQiuJian(param1:CharEntity) : void
      {
         _currXiChar = param1;
         var _loc2_:int = 0;
         var _loc3_:Object = this.manConfig.custom;
         if(_loc3_ && _loc3_.hasOwnProperty("batiBuffId"))
         {
            _loc2_ = int(_loc3_.batiBuffId);
         }
         if(_loc2_ > 0)
         {
            BuffManager.getIns().createBuffs(_loc2_,this,_currXiChar);
         }
         _currXiChar.body.enableGrav(false);
         _currXiChar.body.allowMove(false);
      }
      
      override public function GoToDie() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         if(this._currXiChar)
         {
            this._currXiChar.canManual = true;
            if(_currXiChar.body)
            {
               _currXiChar.body.enableGrav(true);
               _currXiChar.body.allowMove(true);
            }
            _loc1_ = 0;
            _loc2_ = this.manConfig.custom;
            if(_loc2_ && _loc2_.hasOwnProperty("batiBuffId"))
            {
               _loc1_ = int(_loc2_.batiBuffId);
            }
            if(_loc1_ > 0)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this._currXiChar,[_loc1_]);
            }
         }
         super.GoToDie();
      }
   }
}

