package com.ywxgame.controller
{
   import models.GameData;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.utils.FashionSuitProperty;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FashionSuitCmd extends SimpleCommand
   {
      
      public function FashionSuitCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:UserVO = null;
         var _loc2_:int = 0;
         Const.CMD_FASHION_SUIT;
         var _loc3_:Object = param1.getBody();
         if(_loc3_.hasOwnProperty("userVo"))
         {
            _loc4_ = _loc3_.userVo;
            setSuit(_loc4_);
         }
         else
         {
            _loc2_ = int(_loc3_);
            if(_loc2_ == 2)
            {
               setSuit(getUserVo(0));
               setSuit(getUserVo(1));
            }
            else
            {
               setSuit(getUserVo(_loc2_));
            }
         }
      }
      
      private function getUserVo(param1:int) : UserVO
      {
         if(param1 == 0)
         {
            return UserModelManager.getIns().playerUserVo1;
         }
         return UserModelManager.getIns().playerUserVo2;
      }
      
      private function setSuit(param1:UserVO) : void
      {
         var _loc3_:Vector.<ItemVo> = undefined;
         var _loc2_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc5_:FashionSuitProperty = null;
         if(param1)
         {
            _loc3_ = param1.equipments.fashions;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc6_];
               if(!_loc4_.fashionHasTime)
               {
                  return;
               }
               _loc5_ = new FashionSuitProperty(_loc4_,param1);
               if(_loc5_.getSuitItemVo())
               {
                  _loc2_ = _loc5_.getSuitItemVo();
                  break;
               }
               _loc6_++;
            }
            changeUserProperty(param1,_loc2_);
         }
      }
      
      private function changeUserProperty(param1:UserVO, param2:ItemVo) : void
      {
         if(param1.equipments.suit)
         {
            param1.equipments.removeItem(param1.equipments.suit);
         }
         if(param2)
         {
            param1.equipments.addItem(param2);
         }
         if(param1.userId == GameData.uid)
         {
            facade.sendNotification("UPDATE_ITEM");
         }
      }
   }
}

