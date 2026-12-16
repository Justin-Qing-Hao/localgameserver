package com.wdcgame.engine.nape
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.nape.utils.BodyDataTransUtil;
   import com.wdcgame.engine.nape.utils.BodyEntity;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.nape.utils.TerrainBody;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   
   public class NapeShapeFactory
   {
      
      private var _space:Space;
      
      public function NapeShapeFactory(param1:Space)
      {
         super();
         _space = param1;
         _space.worldAngularDrag = _space.worldLinearDrag = 0;
      }
      
      public function createBox(param1:Rectangle, param2:String, param3:String = "Polygon", param4:Boolean = false, param5:Material = null, param6:Array = null) : Body
      {
         var _loc9_:BodyType = null;
         var _loc7_:Shape = null;
         switch(param2)
         {
            case "st":
               _loc9_ = BodyType.STATIC;
               break;
            case "dy":
               _loc9_ = BodyType.DYNAMIC;
               break;
            case "kc":
               _loc9_ = BodyType.KINEMATIC;
         }
         if(!_loc9_)
         {
            throw new Error("敏感 BodyType!");
         }
         var _loc8_:Body = new Body(_loc9_,new Vec2(param1.x,param1.y));
         _loc8_.allowRotation = param4;
         if(param3 == "Polygon")
         {
            _loc7_ = new Polygon(Polygon.box(param1.width,param1.height));
         }
         else if(param3 == "Circle")
         {
            _loc7_ = new Circle(param1.width / 2);
         }
         else if(param3 == "Vec")
         {
            _loc7_ = new Polygon(param6);
            _loc8_.align();
         }
         if(param5)
         {
            _loc7_.material = param5;
         }
         _loc8_.shapes.add(_loc7_);
         _loc8_.space = this._space;
         return _loc8_;
      }
      
      public function createCircle(param1:Rectangle) : Body
      {
         var _loc3_:Body = new Body(BodyType.DYNAMIC,new Vec2(param1.x,param1.y));
         _loc3_.allowRotation = false;
         var _loc2_:Circle = new Circle(param1.width / 2,new Vec2(0,0));
         _loc3_.shapes.add(_loc2_);
         _loc3_.space = this._space;
         return _loc3_;
      }
      
      public function createSimpleChar(param1:Rectangle, param2:String = "dy", param3:Vec2 = null) : BodyEntity
      {
         var _loc4_:Body = createBox(param1,param2);
         _loc4_.cbTypes.add(CBTypes.manCbType);
         var _loc5_:Circle = new Circle(param1.width / 2,new Vec2(0,param1.height / 2));
         _loc4_.shapes.add(_loc5_);
         if(param3)
         {
            _loc4_.translateShapes(param3);
         }
         var _loc6_:BodyEntity = new BodyEntity(_loc4_,null,null);
         _loc6_.setRole();
         return _loc6_;
      }
      
      public function createSimple(param1:Rectangle, param2:String = "Polygon", param3:String = "dy", param4:Boolean = false, param5:Array = null) : BodyEntity
      {
         var _loc6_:Body = createBox(param1,param3,param2,param4,null,param5);
         return new BodyEntity(_loc6_,null);
      }
      
      public function createBodyEntityByPhyObject(param1:Object) : BodyEntity
      {
         var _loc4_:Material = null;
         var _loc3_:String = param1.shapeType;
         if(param1.material)
         {
            _loc4_ = new Material();
            for(var _loc2_:String in param1.material)
            {
               _loc4_[_loc2_] = param1.material[_loc2_];
            }
         }
         return new BodyEntity(createBox(new Rectangle(param1.px + param1.width / 2,param1.py + param1.height / 2,param1.width,param1.height),param1.bodyType,_loc3_,param1.allowRotation,_loc4_),param1);
      }
      
      public function createTerr(param1:BitmapData, param2:int, param3:int, param4:String = "st", param5:int = 20, param6:int = 1) : RigidBody
      {
         var _loc9_:BodyType = null;
         switch(param4)
         {
            case "st":
               _loc9_ = BodyType.STATIC;
               break;
            case "dy":
               _loc9_ = BodyType.DYNAMIC;
               break;
            case "kc":
               _loc9_ = BodyType.KINEMATIC;
         }
         var _loc7_:TerrainBody = new TerrainBody(param1,param5,this._space,param2,param3,_loc9_,param6);
         var _loc8_:RigidBody = new RigidBody(param4,new Vector2D(param2,param3));
         _loc8_.SetBody(_loc7_.body);
         return _loc8_;
      }
      
      public function createByTmxLayer(param1:ObjectLayerVO, param2:int = 1) : void
      {
         var _loc15_:int = 0;
         var _loc6_:Object = null;
         var _loc19_:ObjectVO = null;
         var _loc14_:GameObject = null;
         var _loc17_:Array = null;
         var _loc7_:RigidBody = null;
         var _loc18_:Material = null;
         var _loc20_:Vector.<Vector2D> = undefined;
         var _loc16_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc10_:Array = BodyDataTransUtil.createByTmx(param1,param2);
         _loc15_ = 0;
         while(_loc15_ < _loc10_.length)
         {
            _loc6_ = _loc10_[_loc15_];
            _loc19_ = _loc6_.objectVo;
            _loc14_ = new GameObject();
            _loc14_.data = _loc6_;
            _loc14_.tag = _loc6_.label;
            _loc14_.campId = -1;
            _loc14_.name = _loc19_.name;
            if(_loc6_.label == "medge")
            {
               _loc14_.addTags("walkBack");
            }
            if(_loc19_.properties.hasOwnProperty("tag"))
            {
               _loc17_ = String(_loc19_.properties.tag).split(";");
               for each(var _loc4_:String in _loc17_)
               {
                  _loc14_.addTags(_loc4_);
               }
            }
            _loc7_ = new RigidBody(_loc6_.bodyType,new Vector2D(_loc6_.px,_loc6_.py));
            if(_loc6_.hasOwnProperty("material"))
            {
               _loc18_ = new Material();
               _loc18_.elasticity = _loc6_.material.elasticity;
               _loc18_.density = _loc6_.material.density;
               _loc18_.dynamicFriction = _loc6_.material.dynamicFriction;
               _loc18_.rollingFriction = _loc6_.material.rollingFriction;
               _loc18_.staticFriction = _loc6_.material.staticFriction;
            }
            if(_loc6_.shapeType == "Circle")
            {
               _loc7_.addCircleCollider(_loc6_.width / 2,_loc6_.width / 2,_loc6_.width / 2,_loc18_);
            }
            else if(_loc19_.polygon)
            {
               _loc7_.addPolygon(_loc19_.polygonPoints,_loc18_);
            }
            else if(_loc6_.bodyType == "st" && _loc19_.rotation != 0)
            {
               _loc20_ = new Vector.<Vector2D>();
               _loc16_ = _loc19_.x;
               _loc3_ = _loc19_.y;
               _loc12_ = _loc16_ + Math.cos(MathUtils.jiaoDu2Hudu(_loc19_.rotation)) * _loc19_.width;
               _loc5_ = _loc3_ + Math.sin(MathUtils.jiaoDu2Hudu(_loc19_.rotation)) * _loc19_.width;
               _loc13_ = _loc12_ + Math.cos(MathUtils.jiaoDu2Hudu(_loc19_.rotation + 90)) * _loc19_.height;
               _loc9_ = _loc5_ + Math.sin(MathUtils.jiaoDu2Hudu(_loc19_.rotation + 90)) * _loc19_.height;
               _loc8_ = _loc16_ + Math.cos(MathUtils.jiaoDu2Hudu(_loc19_.rotation + 90)) * _loc19_.height;
               _loc11_ = _loc3_ + Math.sin(MathUtils.jiaoDu2Hudu(_loc19_.rotation + 90)) * _loc19_.height;
               _loc20_.push(new Vector2D(_loc16_ - _loc19_.x,_loc3_ - _loc19_.y),new Vector2D(_loc12_ - _loc19_.x,_loc5_ - _loc19_.y),new Vector2D(_loc13_ - _loc19_.x,_loc9_ - _loc19_.y),new Vector2D(_loc8_ - _loc19_.x,_loc11_ - _loc19_.y));
               _loc7_.addPolygon(_loc20_,_loc18_);
            }
            else
            {
               _loc7_.addBoxCollider(_loc6_.width / 2,_loc6_.height / 2,_loc6_.width,_loc6_.height,_loc18_);
            }
            _loc7_.collisionGroup = _loc6_.collisionGroup;
            _loc7_.sensorGroup = _loc6_.collisionGroup;
            if(_loc6_.label == "medge")
            {
               if(_loc6_.collisionMask2 > 0)
               {
                  _loc7_.collisionMask = _loc6_.collisionMask2;
               }
            }
            if(_loc7_.collisionGroup == 512)
            {
               _loc7_.addCbTypes(CBTypes.floorCbType);
               Map.getIns().addFloor(_loc7_);
            }
            if(_loc7_.collisionGroup === CollisionGroup.groundNoMonster)
            {
            }
            if(_loc6_.bodyType != "st")
            {
               _loc7_.rotation = MathUtils.jiaoDu2Hudu(_loc19_.rotation);
            }
            _loc14_.addComponent(_loc7_);
            _loc14_.Awake();
            _loc15_++;
         }
      }
      
      public function createCity(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : void
      {
         var _loc6_:Body = null;
         var _loc8_:BodyEntity = null;
         var _loc7_:Rectangle = new Rectangle(0,param1.height / 2,10,param1.height);
         _loc6_ = createBox(_loc7_,"st");
         _loc8_ = new BodyEntity(_loc6_,null);
         _loc7_.width = param1.width;
         _loc7_.height = 10;
         _loc7_.x = _loc7_.width / 2;
         _loc7_.y = param1.height;
         _loc6_ = createBox(_loc7_,"st");
         _loc8_ = new BodyEntity(_loc6_,null);
         _loc7_.width = 10;
         _loc7_.height = param1.height;
         _loc7_.x = param1.width;
         _loc7_.y = param1.height / 2;
         _loc6_ = createBox(_loc7_,"st");
         _loc8_ = new BodyEntity(_loc6_,null);
         _loc7_.width = param1.width;
         _loc7_.height = 10;
         _loc7_.x = _loc7_.width / 2;
         _loc7_.y = 0;
         _loc6_ = createBox(_loc7_,"st");
         _loc8_ = new BodyEntity(_loc6_,null);
      }
   }
}

