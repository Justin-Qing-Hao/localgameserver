package com.wdcgame.engine.model
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.VoBasic;
   import prefabs.scripts.ManEntity;
   
   public class HatredVO extends VoBasic
   {
      
      public var id:Number;
      
      private var _hs:Array = [];
      
      public function HatredVO()
      {
         super();
      }
      
      public function addHatred(param1:GameObject, param2:int) : void
      {
         var _loc3_:Hatred = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _hs.length)
         {
            if(_hs[_loc4_].gameObject.Id == param1.Id)
            {
               _loc3_ = _hs[_loc4_];
               break;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            _loc3_ = new Hatred();
            _loc3_.gameObject = param1;
            _loc3_.total = 0;
            _hs.push(_loc3_);
         }
         _loc3_.total += param2;
      }
      
      public function removeHatred(param1:GameObject) : void
      {
         var _loc2_:Hatred = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _hs.length)
         {
            _loc2_ = _hs[_loc3_];
            if(_loc2_.gameObject.Id == param1.Id)
            {
               _hs.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function hasHatred(param1:GameObject) : Boolean
      {
         var _loc2_:Hatred = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _hs.length)
         {
            _loc2_ = _hs[_loc3_];
            if(_loc2_.gameObject.Id == param1.Id)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getHatredTotal(param1:GameObject) : int
      {
         var _loc2_:Hatred = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _hs.length)
         {
            _loc2_ = _hs[_loc3_];
            if(_loc2_.gameObject.Id == param1.Id)
            {
               return _loc2_.total;
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function getAllHatred() : Array
      {
         return _hs;
      }
      
      public function getMax() : GameObject
      {
         var _loc2_:Hatred = null;
         var _loc4_:int = 0;
         var _loc3_:Hatred = null;
         var _loc1_:ManEntity = null;
         _loc4_ = 0;
         while(_loc4_ < _hs.length)
         {
            _loc3_ = _hs[_loc4_];
            if(!_loc2_)
            {
               _loc2_ = _loc3_;
            }
            else
            {
               if(_loc3_.gameObject && _loc3_.gameObject.isDie)
               {
                  _loc3_.total = 0;
               }
               if(_loc3_.gameObject)
               {
                  _loc1_ = _loc3_.gameObject.getComponent(ManEntity) as ManEntity;
                  if(_loc1_ && _loc1_.isHide)
                  {
                     _loc3_.total = 0;
                  }
               }
               if(_loc3_.total > _loc2_.total)
               {
                  _loc2_ = _loc3_;
               }
            }
            _loc4_++;
         }
         if(_loc2_)
         {
            return _loc2_.gameObject;
         }
         return null;
      }
      
      public function debug() : void
      {
         var _loc1_:String = "仇恨:";
         for each(var _loc2_:Hatred in _hs)
         {
            _loc1_ += _loc2_.gameObject.name + "_" + _loc2_.total;
         }
         Debug.Log(_loc1_);
      }
   }
}

import com.wdcgame.engine.display.GameObject;

class Hatred
{
   
   public var gameObject:GameObject;
   
   public var total:int = 0;
   
   public function Hatred()
   {
      super();
   }
}
