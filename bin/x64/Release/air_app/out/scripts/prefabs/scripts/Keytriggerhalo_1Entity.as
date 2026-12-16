package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.events.AnimationEvent;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.GameData;
   
   public class Keytriggerhalo_1Entity extends ComponentBase
   {
      
      private var _mc:MovieClip;
      
      private var isTurn:Boolean;
      
      private var control:HaloGame1ControlEntity;
      
      private var actions:Array;
      
      private var turnGa:GameObject;
      
      private var nextAc:String;
      
      private var _noSkill:Boolean;
      
      private var isRight:Boolean;
      
      public function Keytriggerhalo_1Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:TextField = null;
         super.Awake();
         if(GameData.isDebug)
         {
            _loc1_ = new TextField();
            _loc1_.selectable = false;
            _loc1_.text = this.gameObject.objectVo.name;
            this.Display.addChild(_loc1_);
         }
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         super.SendMessage(param1,param2);
         if(param1 == "onPressProgress")
         {
            onPressProgress(param2);
         }
      }
      
      public function onPressProgress(param1:Object) : void
      {
         if(param1 >= 1)
         {
            trigger();
         }
      }
      
      private function trigger() : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc2_:GameObject = null;
         var _loc1_:DragonBoneAnimator = null;
         if(isTurn)
         {
            SimpleTextLog.getIns().log2("isTurn",isTurn);
            return;
         }
         if(!control)
         {
            _loc3_ = this.gameObject.objectVo.properties["turnName"].split("|");
            _loc4_ = _loc3_[0];
            turnGa = GameObject.FindGameObjectByName(_loc4_);
            this.actions = _loc3_[1].split(",");
            _loc2_ = GameObject.FindGameObjectByName(_loc3_[2]);
            if(_loc2_)
            {
               control = _loc2_.getComponent(HaloGame1ControlEntity) as HaloGame1ControlEntity;
            }
         }
         SimpleTextLog.getIns().log2("control.State",control.State);
         if(control.State != 2 || control.currTurnGameObject == this.turnGa)
         {
            return;
         }
         this.isRight = control.Check(turnGa);
         control.Answer(isRight);
         control.SetState(3);
         if(isRight)
         {
            this.nextAc = this.actions[1];
         }
         else
         {
            this.nextAc = this.actions[2];
         }
         SimpleTextLog.getIns().log2("isRight",isRight,this.gameObject.objectVo.name);
         isTurn = true;
         if(turnGa)
         {
            _loc1_ = turnGa.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc1_)
            {
               _loc1_.Play(actions[0]);
               _loc1_.armature.addEventListener("complete",this.onAniComplete);
            }
         }
      }
      
      protected function onAniComplete(param1:AnimationEvent) : void
      {
         var _loc3_:CharEntity = null;
         var _loc4_:SkillConfigVO = null;
         param1.target.removeEventListener("complete",this.onAniComplete);
         var _loc2_:DragonBoneAnimator = turnGa.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc2_)
         {
            _loc2_.Play(nextAc);
            _loc2_.armature.addEventListener("complete",this.onAniComplete2);
            if(this.nextAc == this.actions[2] && this._noSkill == false)
            {
               _loc3_ = this.turnGa.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(control.skillId);
                  _loc3_.RelaseSkill(_loc4_,this.turnGa.Position.clone(),Vector2D.right);
               }
               this.control.OnReleaseSkill();
            }
            control.TurnNoSkill(this.isRight);
         }
      }
      
      protected function onAniComplete2(param1:AnimationEvent) : void
      {
         var _loc3_:DragonBoneAnimator = null;
         param1.target.removeEventListener("complete",this.onAniComplete2);
         var _loc2_:DragonBoneAnimator = turnGa.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc2_)
         {
            _loc2_.Play("turn_idle");
            _loc2_.armature.addEventListener("complete",this.onturn_idleComplete);
            _loc3_ = control.currTurnGameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc3_)
            {
               _loc3_.Play("turn_idle");
            }
         }
      }
      
      protected function onturn_idleComplete(param1:AnimationEvent) : void
      {
         param1.target.removeEventListener("complete",this.onturn_idleComplete);
         var _loc2_:DragonBoneAnimator = turnGa.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc2_)
         {
            _loc2_.Play("idle");
         }
         var _loc3_:DragonBoneAnimator = control.currTurnGameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc3_)
         {
            _loc3_.Play("idle");
         }
         SimpleTextLog.getIns().log2("this._noSkill=",this._noSkill,this.gameObject.objectVo.name);
         if(this._noSkill == false)
         {
            control.ReadyToNext();
         }
         this.isTurn = false;
         this._noSkill = false;
      }
      
      public function TurnNoSkill(param1:Boolean) : void
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc3_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         SimpleTextLog.getIns().log2("TurnNoSkill",this.gameObject.objectVo.name);
         this._noSkill = true;
         if(!control)
         {
            _loc4_ = this.gameObject.objectVo.properties["turnName"].split("|");
            _loc5_ = _loc4_[0];
            turnGa = GameObject.FindGameObjectByName(_loc5_);
            this.actions = _loc4_[1].split(",");
            _loc3_ = GameObject.FindGameObjectByName(_loc4_[2]);
            if(_loc3_)
            {
               control = _loc3_.getComponent(HaloGame1ControlEntity) as HaloGame1ControlEntity;
            }
         }
         if(param1)
         {
            this.nextAc = this.actions[1];
         }
         else
         {
            this.nextAc = this.actions[2];
         }
         isTurn = true;
         if(turnGa)
         {
            _loc2_ = turnGa.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc2_)
            {
               _loc2_.Play(this.nextAc);
               _loc2_.armature.addEventListener("complete",this.onAniComplete2);
            }
         }
      }
   }
}

