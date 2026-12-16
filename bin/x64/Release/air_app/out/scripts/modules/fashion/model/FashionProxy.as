package modules.fashion.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import controllers.ClickRoleHead;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.FashionExtractVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class FashionProxy extends RequestProxy
   {
      
      public static const NAME:String = "FashionProxy";
      
      public static var openType:int = 0;
      
      private static var _FasExtVo:FashionExtractVo;
      
      public function FashionProxy(param1:String = null, param2:Object = null)
      {
         super("FashionProxy",param2);
      }
      
      public static function get FasExtVo() : FashionExtractVo
      {
         if(!_FasExtVo)
         {
            _FasExtVo = Unify.vo(1,"FashionExtract");
         }
         return _FasExtVo;
      }
      
      public function compoundBatch(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.advanceByItem",compoundBack,param1);
      }
      
      public function compound(param1:Object) : void
      {
         var data:Object = param1;
         againSure(0,"合成后合成栏中的时装将消失，你确定要合成吗？").backFunction = (function():*
         {
            var backFun:Function;
            return backFun = function():void
            {
               sendMessage("scene.fashionHandler.advance",compoundBack,data);
            };
         })();
      }
      
      private function compoundBack(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         facade.sendNotification("CLEAR_ITEM");
         var _loc2_:Object = param1.fashion;
         var _loc4_:BagModelManager = BagModelManager.getIns();
         _loc4_.type = "fashion";
         if(param1.hasOwnProperty("consumeEntityId"))
         {
            _loc3_ = param1.consumeEntityId;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_.removeItemByEntityId(_loc3_[_loc5_]);
               _loc5_++;
            }
         }
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FASION",_loc2_);
         updateBodyFasion(_loc2_);
         alert(0,"合成成功");
      }
      
      public function extendsFashion(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.fashionInheritNew",extendsFashionBack,param1);
      }
      
      private function extendsFashionBack(param1:Object) : void
      {
         facade.sendNotification("CLEAR_ITEM");
         var _loc4_:Array = param1.consumeEntityId;
         var _loc5_:Object = param1.srcFashion;
         var _loc2_:Object = param1.fashion;
         var _loc3_:BagModelManager = BagModelManager.getIns();
         _loc3_.type = "fashion";
         _loc3_.updateItemByObject(_loc5_);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FASION",_loc2_);
         updateBodyFasion(_loc2_);
         alert(0,"传承成功");
      }
      
      private function updateBodyFasion(param1:Object) : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         var _loc3_:UserVO = ClickRoleHead.userVo;
         _loc3_.equipments.removeItemByEntityId(_loc2_.entityId);
         _loc3_.equipments.addItem(_loc2_);
         facade.sendNotification(Const.CMD_FASHION_SUIT,ClickRoleHead.index);
      }
      
      public function resolveFashion(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.discards",resolveFashionBack,param1);
      }
      
      private function resolveFashionBack(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         updateSaveData(param1);
         var _loc3_:BagModelManager = BagModelManager.getIns();
         _loc3_.type = "fashion";
         if(param1.hasOwnProperty("entityIds"))
         {
            _loc2_ = param1.entityIds;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_.removeItemByEntityId(_loc2_[_loc4_]);
               _loc4_++;
            }
         }
         facade.sendNotification("UPDATE_FASION");
      }
      
      public function baoZhuFashion(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.addBaoZhuExp",baoZhuFashionBack,param1);
      }
      
      private function baoZhuFashionBack(param1:Object) : void
      {
         var _loc5_:UserVO = null;
         var _loc3_:ItemVo = null;
         var _loc4_:Vector.<ItemVo> = undefined;
         var _loc2_:* = null;
         var _loc6_:int = 0;
         this.alert(1161);
         if(param1.baoZhu)
         {
            _loc5_ = ClickRoleHead.userVo;
            if(_loc5_.baoZhu.lv != param1.baoZhu.lv)
            {
               _loc4_ = _loc5_.equipments.fashions;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc3_ = new ItemVo();
                  _loc3_.buildFromObject(_loc4_[_loc6_].cloneToObject());
                  _loc5_.equipments.removeItemByEntityId(_loc3_.entityId);
                  _loc6_++;
               }
               _loc5_.baoZhu = param1.baoZhu;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc3_ = new ItemVo();
                  _loc3_.buildFromObject(_loc4_[_loc6_].cloneToObject());
                  _loc3_.setBaoZhuLevel(param1.baoZhu.lv);
                  _loc5_.equipments.addItem(_loc3_);
                  _loc6_++;
               }
               facade.sendNotification(Const.CMD_FASHION_SUIT,ClickRoleHead.index);
               BagModelManager.getIns().setBaoZhuLevel(_loc5_);
            }
            else
            {
               _loc5_.baoZhu = param1.baoZhu;
            }
         }
         updateSaveData(param1);
         facade.sendNotification("UPDATE_BAOZHU");
      }
   }
}

