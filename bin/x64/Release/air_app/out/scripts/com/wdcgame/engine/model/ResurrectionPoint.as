package com.wdcgame.engine.model
{
   import com.wdcgame.engine.display.GameObject;
   import flash.geom.Point;
   
   public class ResurrectionPoint extends Point
   {
      
      private var _screen:int;
      
      private var _attachToName:String;
      
      private var _name:String;
      
      public function ResurrectionPoint(param1:int, param2:Number, param3:Number, param4:String, param5:String)
      {
         super(param2,param3);
         this._name = param5;
         this._attachToName = param4;
         this._screen = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get screen() : int
      {
         return _screen;
      }
      
      public function getPos() : Point
      {
         var _loc2_:GameObject = null;
         var _loc1_:Point = this.clone();
         if(_attachToName != null)
         {
            _loc2_ = GameObject.FindGameObjectByName(_attachToName);
            _loc1_.x += _loc2_.Position.x;
            _loc1_.y += _loc2_.Position.y;
         }
         if(this._screen == -1)
         {
            _loc1_ = null;
         }
         return _loc1_;
      }
   }
}

