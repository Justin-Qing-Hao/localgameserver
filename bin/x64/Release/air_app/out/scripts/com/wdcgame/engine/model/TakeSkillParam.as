package com.wdcgame.engine.model
{
   import models.vo.module.ItemVoManager;
   
   public class TakeSkillParam
   {
      
      private var _acname:String;
      
      private var _skid:Number;
      
      private var _itemId:Number;
      
      public var curCd:Number = 0;
      
      private var _master:UserVOBase;
      
      public function TakeSkillParam(param1:String, param2:Number, param3:Number)
      {
         super();
         this._itemId = param3;
         this._skid = param2;
         this._acname = param1;
      }
      
      public function get master() : UserVOBase
      {
         return _master;
      }
      
      public function setMaster(param1:UserVOBase) : void
      {
         _master = param1;
      }
      
      public function get itemId() : Number
      {
         return _itemId;
      }
      
      public function get skid() : Number
      {
         return _skid;
      }
      
      public function get acname() : String
      {
         return _acname;
      }
      
      public function isSkill() : Boolean
      {
         return _skid >= 0;
      }
      
      public function isItem() : Boolean
      {
         return _itemId >= 0;
      }
      
      public function isEmoji() : Boolean
      {
         var _loc1_:* = undefined;
         if(_itemId > 0)
         {
            _loc1_ = ItemVoManager.getIns().getConfigVoById(_itemId);
            if(_loc1_ && _loc1_.propType == 2100)
            {
               return true;
            }
         }
         return false;
      }
   }
}

