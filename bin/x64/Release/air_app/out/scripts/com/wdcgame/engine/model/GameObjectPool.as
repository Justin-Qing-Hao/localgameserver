package com.wdcgame.engine.model
{
   import com.wdcgame.utils.Singleton;
   
   public class GameObjectPool extends Singleton
   {
      
      private var _pools:Object = {};
      
      public function GameObjectPool()
      {
         super();
      }
      
      public static function getIns() : GameObjectPool
      {
         return Singleton.getIns(GameObjectPool);
      }
      
      public function addGameObject(param1:IObjectPool, param2:String) : void
      {
         if(_pools.hasOwnProperty(param2) == false)
         {
            _pools[param2] = [];
         }
         _pools[param2].push(param1);
         param1.SetActive(false);
      }
      
      public function hasGameObject(param1:String) : IObjectPool
      {
         var _loc2_:* = null;
         if(_pools.hasOwnProperty(param1) == false)
         {
            return null;
         }
         if(_pools[param1].length > 0)
         {
            return _pools[param1][0];
         }
         return null;
      }
      
      public function getGameObject(param1:String) : IObjectPool
      {
         var _loc2_:IObjectPool = null;
         if(_pools.hasOwnProperty(param1) == false)
         {
            return null;
         }
         if(_pools[param1].length > 0)
         {
            _loc2_ = _pools[param1].shift();
            _loc2_.SetActive(true);
            return _loc2_;
         }
         return null;
      }
   }
}

