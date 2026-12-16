package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class KeySetVO extends VoBasic
   {
      
      private var key:Dictionary = new Dictionary();
      
      private var _isDelete:Boolean;
      
      public function KeySetVO()
      {
         super();
         setDefault();
      }
      
      public function get isDelete() : Boolean
      {
         return this._isDelete;
      }
      
      public function setDefault() : void
      {
         setKey(87,"walkUp");
         setKey(65,"walkLeft");
         setKey(83,"walkDown");
         setKey(68,"walkRight");
         setKey(74,"attack");
         setKey(75,"jumpNormal");
      }
      
      public function clear() : void
      {
         for(var _loc1_:String in key)
         {
            delete key[_loc1_];
         }
      }
      
      public function setKey(param1:uint, param2:String) : void
      {
         if(param1 == -1)
         {
            delete key[param2];
            return;
         }
         key[param2] = param1;
      }
      
      public function getActionByKey(param1:uint) : int
      {
         return key[param1];
      }
      
      public function getSkillActionByKey(param1:uint) : int
      {
         return -1;
      }
      
      public function indexOf(param1:uint) : Boolean
      {
         return key.hasOwnProperty(param1);
      }
      
      public function getKeyCodeByAction(param1:String) : uint
      {
         for(var _loc2_:String in key)
         {
            if(_loc2_ == param1)
            {
               return key[_loc2_];
            }
         }
         return null;
      }
      
      public function getObj() : Object
      {
         return this.key;
      }
      
      public function clone() : KeySetVO
      {
         var _loc2_:KeySetVO = new KeySetVO();
         for(var _loc1_:String in this.getObj())
         {
            _loc2_.setKey(this.getObj()[_loc1_],_loc1_);
         }
         return _loc2_;
      }
      
      override public function updateFromObject(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            this.setKey(param1[_loc2_],_loc2_);
         }
      }
      
      public function flagDelete() : void
      {
         this._isDelete = true;
      }
   }
}

