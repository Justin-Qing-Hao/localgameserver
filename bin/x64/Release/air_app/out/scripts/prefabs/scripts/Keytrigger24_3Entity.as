package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.wdcgame.prefabs.scripts.PlatformEntity;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.ModelManager;
   
   public class Keytrigger24_3Entity extends ComponentBase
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
      
      private var _delayTime:Number;
      
      private var cds:Array = [];
      
      private var activeNames:Array;
      
      private var triggerNames:Array;
      
      private var open:Boolean;
      
      public function Keytrigger24_3Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         super.Awake();
         var _loc1_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc1_)
         {
            _mc = new _loc1_();
            this.Display.addChild(_mc);
            if(this.gameObject.objectVo.properties.barOffset)
            {
               _loc3_ = this.gameObject.objectVo.properties.barOffset.split(";");
               _mc.x += int(_loc3_[0]);
               _mc.y += int(_loc3_[1]);
            }
            _mc.mcMask.scaleX = 0;
         }
         if(this.gameObject.objectVo.properties.hasOwnProperty("cds"))
         {
            this.cds = this.gameObject.objectVo.properties.cds.split(";") || [];
         }
         _loc2_ = 0;
         while(_loc2_ < cds.length)
         {
            cds[_loc2_] = parseFloat(cds[_loc2_]);
            _loc2_++;
         }
         activeNames = this.gameObject.objectVo.properties["activeNames"].split(";");
         triggerNames = this.gameObject.objectVo.properties["triggerNames"].split(";");
      }
      
      private function enabled(param1:Boolean) : void
      {
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_delayTime > 0)
         {
            _delayTime -= param1;
            if(_delayTime <= 0)
            {
               this.toEnable();
            }
         }
         if(this.cd > 0)
         {
            this.cd -= param1;
            if(this.cd <= 0)
            {
               this.enabled(true);
            }
         }
      }
      
      private function toEnable() : void
      {
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:int = 0;
         this.enabled(true);
         _loc3_ = 0;
         while(_loc3_ < activeNames.length)
         {
            _loc1_ = activeNames[_loc3_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               _loc2_.active = false;
            }
            _loc3_++;
         }
      }
      
      public function Next() : void
      {
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < activeNames.length)
         {
            _loc1_ = activeNames[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play("idle1");
               }
            }
            _loc4_++;
         }
      }
      
      public function ReSet() : void
      {
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         _delayTime = cds[1];
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < activeNames.length)
         {
            _loc1_ = activeNames[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_ && this.open)
            {
               _loc2_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play("idle2");
               }
            }
            _loc4_++;
         }
         this.open = false;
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
         var _loc4_:GameObject = null;
         var _loc5_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         _loc5_ = 0;
         var _loc3_:PlatformEntity = null;
         if(deleted || this.cd > 0)
         {
            return;
         }
         this.enabled(false);
         _loc5_ = 0;
         _loc5_ = 0;
         while(_loc5_ < activeNames.length)
         {
            _loc1_ = activeNames[_loc5_];
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc4_.active = true;
               _loc4_.alpha = 1;
               _loc2_ = _loc4_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  if(_loc2_.armature.animation.lastAnimationName == "idle")
                  {
                     _loc2_.Play("idle1");
                  }
                  else if(_loc2_.armature.animation.lastAnimationName == "idle1")
                  {
                     _loc2_.Play("idle2");
                  }
                  else if(_loc2_.armature.animation.lastAnimationName == "idle2")
                  {
                     _loc2_.Play("idle1");
                  }
               }
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < triggerNames.length)
         {
            _loc1_ = triggerNames[_loc5_];
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc3_ = _loc4_.getComponent(PlatformEntity) as PlatformEntity;
               if(_loc3_)
               {
                  _loc3_.switchOnOff();
               }
            }
            _loc5_++;
         }
         this.cd = cds[0];
         this.open = true;
      }
   }
}

