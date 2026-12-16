package com.wdcgame.engine.nape
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.SpriteRender;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import nape.constraint.ConstraintList;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import nape.phys.Compound;
   import nape.space.Space;
   
   public class Roper
   {
      
      private var _space:Space;
      
      private var _startBody:Body;
      
      private var _endBody:Body;
      
      private var _segmentNum:int;
      
      private var rope:Compound;
      
      private var joinList:ConstraintList;
      
      private var startVec:Vec2;
      
      private var endVec:Vec2;
      
      private var _segmentWidth:int;
      
      private var _segmentHeight:int;
      
      private var _bodyList:BodyList;
      
      private var _segmentDis:int;
      
      private var _gs:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var cla:Class;
      
      private var property:Object;
      
      public function Roper(param1:Space, param2:Body, param3:Body, param4:int, param5:int, param6:int, param7:int, param8:Class, param9:*)
      {
         var _loc10_:int = 0;
         super();
         this.property = param9;
         this.cla = param8;
         this._segmentDis = param7;
         _segmentHeight = param6;
         _segmentWidth = param5;
         _segmentNum = param4;
         _endBody = param3;
         _startBody = param2;
         _space = param1;
         startVec = param2.position.copy();
         endVec = param3.position.copy();
         rope = new Compound();
         init();
         _loc10_ = 0;
         while(_loc10_ < param4)
         {
            addSegment();
            _loc10_++;
         }
      }
      
      public function get bodyList() : BodyList
      {
         return _bodyList;
      }
      
      private function addSegment() : void
      {
         var _loc8_:BitmapData = null;
         var _loc4_:Texture = null;
         var _loc9_:SpriteRender = null;
         var _loc5_:Vec2 = startVec.copy();
         _loc5_.x = _loc5_.x + _segmentDis;
         var _loc6_:RigidBody = new RigidBody("dy",new Vector2D(_loc5_.x,_loc5_.y));
         _loc6_.addBoxCollider(0,0,_segmentWidth,_segmentHeight);
         _loc6_.collisionGroup = 512;
         var _loc3_:GameObject = new GameObject();
         if(this.property && this.property.hasOwnProperty("zSort"))
         {
            _loc3_.zSort = this.property.zSort;
         }
         _loc3_.addTags("floor");
         _loc3_.addTags("rope");
         Map.getIns().addFloor(_loc6_);
         var _loc2_:Body = _loc6_.body;
         _loc3_.addComponent(_loc6_);
         if(this.cla)
         {
            _loc8_ = new cla();
            _loc4_ = new Texture(_loc8_);
            _loc4_.pivot = new Point(-_loc8_.width / 2,-_loc8_.height / 2);
            _loc9_ = new SpriteRender(_loc4_);
            _loc3_.addComponent(_loc9_);
            if(GameFrame.scene)
            {
               GameFrame.scene.addChild(_loc3_);
            }
         }
         _loc3_.Awake();
         _loc3_.active = true;
         _loc3_.start();
         var _loc7_:PivotJoint = joinList.at(0) as PivotJoint;
         _loc7_.body1 = _loc2_;
         _loc7_.anchor1 = Vec2.weak(_segmentWidth / 2,0);
         var _loc1_:PivotJoint = new PivotJoint(_startBody,_loc2_,Vec2.weak(),Vec2.weak(-_segmentDis / 2));
         _loc1_.compound = rope;
         joinList.unshift(_loc1_);
         _loc1_.space = this._space;
         bodyList.unshift(_loc2_);
         _loc1_.ignore = true;
         _gs.push(_loc3_);
      }
      
      private function init() : void
      {
         var _loc1_:PivotJoint = new PivotJoint(_startBody,_endBody,Vec2.weak(),Vec2.weak());
         _loc1_.compound = rope;
         joinList = new ConstraintList();
         joinList.unshift(_loc1_);
         _loc1_.space = this._space;
         _bodyList = new BodyList();
      }
      
      public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _gs.length)
         {
            _gs[_loc2_].Destroy();
            _loc2_++;
         }
         _gs = null;
         _loc1_ = 0;
         while(_loc1_ < joinList.length)
         {
            joinList.at(_loc1_).space = null;
            _loc1_++;
         }
      }
   }
}

