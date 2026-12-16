package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.ModelManager;
   import viewers.container.BattleMapBase;
   
   public class Keytrigger21_2bEntity extends ComponentBase
   {
      
      public static var mc:MovieClip;
      
      private var _mc:MovieClip;
      
      private var cd:Number = 0;
      
      private var removeBuffRange:Rectangle;
      
      private var removeBuffIds:Array;
      
      private var triggerPlayTime:Number;
      
      private var pos:Array;
      
      private var jiguanAni:DragonBoneAnimator;
      
      private var switchGameObjects:Array = [];
      
      private var currRangeGa:GameObject;
      
      public function Keytrigger21_2bEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         super.Awake();
         Keytrigger_20_3aEntity.mc = null;
         var _loc1_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc1_)
         {
            _mc = new _loc1_();
            this.Display.addChild(_mc);
            if(this.gameObject.objectVo.properties.barOffset)
            {
               _loc4_ = this.gameObject.objectVo.properties.barOffset.split(";");
               _mc.x += int(_loc4_[0]);
               _mc.y += int(_loc4_[1]);
            }
            _mc.mcMask.scaleX = 0;
         }
         this.gameObject.visible = false;
         var _loc2_:Array = this.gameObject.objectVo.properties["switchNames"].split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            this.switchGameObjects.push(GameObject.FindGameObjectByName(_loc2_[_loc3_]));
            _loc3_++;
         }
         checkJiguan();
      }
      
      private function checkJiguan() : void
      {
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc5_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         var _loc4_:Array = this.gameObject.objectVo.properties["triggerNames"].split(";");
         _loc5_ = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(Animator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play("idle");
                  this.jiguanAni = _loc2_;
               }
            }
            _loc5_++;
         }
      }
      
      private function enabled(param1:Boolean) : void
      {
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!this.jiguanAni)
         {
            checkJiguan();
            return;
         }
         if(this.cd > 0)
         {
            this.cd -= param1;
            if(this.cd <= 0)
            {
               enabled(true);
            }
         }
      }
      
      public function bossSetCd() : void
      {
         var _loc1_:Number = Number(this.gameObject.objectVo.properties["bossSetCd"]);
         this.cd = Math.max(_loc1_,this.cd);
         this.enabled(false);
         this.currRangeGa = this.switchGameObjects[0];
         this.currRangeGa.active = false;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[0]).visible = false;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[1]).visible = true;
         GameFrame.juggler.delayCall(this.showRangeGa,0.2);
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
         if(deleted || this.cd > 0)
         {
            return;
         }
         this.enabled(false);
         if(this.jiguanAni.armature.animation.lastAnimationName == "idle1")
         {
            this.jiguanAni.Play("idle1_idle2");
         }
         if(this.jiguanAni.armature.animation.lastAnimationName == "idle2")
         {
            this.jiguanAni.Play("idle2_idle1");
         }
         this.cd = this.gameObject.objectVo.properties.cd;
         var _loc1_:GameObject = this.switchGameObjects.shift();
         _loc1_.active = false;
         BattleMapBase.Ins.map.GetLayerByName(_loc1_.objectVo.properties.showLayers.split(";")[0]).visible = false;
         this.switchGameObjects.push(_loc1_);
         _loc1_ = this.switchGameObjects[0];
         _loc1_.active = true;
         BattleMapBase.Ins.map.GetLayerByName(_loc1_.objectVo.properties.showLayers.split(";")[0]).visible = true;
         var _loc2_:int = int(this.gameObject.objectVo.properties.mid || 0);
      }
      
      private function showRangeGa() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Array = this.currRangeGa.objectVo.properties.replaceBuffIds.split(";");
         var _loc1_:BuffTriggerEntity = this.currRangeGa.getComponent(BuffTriggerEntity) as BuffTriggerEntity;
         _loc1_.reSetRangeBuffIds(_loc2_);
         this.currRangeGa.active = true;
         GameFrame.juggler.delayCall(this.hideRangeGa1,this.currRangeGa.objectVo.properties.replaceTime - 0.2);
         GameFrame.juggler.delayCall(this.hideRangeGa2,this.currRangeGa.objectVo.properties.replaceTime);
      }
      
      private function hideRangeGa1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         this.currRangeGa.active = false;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[0]).visible = true;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[1]).visible = false;
      }
      
      private function hideRangeGa2() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Array = this.currRangeGa.objectVo.properties.rangeBuffIds.split(";");
         var _loc1_:BuffTriggerEntity = this.currRangeGa.getComponent(BuffTriggerEntity) as BuffTriggerEntity;
         _loc1_.reSetRangeBuffIds(_loc2_);
         this.currRangeGa.active = true;
      }
   }
}

