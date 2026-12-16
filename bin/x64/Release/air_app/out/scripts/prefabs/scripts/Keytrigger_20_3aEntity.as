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
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.GameData;
   import models.managers.ModelManager;
   import viewers.container.BattleMapBase;
   
   public class Keytrigger_20_3aEntity extends ComponentBase
   {
      
      public static var mc:MovieClip;
      
      private var _mc:MovieClip;
      
      private var cd:Number;
      
      private var ani:DragonBoneAnimator;
      
      private var removeBuffRange:Rectangle;
      
      private var removeBuffIds:Array;
      
      private var triggerPlayTime:Number;
      
      private var fireTime:Number;
      
      private var pos:Array;
      
      public function Keytrigger_20_3aEntity()
      {
         super();
      }
      
      public static function open(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < Keytrigger_20_3aEntity.mc.lables.length)
         {
            if(Keytrigger_20_3aEntity.mc.lables[_loc2_] == param1)
            {
               Keytrigger_20_3aEntity.mc.lables.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(Keytrigger_20_3aEntity.mc.lables.length == 1)
         {
            param1 = "all_" + param1 + "_open";
         }
         else if(Keytrigger_20_3aEntity.mc.lables.length == 0)
         {
            param1 += "_open";
         }
         Keytrigger_20_3aEntity.mc.gotoAndPlay(param1);
      }
      
      public static function show(param1:String) : void
      {
         var _loc4_:String = null;
         var _loc5_:AssetItem = null;
         var _loc6_:Class = null;
         var _loc2_:MovieClip = null;
         var _loc3_:TMXLayer = null;
         if(!Keytrigger_20_3aEntity.mc)
         {
            _loc4_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc4_ = AssetsURL.getMapURL(_loc4_) + ".swf";
            _loc5_ = AssetManager.getIns().getAsset(_loc4_);
            _loc6_ = _loc5_.getClass("mask1") as Class;
            _loc2_ = new _loc6_();
            _loc3_ = BattleMapBase.Ins.map.GetLayerByName("前景");
            _loc3_.addChild(_loc2_);
            Keytrigger_20_3aEntity.mc = _loc2_;
            Keytrigger_20_3aEntity.mc.lables = [];
         }
         Keytrigger_20_3aEntity.mc.lables.push(param1);
         if(Keytrigger_20_3aEntity.mc.lables.length == 2)
         {
            param1 += "_all";
         }
         Keytrigger_20_3aEntity.mc.gotoAndPlay(param1);
         if(GameData.isRelease == false && SimpleTextLog.Close == false)
         {
            Keytrigger_20_3aEntity.mc.alpha = 0.3;
         }
      }
      
      override public function Awake() : void
      {
         var _loc1_:String = null;
         var _loc4_:GameObject = null;
         var _loc6_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         super.Awake();
         Keytrigger_20_3aEntity.mc = null;
         var _loc3_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc3_)
         {
            _mc = new _loc3_();
            this.Display.addChild(_mc);
            _mc.mcMask.scaleX = 0;
         }
         this.gameObject.visible = false;
         GameFrame.juggler.delayCall(awake1,0.1);
         this.fireTime = 0;
         var _loc5_:Array = this.gameObject.objectVo.properties["triggerNames"].split(";");
         _loc6_ = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc6_];
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc2_ = _loc4_.getComponent(Animator) as DragonBoneAnimator;
               _loc2_.Play("idle");
            }
            _loc6_++;
         }
      }
      
      private function awake1() : void
      {
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = false;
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
         if(this.ani.armature.animation.lastAnimationName == "cd")
         {
            if(this.cd > 0)
            {
               this.cd -= param1;
               if(this.cd <= 0)
               {
                  KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = false;
                  this.ani.GodAndPlay("skill3",1);
                  trigger();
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
               ani.Play("idle");
            }
            _loc4_++;
         }
         Keytrigger_20_3aEntity.open("night_" + this.gameObject.objectVo.properties.night_label);
         awake1();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(!this.ani)
         {
            this.ani = GameObject(param1).getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         }
         if(this.ani.armature.animation.lastAnimationName == "idle" || this.ani.armature.animation.lastAnimationName == "skill1")
         {
            this.triggerPlayTime = 0;
            this.cd = this.gameObject.objectVo.properties.cd;
            this.ani.Play("skill2");
            Keytrigger_20_3aEntity.show("night_" + this.gameObject.objectVo.properties.night_label);
         }
      }
   }
}

