package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public class ChangeGroundMoveItemEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var ani:MovieClipAnimator;
      
      private var rigidbody:RigidBody;
      
      private var _manres:ManResourceVO;
      
      private var whoTriggerTags:Array;
      
      private var _isEntering:Boolean;
      
      private var _enterTime:Number;
      
      private var stayTimes:Array;
      
      private var _enters:Array = [];
      
      private var _isTriggering:Boolean;
      
      private var mc:MovieClip;
      
      private var pgameobject:GameObject;
      
      private var currentFrameLabel:String;
      
      private var isTrigger:Boolean;
      
      public function ChangeGroundMoveItemEntity(param1:ObjectVO = null, param2:GameObject = null, param3:MovieClip = null)
      {
         pgameobject = param2;
         this.mc = param3;
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.rigidbody = this.gameObject.getComponent(RigidBody) as RigidBody;
         this.whoTriggerTags = String(this.objectVo.properties.whoTriggerTag).split(";");
         stayTimes = this.objectVo.properties.stayTimes.split(";");
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Rectangle = null;
         var _loc4_:Vector2D = null;
         super.doInAdvance(param1);
         if(_isEntering)
         {
            _enterTime += param1;
            if(stayTimes.length > 0 && _enterTime >= stayTimes[0])
            {
               this.toTrigger();
            }
         }
         else
         {
            _enterTime = 0;
         }
         if(this._isTriggering)
         {
            _loc3_ = int(this.mc.mc_body.width);
            _loc5_ = int(this.mc.mc_body.height);
            _loc2_ = new Rectangle(-_loc3_ / 2,-_loc5_ / 2,_loc3_,_loc5_);
            rigidbody.setSize(_loc2_);
            _loc4_ = this.pgameobject.Position.clone();
            _loc4_.x = _loc4_.x + mc.mc_body.x;
            _loc4_.y += mc.mc_body.y;
            this.rigidbody.position = _loc4_;
            if(mc.currentFrameLabel != null && currentFrameLabel != mc.currentFrameLabel)
            {
               _enterTime = 0;
               this._isTriggering = false;
            }
         }
         if(mc.currentFrameLabel == "openDoor")
         {
            this.trigger();
         }
      }
      
      private function toTrigger() : void
      {
         if(this._isTriggering)
         {
            return;
         }
         this._isTriggering = true;
         this.stayTimes.shift();
         this.mc.play();
         currentFrameLabel = this.mc.currentFrameLabel;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc2_:GameObject = null;
         super.OnCollisionEnter(param1);
         if(param1.body == this.rigidbody)
         {
            if(param1.normal.y != -1)
            {
               return;
            }
            _loc6_ = 0;
            _loc3_ = false;
            _loc5_ = 0;
            while(_loc5_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc5_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc5_++;
            }
            if(_loc3_)
            {
               whoEnter(param1.otherGameObject);
               _enters.push(param1.otherGameObject);
               if(this.objectVo.properties.hasOwnProperty("allIn"))
               {
                  if(this.objectVo.properties["allIn"])
                  {
                     _loc4_ = GameFrame.battleModelManager.levelInfo.users;
                     _loc6_ = 0;
                     while(_loc6_ < _loc4_.length)
                     {
                        if(!(!_loc4_[_loc6_] || _loc4_[_loc6_].isNotJoinBattle))
                        {
                           _loc2_ = GameFrame.battleModelManager.getEntityByUservoId(_loc4_[_loc6_].Id);
                           if(_loc2_ && _enters.indexOf(_loc2_) < 0)
                           {
                              return;
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
               onEnter();
            }
         }
      }
      
      private function onEnter() : void
      {
         _isEntering = true;
      }
      
      private function whoEnter(param1:GameObject) : void
      {
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:String = null;
         var _loc5_:GameObject = null;
         super.OnCollisionExit(param1);
         if(param1.body == this.rigidbody)
         {
            _loc3_ = false;
            _loc7_ = 0;
            while(_loc7_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc7_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc7_++;
            }
            if(_loc3_)
            {
               _loc4_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc4_,1);
               whoExit(param1.otherGameObject);
               if(this.objectVo.properties.hasOwnProperty("noManExit"))
               {
                  if(this.objectVo.properties["noManExit"] == true && _enters.length > 0)
                  {
                     return;
                  }
               }
               _isEntering = false;
               _enterTime = 0;
               if(this.objectVo.properties.hasOwnProperty("triggerNames"))
               {
                  _loc6_ = this.objectVo.properties["triggerNames"].split(";");
                  _loc8_ = 0;
                  while(_loc8_ < _loc6_.length)
                  {
                     _loc2_ = _loc6_[_loc8_];
                     _loc5_ = GameObject.FindGameObjectByName(_loc2_);
                     if(_loc5_)
                     {
                        _loc5_.TriggerOut(this.gameObject);
                     }
                     _loc8_++;
                  }
               }
            }
         }
      }
      
      private function whoExit(param1:GameObject) : void
      {
      }
      
      private function trigger() : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         if(isTrigger)
         {
            return;
         }
         isTrigger = true;
         if(this.objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc3_ = this.objectVo.properties["triggerNames"].split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc1_ = _loc3_[_loc4_];
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc2_)
               {
                  _loc2_.TriggerIn(this.gameObject);
               }
               _loc4_++;
            }
         }
      }
   }
}

