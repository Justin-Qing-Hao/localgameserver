package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import models.managers.BattleModelManager;
   import nape.callbacks.InteractionType;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   
   public class FrogDuzi3 extends ComponentBase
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
      
      private var _attPosX:Number;
      
      private var _attPosY:Number;
      
      private var _attDirectionX:Number;
      
      public function FrogDuzi3(param1:DisplayObject, param2:CharEntity, param3:EntityBase, param4:BitmapData, param5:Object)
      {
         super();
         this.config = param5;
         if(param5)
         {
            this.TOTAL_FRAME = param5.flyTotalFrame;
            this.STAY_FRAME = param5.stayTotalFrame;
         }
         this.manRideTexture = param4;
         this.disp = param1;
         param1.scaleX = param2.GetDirection().x;
         this.att = param3;
         this.hur = param2;
         this._attPosX = param3.GetPosition().x;
         this._attPosY = param3.GetPosition().y;
         this._attDirectionX = param3.GetDirectionX();
         this._toPos = Vector2D.getV2(this.att.GetPosition().x,this.att.GetPosition().y);
         this._toPos.y += param5.flyPos[1];
         this._toPos.x += param3.GetDirectionX() * param5.flyPos[0];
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
         var _loc5_:ScreenRangeConfigVO = null;
         var _loc6_:BodyList = null;
         var _loc4_:Body = null;
         var _loc7_:int = 0;
         var _loc3_:Object = null;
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
            if(this._outFrame > TOTAL_FRAME)
            {
               hur.hurtVelo.setXY(0,0);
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
               this.Display.alpha = 0;
               this._toPos.setXY(this.att.GetPosition().x,this.att.GetPosition().y);
               if(this.att && this.att.isDie)
               {
                  this._toPos.setXY(this._attPosX,this._attPosY);
               }
               this._toPos.y += config.flyPos[1];
               this._toPos.x += att.GetDirectionX() * config.flyPos[0];
               _loc5_ = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
               if(this._toPos.x <= _loc5_.x + 40)
               {
                  this._toPos.x = _loc5_.x + 40;
               }
               else if(this._toPos.x >= _loc5_.x + _loc5_.width - 40)
               {
                  this._toPos.x = _loc5_.x + _loc5_.width - 40;
               }
               _loc6_ = new BodyList();
               Nape.Ins.space.bodiesInCircle(Vec2.weak(this._toPos.x,this._toPos.y),20,false,null,_loc6_);
               this.hur.body.body.interactingBodies(InteractionType.COLLISION,-1,_loc6_);
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc4_ = _loc6_.at(_loc7_);
                  _loc3_ = _loc4_.userData.data;
                  if(_loc3_ && _loc3_.gameObject)
                  {
                     if(_loc3_.gameObject.tag == "floor" || _loc3_.gameObject.tag == "ground")
                     {
                        this._toPos.y = _loc4_.position.y - _loc4_.bounds.height / 2 - 10;
                        break;
                     }
                  }
                  _loc7_++;
               }
               if(this._toPos.x <= 0 || this._toPos.y <= 0 || this._toPos.x >= _loc5_.x + _loc5_.width - 40)
               {
                  this._toPos.setXY(this._attPosX,this._attPosY);
                  this._toPos.y += config.flyPos[1];
                  this._toPos.x += this._attDirectionX * config.flyPos[0];
                  if(this._toPos.y <= 0)
                  {
                     this._toPos.y = _loc5_.y + 100;
                  }
                  if(this._toPos.x <= 0)
                  {
                     this._toPos.x = _loc5_.x + 40;
                  }
                  else if(this._toPos.x >= _loc5_.x + _loc5_.width - 40)
                  {
                     this._toPos.x = _loc5_.x + _loc5_.width - 40;
                  }
               }
               this.hur.gameObject.setPositionXY(this._toPos.x,this._toPos.y);
               this.gameObject.setPosition(this._toPos);
               this.hur.gameObject.visible = true;
               hur.hurtVelo.setXY(att.GetDirectionX() * config.addFlyOutVel[0],config.addFlyOutVel[1]);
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
         if(_toPos)
         {
            _toPos.dispose();
            _toPos = null;
         }
      }
   }
}

