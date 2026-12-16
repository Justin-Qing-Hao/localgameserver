package com.wdcgame.engine.nape.utils
{
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class BodyDataTransUtil
   {
      
      public function BodyDataTransUtil()
      {
         super();
      }
      
      public static function createByTmx(param1:ObjectLayerVO, param2:int) : Array
      {
         var _loc13_:Object = null;
         var _loc10_:int = 0;
         var _loc12_:ObjectVO = null;
         var _loc6_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc9_:String = null;
         var _loc11_:String = null;
         var _loc3_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < param1.objects.length)
         {
            _loc12_ = param1.objects[_loc10_];
            _loc12_.x = _loc12_.x * param2;
            _loc12_.y *= param2;
            _loc12_.width *= param2;
            _loc12_.height *= param2;
            if(_loc12_.name == "")
            {
               _loc12_.name = param1.name.toLowerCase();
            }
            _loc6_ = Number(_loc12_.properties.density);
            if(isNaN(_loc6_))
            {
               _loc6_ = 1;
            }
            _loc4_ = Number(_loc12_.properties.elasticity);
            if(isNaN(_loc4_))
            {
               _loc4_ = 0;
            }
            _loc8_ = Number(_loc12_.properties.staticFriction);
            if(isNaN(_loc8_))
            {
               _loc8_ = 2;
            }
            _loc5_ = Number(_loc12_.properties.dynamicFriction);
            if(isNaN(_loc5_))
            {
               _loc5_ = 1;
            }
            _loc7_ = Number(_loc12_.properties.rollingFriction);
            if(isNaN(_loc7_))
            {
               _loc7_ = 0.001;
            }
            _loc14_ = Number(_loc12_.properties.collisionMask);
            if(isNaN(_loc14_))
            {
               _loc14_ = -1;
            }
            _loc9_ = "Polygon";
            if(_loc12_.ellipse)
            {
               _loc9_ = "Circle";
            }
            _loc11_ = "st";
            if(_loc12_.properties.bodyType)
            {
               _loc11_ = _loc12_.properties.bodyType;
            }
            switch(_loc12_.type)
            {
               case "ground":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":_loc12_.name,
                     "shapeType":_loc9_,
                     "collisionGroup":256,
                     "bodyType":_loc11_,
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width,
                     "sensorEnabled":0
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "wall":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"wall",
                     "shapeType":"Polygon",
                     "collisionGroup":1024,
                     "bodyType":_loc11_,
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "floor":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"floor",
                     "shapeType":"Polygon",
                     "collisionGroup":512,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "dead":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"floor",
                     "shapeType":"Polygon",
                     "collisionGroup":65536,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "ceiling":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"ceiling",
                     "shapeType":"Polygon",
                     "collisionGroup":CollisionGroup.CEILING,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "groundNoMonster":
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"groundNoMonster",
                     "shapeType":"Polygon",
                     "collisionGroup":CollisionGroup.groundNoMonster,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":-1,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "medge":
                  _loc14_ = 128;
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"medge",
                     "shapeType":"Polygon",
                     "collisionGroup":8192,
                     "bodyType":_loc11_,
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":_loc14_,
                     "width":_loc12_.width,
                     "collisionMask2":int(_loc12_.properties.collisionMask2)
                  };
                  _loc3_.push(_loc13_);
                  break;
               case "redge":
                  _loc14_ = 2;
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"wall",
                     "shapeType":"Polygon",
                     "collisionGroup":16384,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":_loc14_,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
                  break;
               default:
                  _loc13_ = {
                     "py":_loc12_.y,
                     "height":_loc12_.height,
                     "allowRotation":0,
                     "label":"wall",
                     "shapeType":_loc9_,
                     "collisionGroup":16384,
                     "bodyType":"st",
                     "material":{
                        "density":_loc6_,
                        "elasticity":_loc4_,
                        "staticFriction":_loc8_,
                        "dynamicFriction":_loc5_,
                        "rollingFriction":_loc7_
                     },
                     "px":_loc12_.x,
                     "collisionMask":_loc14_,
                     "width":_loc12_.width
                  };
                  _loc3_.push(_loc13_);
            }
            _loc13_.objectVo = _loc12_;
            _loc10_++;
         }
         return _loc3_;
      }
   }
}

