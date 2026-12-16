package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.wdcgame.utils.MathUtils;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.ModelManager;
   
   public class Keytrigger_team108Entity extends ComponentBase
   {
      
      private var _mc:MovieClip;
      
      private var cd:Number;
      
      private var ani:DragonBoneAnimator;
      
      private var removeBuffRange:Rectangle;
      
      private var removeBuffIds:Array;
      
      private var triggerPlayTime:Number;
      
      private var fireTime:Number;
      
      public function Keytrigger_team108Entity()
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
         this.removeBuffIds = String(this.gameObject.objectVo.properties.removeBuffIds).split(";");
         this.removeBuffRange = MathUtils.fromStringToRectange(this.gameObject.objectVo.properties.removeBuffRange);
         this.gameObject.visible = false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         super.doInAdvance(param1);
         if(!this.ani)
         {
            return;
         }
         if(triggerPlayTime > 0)
         {
            this.triggerPlayTime -= param1;
            if(this.triggerPlayTime <= 0)
            {
               if(this.ani.armature.animation.lastAnimationName == "idle2")
               {
                  this.ani.Play("skill2");
               }
            }
         }
         if(this.ani.armature.animation.lastAnimationName == "idle2")
         {
            fireTime += param1;
            if(fireTime >= 1)
            {
               fireTime -= 1;
               _loc4_ = GameFrame.battleModelManager.levelInfo.users;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_[_loc6_]);
                  if(_loc2_ && !_loc2_.isDie)
                  {
                     _loc3_ = this.removeBuffRange.contains(_loc2_.Position.x,_loc2_.Position.y);
                     if(_loc3_)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < this.removeBuffIds.length)
                        {
                           _loc5_++;
                        }
                        BuffManager.getIns().removeEntityBuffByBuffId(_loc2_.getComponent(CharEntity) as CharEntity,this.removeBuffIds);
                     }
                  }
                  _loc6_++;
               }
            }
         }
         if(this.ani.armature.animation.lastAnimationName == "idle3")
         {
            if(this.cd > 0)
            {
               this.cd -= param1;
               if(this.cd <= 0)
               {
                  KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = true;
                  this.ani.GodAndPlay("idle",1);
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
         var _loc2_:GameObject = null;
         var _loc4_:int = 0;
         if(deleted || this.cd > 0)
         {
            return;
         }
         this.cd = this.gameObject.objectVo.properties.cd;
         this.triggerPlayTime = this.gameObject.objectVo.properties.triggerPlayTime;
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = false;
         this.fireTime = 0;
         var _loc3_:Array = this.gameObject.objectVo.properties["triggerNames"].split(";");
         _loc4_ = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               ani = _loc2_.getComponent(Animator) as DragonBoneAnimator;
               ani.GodAndPlay("skill1",0);
            }
            _loc4_++;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(!this.ani)
         {
            this.ani = GameObject(param1).getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         }
         if(this.ani.armature.animation.lastAnimationName == "skill1" || this.ani.armature.animation.lastAnimationName == "idle2")
         {
            this.triggerPlayTime = 0;
            this.cd = this.gameObject.objectVo.properties.cd;
            this.ani.Play("skill2");
         }
      }
   }
}

