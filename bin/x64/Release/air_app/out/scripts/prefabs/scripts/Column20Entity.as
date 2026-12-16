package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.StringUtil;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import viewers.container.BattleMapBase;
   
   public class Column20Entity extends ComponentBase
   {
      
      private var animator:MovieClipAnimator;
      
      private var _mc:MovieClip;
      
      private var _objectVo:Object;
      
      private var _playhit:Boolean;
      
      private var _hitNum:int = 0;
      
      private var _whoCanDestory:Array;
      
      public function Column20Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:Point = null;
         var _loc2_:int = 0;
         super.Awake();
         this.animator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         this.animator.active = false;
         this.animator.Display.visible = false;
         _mc = McClip(this.animator.getClip("idle")).display;
         this.gameObject.RemoveComponent(this.animator);
         this.Display.addChild(_mc);
         _mc.gotoAndStop(1);
         _mc.mc.mc1.visible = false;
         _mc.mc.mc2.visible = false;
         showHurt(1);
         this._objectVo = this.gameObject.objectVo;
         if(this._objectVo.properties.hasOwnProperty("hitEffOffset"))
         {
            _loc1_ = StringUtil.stringToPoint(this._objectVo.properties.hitEffOffset);
            this._objectVo.properties.hitEffOffset = _loc1_;
         }
         else
         {
            this._objectVo.properties.hitEffOffset = new Point();
         }
         _whoCanDestory = String(this._objectVo.properties["whoCanDestroy"]).split(";");
         _loc2_ = 0;
         while(_loc2_ < _whoCanDestory.length)
         {
            _whoCanDestory[_loc2_] = int(_whoCanDestory[_loc2_]);
            _loc2_++;
         }
      }
      
      private function showHurt(param1:int) : void
      {
         _mc.mc.mc1.gotoAndStop(param1);
         _mc.mc.mc2.gotoAndStop(param1);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.tags.indexOf("magicWeapon") > -1)
         {
            return;
         }
         var _loc2_:EntityBase = param1.otherGameObject.parentGameObject.getComponent(EntityBase) as EntityBase;
         if(_loc2_ && _whoCanDestory.indexOf(_loc2_.userVo.charId) > -1)
         {
            OnHurt(0);
         }
      }
      
      override public function OnHurt(param1:int) : void
      {
         if(this._objectVo.properties.hitNum > 0)
         {
            onHit();
         }
      }
      
      private function onHit() : void
      {
         this._objectVo.properties.hitNum--;
         this._hitNum++;
         if(this._objectVo.properties.hitNum < 0)
         {
            this._objectVo.properties.hitNum = 0;
         }
         if(this._objectVo.properties.hitNum == 0)
         {
            hurtOver();
            _playhit = false;
         }
         this._mc.gotoAndPlay("idle" + this._hitNum);
         showHurt(this._hitNum);
         _mc.mc.mc1.visible = true;
         _mc.mc.mc2.visible = true;
      }
      
      private function hurtOver() : void
      {
         var _loc1_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         _loc1_.active = false;
         if(this._objectVo.properties["afterDeadTriggerNames"])
         {
            trigger();
         }
         if(this._objectVo.properties["afterDeadActiveNames"])
         {
            activeNames();
         }
         if(this._objectVo.properties["afterDeadDestoryTriggerNames"])
         {
            triggerDestroy();
         }
         if(this._objectVo.properties["afterDeadDestoryMapLayerNames"])
         {
            mapLayerDestroy();
         }
      }
      
      private function activeNames() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadActiveNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(!_loc2_)
            {
               throw new Error(_loc1_);
            }
            _loc2_.active = true;
            _loc4_++;
         }
      }
      
      private function mapLayerDestroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:TMXLayer = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadDestoryMapLayerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_ != "")
            {
               _loc2_ = BattleMapBase.Ins.map.GetLayerByName(_loc1_);
               if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
            _loc4_++;
         }
      }
      
      private function triggerDestroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadDestoryTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_ != "")
            {
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               _loc2_.Destroy();
            }
            _loc4_++;
         }
      }
      
      private function trigger() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(!_loc2_)
            {
               throw new Error(_loc1_);
            }
            _loc2_.TriggerIn(this.gameObject);
            _loc4_++;
         }
      }
   }
}

