package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import models.managers.BattleModelManager;
   
   public class FrogDuzi2 extends ComponentBase
   {
      
      private var hur:CharEntity;
      
      private var att:EntityBase;
      
      private var disp:DisplayObject;
      
      private var _toPos:Vector2D;
      
      private var speed:Vector2D;
      
      private var _time:int = 0;
      
      private var TOTAL_FRAME:int = 7;
      
      private var STAY_FRAME:int = 25;
      
      private var _stayFrame:int;
      
      private var _outFrame:int;
      
      private var manRideTexture:BitmapData;
      
      private var config:Object;
      
      public function FrogDuzi2(param1:DisplayObject, param2:CharEntity, param3:EntityBase, param4:BitmapData, param5:Object)
      {
         super();
         this.config = param5;
         if(param5)
         {
            this.TOTAL_FRAME = param5.flyTotalFrame;
            this.STAY_FRAME = param5.stayTotalFrame;
         }
         SimpleTextLog.getIns().log("config=",JSON.stringify(param5));
         this.manRideTexture = param4;
         this.disp = param1;
         param1.scaleX = param2.GetDirection().x;
         this.att = param3;
         this.hur = param2;
         this._toPos = this.att.GetPosition().clone();
         this._toPos.y += param5.flyPos.y;
         this._toPos.x += -60;
         var _loc6_:Vector2D = param2.GetPosition().clone();
         _loc6_ = this._toPos.subtract(_loc6_);
         _loc6_ = _loc6_.divide(TOTAL_FRAME);
         this.speed = _loc6_;
         this.Display.addChild(param1);
         param2.gameObject.visible = false;
         param2.canManual = false;
         param2.isInDuzi = true;
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:ScreenRangeConfigVO = null;
         var _loc3_:Vector2D = null;
         if(hur && hur.isDie)
         {
            this.gameObject.Destroy();
            return;
         }
         super.doInAdvance(param1);
         if(hur)
         {
            hur.CanAI = false;
            hur.PauseCurrentAI();
         }
         if(this._outFrame > 0)
         {
            this._outFrame++;
            _loc2_ = this.gameObject.Position.clone();
            _loc2_ = _loc2_.add(this.speed);
            this.gameObject.setPosition(_loc2_);
            this.Display.alpha += 1 / TOTAL_FRAME;
            this.Display.rotation -= 1 / TOTAL_FRAME * 90;
            if(this._outFrame > TOTAL_FRAME)
            {
               this._toPos = this.att.GetPosition().clone();
               _loc4_ = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
               if(this._toPos.x <= _loc4_.x + 40)
               {
                  this._toPos.x = _loc4_.x + 40;
               }
               else if(this._toPos.x >= _loc4_.x + _loc4_.width - 40)
               {
                  this._toPos.x = _loc4_.x + _loc4_.width - 40;
               }
               this.hur.gameObject.setPosition(this._toPos);
               this.hur.gameObject.visible = true;
               this.gameObject.Destroy();
               hur.canManual = true;
               hur.isInDuzi = false;
               hur.CanAI = true;
               hur.StartCurrentAI();
            }
            return;
         }
         if(this._stayFrame > 0)
         {
            this._stayFrame++;
            if(this._stayFrame >= this.STAY_FRAME)
            {
               this._outFrame++;
               this._toPos = this.hur.GetPosition().clone();
               this._toPos.x = this.att.GetPosition().x;
               _loc3_ = this.gameObject.Position.clone();
               _loc3_ = this._toPos.subtract(_loc3_);
               _loc3_ = _loc3_.divide(TOTAL_FRAME);
               this.speed = _loc3_;
               this.Display.alpha = 0;
               _loc2_ = this.att.GetPosition().clone();
               _loc2_.y += config.flyPos.y;
               _loc2_.x += -60;
               this.gameObject.setPosition(_loc2_);
            }
            return;
         }
         if(this.disp)
         {
            _loc2_ = this.gameObject.Position.clone();
            _loc2_ = _loc2_.add(this.speed);
            this.Display.alpha -= 1 / TOTAL_FRAME;
            this.Display.rotation += 1 / TOTAL_FRAME * 90;
            this.gameObject.setPosition(_loc2_);
            this._time++;
            if(this._time > TOTAL_FRAME)
            {
               this._stayFrame++;
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc1_:Shape = null;
         super.OnDestroy();
         if(this.manRideTexture)
         {
            this.manRideTexture.dispose();
            this.manRideTexture = null;
         }
         if(this.disp)
         {
            _loc1_ = this.disp as Shape;
            if(_loc1_)
            {
               _loc1_.graphics.clear();
            }
            this.disp = null;
         }
      }
   }
}

