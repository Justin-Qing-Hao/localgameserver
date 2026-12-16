package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.utils.Dictionary;
   
   public class TriggerLev16_3aEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var _moving:Boolean;
      
      private var currState:int;
      
      private var dir:int;
      
      private var _currTime:Number;
      
      private var _water_oldY:Number;
      
      private var _delay:Number;
      
      public function TriggerLev16_3aEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(!objectVo)
         {
            objectVo = this.gameObject.objectVo;
            this.currState = 0;
            this.dir = 0;
            this._currTime = 0;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(!this._moving)
         {
            this._moving = true;
            if(this.currState == 0)
            {
               this.dir = -1;
            }
            else if(this.currState == 1)
            {
               this.dir = 1;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._moving)
         {
            this._currTime += param1;
            if(this._currTime >= this.objectVo.properties.move_disTime)
            {
               this._currTime -= this.objectVo.properties.move_disTime;
               this.createNewWater(this.dir);
            }
         }
         if(this._delay > 0)
         {
            this._delay -= param1;
            if(this._delay <= 0)
            {
               this.TriggerIn(this.gameObject);
            }
         }
      }
      
      private function moveObjs() : void
      {
      }
      
      private function createNewWater(param1:int) : void
      {
         var _loc15_:ObjectVO = null;
         var _loc11_:Number = NaN;
         var _loc19_:WaterEntity = null;
         var _loc7_:Dictionary = null;
         var _loc10_:Boolean = false;
         var _loc16_:Array = null;
         var _loc12_:int = 0;
         var _loc3_:GameObject = null;
         var _loc14_:Vector2D = null;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc17_:GameObject = null;
         var _loc18_:String = null;
         var _loc4_:Array = null;
         _loc9_ = 0;
         _loc17_ = null;
         var _loc13_:String = null;
         var _loc8_:Array = null;
         _loc9_ = 0;
         _loc17_ = null;
         var _loc2_:GameObject = GameObject.FindGameObjectByName(this.objectVo.properties.move_water);
         if(_loc2_)
         {
            _loc15_ = _loc2_.objectVo;
            _loc11_ = Number(this.objectVo.properties.move_toY);
            if(param1 == -1)
            {
               if(_loc15_.y + this.objectVo.properties.move_speedY * param1 <= _loc11_)
               {
                  this._moving = false;
                  this._currTime = 0;
                  this.currState = 1;
                  this._delay = this.objectVo.properties.move_stayTime;
               }
            }
            else if(param1 == 1)
            {
               if(_loc15_.y + this.objectVo.properties.move_speedY * param1 >= this._water_oldY)
               {
                  this._moving = false;
                  this._currTime = 0;
                  this.currState = 0;
               }
            }
            _loc19_ = _loc2_.getComponent(WaterEntity) as WaterEntity;
            _loc7_ = _loc15_.properties;
            if(isNaN(_water_oldY))
            {
               _water_oldY = _loc15_.y;
            }
            _loc15_.y += this.objectVo.properties.move_speedY * param1;
            _loc10_ = false;
            if(!this._moving)
            {
               if(param1 == -1)
               {
                  _loc15_.y = _loc11_;
               }
               else if(param1 == 1)
               {
                  _loc15_.y = this._water_oldY;
                  _loc10_ = true;
               }
               this.dir = 0;
            }
            _loc16_ = this.objectVo.properties.move_names.split(";");
            _loc12_ = 0;
            while(_loc12_ < _loc16_.length)
            {
               _loc3_ = GameObject.FindGameObjectByName(_loc16_[_loc12_]);
               if(!_loc3_.active)
               {
                  _loc3_.active = true;
               }
               _loc14_ = _loc3_.Position.clone();
               _loc14_.y += this.objectVo.properties.move_speedY * param1;
               _loc3_.setPosition(_loc14_);
               _loc12_++;
            }
            if(param1 == 1)
            {
            }
            if(_loc10_)
            {
               this.checkManInWater();
               _loc5_ = this.objectVo.properties.move_bottomHide || "";
               _loc6_ = _loc5_.split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  _loc17_ = GameObject.FindGameObjectByName(_loc6_[_loc9_]);
                  if(_loc17_)
                  {
                     _loc17_.active = false;
                  }
                  _loc9_++;
               }
               _loc18_ = this.objectVo.properties.move_bottomShow || "";
               _loc4_ = _loc18_.split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc4_.length)
               {
                  _loc17_ = GameObject.FindGameObjectByName(_loc4_[_loc9_]);
                  if(_loc17_)
                  {
                     _loc17_.active = true;
                  }
                  _loc9_++;
               }
            }
            else
            {
               _loc13_ = this.objectVo.properties.move_hide || "";
               _loc8_ = _loc13_.split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  _loc17_ = GameObject.FindGameObjectByName(_loc8_[_loc9_]);
                  if(_loc17_)
                  {
                     _loc17_.active = false;
                  }
                  _loc9_++;
               }
            }
         }
      }
      
      private function checkManInWater() : void
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:ManEntity = null;
         var _loc3_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp1();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_.tags.indexOf("player") > -1 || _loc1_.tags.indexOf("horse") > -1)
            {
               _loc2_ = _loc1_.getComponent(ManEntity) as ManEntity;
               if(_loc2_)
               {
                  _loc2_.onWater = false;
                  _loc2_.waterScreenRange = null;
               }
            }
            _loc4_++;
         }
      }
   }
}

