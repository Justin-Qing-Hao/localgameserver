package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import nape.shape.Shape;
   import prefabs.BuffTrigger;
   import prefabs.scripts.MonsterEntity;
   
   public class E181801 extends MonsterEntity
   {
      
      private var _time:int = 0;
      
      private var intertime:Number;
      
      private var buffRigid:RigidBody;
      
      private var buffGa:GameObject;
      
      public function E181801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc2_:String = null;
         super.Awake();
         var _loc3_:Number = 0.25;
         intertime = 2;
         if(this.manConfig.custom)
         {
            _loc3_ = Number(this.manConfig.custom.scale || 0.25);
            intertime = this.manConfig.custom.intertime || 2;
            _loc2_ = this.manConfig.custom.buffs;
         }
         var _loc5_:int = this.manConfig.bodySize * this._scale;
         var _loc4_:ObjectVO = new ObjectVO();
         _loc4_.name = "范围buff";
         _loc4_.x = this.gameObject.Position.x;
         _loc4_.y = this.gameObject.Position.y;
         _loc4_.width = _loc5_;
         _loc4_.height = _loc5_;
         _loc4_.properties = new Dictionary();
         _loc4_.properties.rangeBuffIds = _loc2_;
         _loc4_.properties.shapeType = "Polygon";
         _loc4_.properties.whoTriggerTag = "player;horse;pet";
         _loc4_.properties.bodyType = "kc";
         _loc4_.properties.removeExit = true;
         var _loc1_:BuffTrigger = new BuffTrigger(_loc4_);
         buffRigid = _loc1_.getRigidBody();
         this.buffGa = _loc1_.gameObject;
         this._scale = _loc3_;
         this.scaleTo(this._scale);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Number = NaN;
         super.doIn1Second();
         if(this.isDie || deleted)
         {
            return;
         }
         this._time++;
         if(this._time >= this.intertime)
         {
            this._time = 0;
            _loc1_ = 0.08;
            if(this.manConfig.custom)
            {
               _loc1_ = Number(this.manConfig.custom.scalePer || 0.08);
            }
            this._scale += _loc1_;
            this.scaleTo(this._scale);
            if(this._scale >= 1)
            {
               this._scale = 1;
            }
         }
      }
      
      override public function scaleTo(param1:Number) : void
      {
         super.scaleTo(param1);
         buffRigid;
         var _loc2_:Rectangle = this.manConfig.bodyRec.clone();
         _loc2_.setTo(_loc2_.x * param1,_loc2_.y * param1,_loc2_.width * param1,_loc2_.height * param1);
         var _loc3_:Shape = this.buffRigid.body.shapes.at(this.buffRigid.body.shapes.length - 1);
         var _loc5_:Number = _loc2_.width / _loc3_.bounds.width;
         var _loc4_:Number = _loc2_.height / _loc3_.bounds.height;
         _loc3_.scale(_loc5_,_loc4_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Rectangle = null;
         var _loc4_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.buffGa)
         {
            _loc2_ = this._scale;
            _loc3_ = this.manConfig.bodyRec.clone();
            _loc3_.setTo(_loc3_.x * _loc2_,_loc3_.y * _loc2_,_loc3_.width * _loc2_,_loc3_.height * _loc2_);
            _loc4_ = this.gameObject.Position.clone();
            _loc4_.y = _loc4_.y - _loc3_.height / 2;
            this.buffGa.setPosition(_loc4_);
         }
      }
      
      override public function OnDestroyBefore() : void
      {
         super.OnDestroyBefore();
         if(this.buffGa)
         {
            this.buffGa.Destroy();
         }
      }
   }
}

