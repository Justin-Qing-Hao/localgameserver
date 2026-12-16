package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import controllers.ClickRoleHead;
   import models.vo.module.HeartLevVo;
   import models.vo.module.HeartVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MedicalVo;
   
   public class HeartMedicalManager extends Singleton
   {
      
      private var p1:Node;
      
      private var p2:Node;
      
      private var currentNode:Node;
      
      public const maxLevel:int = 5;
      
      public function HeartMedicalManager()
      {
         super();
      }
      
      public static function getIns() : HeartMedicalManager
      {
         return Singleton.getIns(HeartMedicalManager);
      }
      
      public function initData(param1:Object) : void
      {
         p1 = new Node();
         p1.buildFromObject(param1.p1);
         if(param1.hasOwnProperty("p2"))
         {
            p2 = new Node();
            p2.buildFromObject(param1.p2);
         }
      }
      
      public function setType(param1:int, param2:int) : void
      {
         if(param1 == 0)
         {
            currentNode = p1;
         }
         else
         {
            currentNode = p2;
         }
         currentNode.type = param2;
      }
      
      public function get data() : Object
      {
         return currentNode.data;
      }
      
      public function setDataById(param1:int) : void
      {
         if(currentNode.data.hasOwnProperty(param1))
         {
            currentNode.data[param1]++;
         }
         else
         {
            currentNode.data[param1] = 1;
         }
      }
      
      public function hasFullHeartTotal() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:HeartVo = null;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("Heart");
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(currentNode.heart.hasOwnProperty(_loc2_.id))
            {
               if(_loc2_.maxLevel == currentNode.heart[_loc2_.id])
               {
                  _loc1_++;
               }
            }
            _loc3_++;
         }
         if(_loc1_ == _loc4_.length)
         {
            return true;
         }
         return false;
      }
      
      public function hasFullHeartOne(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:HeartVo = null;
         setType(ClickRoleHead.index,1);
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("Heart");
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_.id == param1 && currentNode.heart.hasOwnProperty(param1))
            {
               if(_loc2_.maxLevel == currentNode.heart[param1])
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getLowValue(param1:int, param2:int = 0) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:HeartLevVo = null;
         if(currentNode.heart.hasOwnProperty(param1))
         {
            _loc5_ = currentNode.heart[param1] + param2;
            _loc6_ = 1;
            while(_loc6_ <= _loc5_)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(param1 + "_" + _loc6_,"HeartLev") as HeartLevVo;
               _loc4_ += _loc3_.attributeV;
               _loc6_++;
            }
         }
         return _loc4_;
      }
      
      public function getTotalValue(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc9_:int = 0;
         var _loc7_:MedicalVo = null;
         var _loc5_:HeartVo = ItemVoManager.getIns().getConfigVoById(param1,"Heart") as HeartVo;
         _loc4_ = _loc5_.describe2;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         _loc8_ = getLowValue(param1);
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("Medical");
         _loc9_ = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc7_ = _loc2_[_loc9_];
            if(_loc7_.attributeT1 == _loc5_.attributeT)
            {
               if(currentNode.medical.hasOwnProperty(_loc7_.id))
               {
                  _loc6_ += _loc7_.attributeV1 * int(currentNode.medical[_loc7_.id]);
               }
            }
            _loc9_++;
         }
         _loc3_ = _loc8_ + _loc6_;
         return _loc4_ + (_loc3_ + "<font color=\'#ED5400\'>（初阶心法+" + _loc8_ + " 高阶心法+" + _loc6_ + "）</font>");
      }
      
      public function getHeartUpgradeTips(param1:int) : String
      {
         var _loc3_:HeartVo = ItemVoManager.getIns().getConfigVoById(param1,"Heart") as HeartVo;
         var _loc4_:int = int(currentNode.heart[param1]);
         return _loc3_.name + "心法提升至" + _loc4_ + "级," + _loc3_.describe + getLowValue(param1);
      }
   }
}

import com.wdcgame.utils.VoBasic;

class Node extends VoBasic
{
   
   public var heart:Object;
   
   public var medical:Object;
   
   public var type:int;
   
   public function Node()
   {
      super();
   }
   
   public function get data() : Object
   {
      if(type == 1)
      {
         return heart;
      }
      return medical;
   }
}
