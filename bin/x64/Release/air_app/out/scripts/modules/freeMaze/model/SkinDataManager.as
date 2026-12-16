package modules.freeMaze.model
{
   import com.wdcgame.utils.Singleton;
   import models.vo.module.FreeMazeShopVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class SkinDataManager
   {
      
      private var vos:Array;
      
      private var dict:Object = {};
      
      private var itemIds:Array = [];
      
      private var selectSkin:Object = {};
      
      private var myOwn:Object = {};
      
      public function SkinDataManager()
      {
         super();
      }
      
      public static function getIns() : SkinDataManager
      {
         return Singleton.getIns(SkinDataManager);
      }
      
      public function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:FreeMazeShopVo = null;
         if(vos == null)
         {
            vos = ItemVoManager.getIns().getConfigVosByKey("FreeMazeShop");
            Unify.arraySortByParam(vos,"order");
            _loc2_ = 0;
            while(_loc2_ < vos.length)
            {
               _loc1_ = vos[_loc2_];
               dict[_loc1_.id] = _loc1_;
               if(_loc1_.type == 0)
               {
                  itemIds.push(_loc1_.id.split("_")[1]);
               }
               _loc2_++;
            }
         }
      }
      
      public function setMyOwn() : void
      {
      }
      
      public function get data() : Array
      {
         return vos;
      }
      
      public function get skinConfigIds() : Array
      {
         return itemIds;
      }
      
      public function getVo(param1:int, param2:int) : FreeMazeShopVo
      {
         return dict[param1 + "_" + itemIds[param2]];
      }
      
      public function initSelectSkin(param1:Object) : void
      {
         selectSkin = param1 || {};
      }
      
      public function setSelectSkin(param1:int, param2:int) : void
      {
         selectSkin[param1] = param2;
      }
      
      public function getSelectSkin(param1:int) : int
      {
         return int(selectSkin[param1] || 0);
      }
      
      public function resetItemIds() : void
      {
      }
   }
}

