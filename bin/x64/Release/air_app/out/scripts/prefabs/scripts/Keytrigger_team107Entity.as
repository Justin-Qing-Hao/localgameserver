package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import dragonBones.Bone;
   import flash.display.MovieClip;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import viewers.entitys.enemys.E970161;
   
   public class Keytrigger_team107Entity extends ComponentBase
   {
      
      private var _mc:MovieClip;
      
      private var cd:Number;
      
      private var ani:MovieClipAnimator;
      
      public function Keytrigger_team107Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc1_)
         {
            _mc = new _loc1_();
            this.Display.addChild(_mc);
            _mc.mcMask.scaleX = 0;
         }
         this.gameObject.visible = false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.ani)
         {
            if(this.ani.currentAnimationName == "skill1" && this.ani.isComplete)
            {
               this.ani.GodAndPlay("idle2",1);
            }
         }
         if(this.cd > 0)
         {
            this.cd -= param1;
            if(this.cd <= 0)
            {
               if(this.ani)
               {
                  if(this.ani.currentAnimationName == "idle2")
                  {
                     this.ani.Play("idle");
                     KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = true;
                  }
               }
            }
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
         if(param1 > 0)
         {
            this.gameObject.visible = true;
         }
         else
         {
            this.gameObject.visible = false;
         }
         if(param1 >= 1)
         {
            trigger();
         }
         _mc.mcMask.scaleX = Number(param1);
      }
      
      private function trigger() : void
      {
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc5_:int = 0;
         if(deleted || this.cd > 0)
         {
            return;
         }
         this.cd = this.gameObject.objectVo.properties.cd;
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = false;
         var _loc4_:Array = this.gameObject.objectVo.properties["triggerNames"].split(";");
         _loc5_ = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               ani = _loc3_.getComponent(Animator) as MovieClipAnimator;
               ani.GodAndPlay("skill1",0);
            }
            _loc5_++;
         }
         var _loc2_:Number = Number(this.gameObject.objectVo.properties.delayHide || 0);
         if(_loc2_ > 0)
         {
            GameFrame.juggler.delayCall(this.hideBoss,_loc2_);
         }
         else
         {
            this.hideBoss();
         }
      }
      
      private function hideBoss() : void
      {
         var _loc6_:Vector.<CharEntity> = undefined;
         var _loc8_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:E970161 = null;
         var _loc9_:DragonBoneAnimator = null;
         var _loc4_:Bone = null;
         var _loc7_:int = int(this.gameObject.objectVo.properties.mid || 0);
         var _loc10_:String = this.gameObject.objectVo.properties.hideBone;
         var _loc5_:int = int(this.gameObject.objectVo.properties.damage || 0);
         var _loc2_:int = int(this.gameObject.objectVo.properties.dmgRate || 0);
         if(_loc7_ > 0)
         {
            _loc6_ = GameFrame.battleModelManager.getEntitysByCharId(_loc7_);
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc1_ = _loc6_[_loc8_].gameObject;
               _loc3_ = _loc1_.getComponent(CharEntity) as E970161;
               _loc9_ = _loc1_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc9_)
               {
                  _loc4_ = _loc9_.armature.getBone(_loc10_);
                  if(_loc4_)
                  {
                     _loc4_.visible = false;
                     if(_loc3_)
                     {
                        _loc3_.visibleFalseBone(_loc4_);
                     }
                  }
               }
               if(_loc3_)
               {
                  _loc3_.userVo.updateHP(_loc5_,false,"team107");
                  CommandModelManager.showAddHpNumber(_loc3_,_loc5_,null);
                  _loc3_.updateDagRate(_loc2_);
               }
               _loc8_++;
            }
         }
      }
   }
}

