package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.engine.model.proxy.DungeonItemProxy;
   import com.wdcgame.utils.Singleton;
   
   public class ItemModelManager extends Singleton
   {
      
      private var _dunItems:Object = {};
      
      public function ItemModelManager()
      {
         super();
      }
      
      public static function getIns() : ItemModelManager
      {
         return Singleton.getIns(ItemModelManager);
      }
      
      public function getDunItemById(param1:int) : DungeonItemVO
      {
         var _loc2_:DungeonItemVO = null;
         _loc2_ = _dunItems[param1];
         if(_loc2_ == null)
         {
            _loc2_ = DungeonItemProxy.getConfigById(param1);
            if(!_loc2_)
            {
               return null;
            }
            _dunItems[_loc2_.id] = _loc2_;
         }
         return _loc2_;
      }
   }
}

