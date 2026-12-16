package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import models.managers.ModelManager;
   
   public class WeatherTriggerEntity extends ComponentBase
   {
      
      private var _wes:Vector.<WeatherEntity> = new Vector.<WeatherEntity>();
      
      private var objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _started:Boolean;
      
      public function WeatherTriggerEntity(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         if(_started)
         {
            return;
         }
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf("player") > -1)
            {
               start();
            }
         }
      }
      
      public function start() : void
      {
         var _loc9_:int = 0;
         var _loc8_:WeatherEntity = null;
         var _loc3_:Bitmap = null;
         _started = true;
         var _loc5_:String = this.objectVo.properties.name;
         var _loc4_:Class = ModelManager.getMissionClass(_loc5_);
         if(objectVo.properties.hasOwnProperty("bdClass"))
         {
            _loc4_ = objectVo.properties.bdClass;
         }
         var _loc7_:BitmapData = new _loc4_();
         var _loc2_:int = int(this.objectVo.properties.total);
         var _loc6_:Number = 940;
         if(this.objectVo.properties.hasOwnProperty("screenWidth"))
         {
            _loc6_ = Number(this.objectVo.properties.screenWidth);
         }
         var _loc1_:Number = this.objectVo.height;
         if(this.objectVo.properties.hasOwnProperty("screenHeight"))
         {
            _loc1_ = Number(this.objectVo.properties.screenHeight);
         }
         _loc9_ = 0;
         while(_loc9_ < _loc2_)
         {
            _loc8_ = new WeatherEntity(_loc5_,-this.objectVo.height / 2);
            if(this.objectVo.properties.hasOwnProperty("ang"))
            {
               _loc8_.ang = this.objectVo.properties.ang;
            }
            if(this.objectVo.properties.hasOwnProperty("roationSpeed"))
            {
               _loc8_.roationSpeed = this.objectVo.properties.roationSpeed;
            }
            _wes.push(_loc8_);
            _loc3_ = new Bitmap(_loc7_);
            _loc8_.addChild(_loc3_);
            _loc8_.x = -300 + (_loc6_ + 300) * Math.random();
            _loc8_.y = -Math.random() * this.objectVo.height;
            _loc8_.setMaxSpeed(this.objectVo.properties.speedX,this.objectVo.properties.speedY,_loc1_);
            _loc8_.setTime(this.objectVo.properties.time);
            _loc8_.setScreenWidth(_loc6_);
            GameFrame.juggler.add(_loc8_);
            this.Display.addChild(_loc8_);
            _loc9_++;
         }
         if(this.objectVo.properties.hasOwnProperty("offsetPosX"))
         {
            this.Display.x += int(this.objectVo.properties.offsetPosX);
         }
         if(this.objectVo.properties.hasOwnProperty("offsetPosY"))
         {
            this.Display.y += this.objectVo.properties.offsetPosY;
         }
         if(this.objectVo.properties.hasOwnProperty("interval"))
         {
            GameFrame.juggler.delayCall(start,this.objectVo.properties.interval);
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(!_started)
         {
            start();
         }
         else
         {
            this.gameObject.active = true;
         }
         if(this.objectVo.properties.hasOwnProperty("delayHide"))
         {
            GameFrame.juggler.delayCall(this.TriggerOut,this.objectVo.properties.delayHide,this.gameObject);
         }
      }
      
      override public function TriggerOut(param1:Object) : void
      {
         super.TriggerOut(param1);
         this.gameObject.active = false;
      }
      
      override public function Destroy() : void
      {
         var _loc1_:int = 0;
         if(_wes)
         {
            _loc1_ = 0;
            while(_loc1_ < _wes.length)
            {
               _wes[_loc1_].destory();
               _loc1_++;
            }
            _wes = null;
         }
         super.Destroy();
      }
   }
}

