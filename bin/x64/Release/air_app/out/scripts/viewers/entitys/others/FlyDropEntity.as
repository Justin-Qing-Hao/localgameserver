package viewers.entitys.others
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.effects.LineShadowFollowSprite;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import flash.filters.GlowFilter;
   import nape.phys.BodyType;
   import prefabs.scripts.DropDownEntity;
   
   public class FlyDropEntity extends DropDownEntity
   {
      
      private var _seekTarget:GameObject;
      
      private var _time:Number;
      
      private var _line:LineShadowFollowSprite;
      
      private var lasx:Number;
      
      private var lasy:Number;
      
      private var _car:CarBase;
      
      public function FlyDropEntity(param1:DropParamBase)
      {
         super(param1,null);
      }
      
      override public function Follow(param1:GameObject) : void
      {
         super.Follow(param1);
         _seekTarget = param1;
         lasx = this.gameObject.Position.x;
         lasy = this.gameObject.Position.y;
         _line = new LineShadowFollowSprite();
         _line.filters = [new GlowFilter(14434540,1,10,10,2,1,false,false)];
         GameFrame.juggler.add(_line);
         var _loc2_:GameObject = new GameObject();
         _loc2_.zSort = ZSort.getZTop();
         _loc2_.Position = Vector2D.zero;
         _loc2_.addChild(_line);
         _loc2_.name = "LineShadowFollowSprite";
         GameFrame.scene.addChild(_loc2_);
         GameObject.Sort();
         this._body.Velocity = GameFrame.normalToBodyVelocity(0,-600);
         _time = 0.3;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc5_:Vector2D = null;
         super.doInAdvance(param1);
         _time -= param1;
         if(_seekTarget && _time < 0)
         {
            if(!_car)
            {
               _car = new CarBase();
               _car.MaxSpeed = 1000;
               _car.Position = this.gameObject.Position.clone();
               _car.Velocity = new Vector2D(_car.MaxSpeed,0);
               _car.MaxForce = 100;
            }
            if(_line)
            {
               _line.addLine(this.gameObject.Position.x,this.gameObject.Position.y,lasx,lasy,2,16777215,0);
            }
            lasx = this.gameObject.Position.x;
            lasy = this.gameObject.Position.y;
            this._body.type = BodyType.KINEMATIC;
            _car.seek(this._seekTarget.Position.add(Vector2D.weak(0,-60)));
            _car.advanceTime(param1);
            _loc4_ = _car.Velocity.clone();
            _loc2_ = GameFrame.normalToBodyVelocity(_loc4_.x,_loc4_.y);
            _loc4_.setXY(_loc2_.x,_loc2_.y);
            this._body.Velocity = _loc4_;
            _loc5_ = this._seekTarget.Position.add(Vector2D.weak(0,-60));
            _loc3_ = _loc5_.subtract(this.gameObject.Position);
            if(_loc3_.length < 40)
            {
               _line.setToDie();
               this.gameObject.Destroy();
            }
         }
         else
         {
            lasx = this.gameObject.Position.x;
            lasy = this.gameObject.Position.y;
         }
         try
         {
            if(this._body && this._body.position.y > 10000)
            {
               this.gameObject.Destroy();
               this._body = null;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      private function onFlyUpComplete() : void
      {
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         this._car = null;
         this._line = null;
         this._seekTarget = null;
      }
   }
}

