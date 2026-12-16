package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.ModelManager;
   
   public class Keytrigger22_2Entity extends ComponentBase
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
      
      private var triggerNames:Array;
      
      private var open:Boolean;
      
      public function Keytrigger22_2Entity()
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
         triggerNames = this.gameObject.objectVo.properties["activeNames"].split(";");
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
               EventManager.emit("Keytrigger22_2Entity_trigger",this);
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
         while(_loc3_ < triggerNames.length)
         {
            _loc1_ = triggerNames[_loc3_];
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
         while(_loc4_ < triggerNames.length)
         {
            _loc1_ = triggerNames[_loc4_];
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
         while(_loc4_ < triggerNames.length)
         {
            _loc1_ = triggerNames[_loc4_];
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
         var _loc3_:GameObject = null;
         var _loc4_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         if(deleted || this.cd > 0)
         {
            return;
         }
         this.enabled(false);
         _loc4_ = 0;
         _loc4_ = 0;
         while(_loc4_ < triggerNames.length)
         {
            _loc1_ = triggerNames[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc3_.active = true;
               _loc3_.alpha = 1;
               _loc2_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play("idle1");
               }
            }
            _loc4_++;
         }
         this.cd = cds[0];
         this.open = true;
      }
   }
}

