package models.managers
{
   import com.wdcgame.utils.Singleton;
   import viewers.component.NewAddHpNumber;
   import viewers.component.NewBaoJiNumber;
   import viewers.component.NewBaoJiNumber2;
   import viewers.component.NewBleedNumber;
   import viewers.component.NewBleedNumber2;
   import viewers.component.NewPlayerBleedNumber;
   import viewers.component.NewRealBaoJiNumber;
   import viewers.component.NewSanbiNumber;
   
   public class NumberManager extends Singleton
   {
      
      private var _poolNormal:Array = [];
      
      private var _poolNormal2:Array = [];
      
      private var _poolBaoJi:Array = [];
      
      private var _poolRealBaoJi:Array = [];
      
      private var _poolBaoJi2:Array = [];
      
      private var _poolSanBi:Array = [];
      
      private var _numbers:Array = [];
      
      private var _poolPlayerBleed:Array = [];
      
      private var _poolAddHp:Array = [];
      
      public function NumberManager()
      {
         super();
      }
      
      public static function getIns() : NumberManager
      {
         return Singleton.getIns(NumberManager);
      }
      
      public function putNumber(param1:NewBleedNumber) : void
      {
         _poolNormal.push(param1);
      }
      
      public function putNumber2(param1:NewBleedNumber2) : void
      {
         _poolNormal2.push(param1);
      }
      
      public function putBaoJINumber(param1:NewBaoJiNumber) : void
      {
         _poolBaoJi.push(param1);
      }
      
      public function putRealBaoJINumber(param1:NewRealBaoJiNumber) : void
      {
         _poolRealBaoJi.push(param1);
      }
      
      public function putBaoJINumber2(param1:NewBaoJiNumber2) : void
      {
         _poolBaoJi2.push(param1);
      }
      
      public function putSanBiNumber(param1:NewSanbiNumber) : void
      {
         _poolSanBi.push(param1);
      }
      
      public function putPlayerBleedNumber(param1:NewPlayerBleedNumber) : void
      {
         _poolPlayerBleed.push(param1);
      }
      
      public function putAddHpNumber(param1:NewAddHpNumber) : void
      {
         _poolAddHp.push(param1);
      }
      
      public function getNumber() : NewBleedNumber
      {
         var _loc1_:NewBleedNumber = null;
         if(_poolNormal.length > 0)
         {
            _loc1_ = _poolNormal.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewBleedNumber();
      }
      
      public function getNumber2() : NewBleedNumber2
      {
         var _loc1_:NewBleedNumber2 = null;
         if(_poolNormal2.length > 0)
         {
            _loc1_ = _poolNormal2.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewBleedNumber2();
      }
      
      public function clear() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _poolNormal.length)
         {
            _poolNormal[_loc6_].Clear();
            _loc6_++;
         }
         _poolNormal.length = 0;
         _loc5_ = 0;
         while(_loc5_ < _poolBaoJi.length)
         {
            _poolBaoJi[_loc5_].Clear();
            _loc5_++;
         }
         _poolBaoJi.length = 0;
         _loc4_ = 0;
         while(_loc4_ < _poolSanBi.length)
         {
            _poolSanBi[_loc4_].Clear();
            _loc4_++;
         }
         _poolSanBi.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _poolPlayerBleed.length)
         {
            _poolPlayerBleed[_loc3_].Clear();
            _loc3_++;
         }
         _poolPlayerBleed.length = 0;
         _loc2_ = 0;
         while(_loc2_ < _poolAddHp.length)
         {
            _poolAddHp[_loc2_].Clear();
            _loc2_++;
         }
         _poolAddHp.length = 0;
         _loc1_ = 0;
         while(_loc1_ < _poolRealBaoJi.length)
         {
            _poolRealBaoJi[_loc1_].Clear();
            _loc1_++;
         }
         _poolRealBaoJi.length = 0;
      }
      
      public function getBaoJiNumber() : NewBaoJiNumber
      {
         var _loc1_:NewBaoJiNumber = null;
         if(_poolBaoJi.length > 0)
         {
            _loc1_ = _poolBaoJi.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewBaoJiNumber();
      }
      
      public function getRealBaoJiNumber() : NewRealBaoJiNumber
      {
         var _loc1_:NewRealBaoJiNumber = null;
         if(_poolRealBaoJi.length > 0)
         {
            _loc1_ = _poolRealBaoJi.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewRealBaoJiNumber();
      }
      
      public function getBaoJiNumber2() : NewBaoJiNumber2
      {
         var _loc1_:NewBaoJiNumber2 = null;
         if(_poolBaoJi2.length > 0)
         {
            _loc1_ = _poolBaoJi2.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewBaoJiNumber2();
      }
      
      public function getSanBi() : NewSanbiNumber
      {
         var _loc1_:NewSanbiNumber = null;
         if(_poolSanBi.length > 0)
         {
            _loc1_ = _poolSanBi.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewSanbiNumber();
      }
      
      public function getPlayerBleed() : NewPlayerBleedNumber
      {
         var _loc1_:NewPlayerBleedNumber = null;
         if(_poolPlayerBleed.length > 0)
         {
            _loc1_ = _poolPlayerBleed.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewPlayerBleedNumber();
      }
      
      public function getAddHp() : NewAddHpNumber
      {
         var _loc1_:NewAddHpNumber = null;
         if(_poolAddHp.length > 0)
         {
            _loc1_ = _poolAddHp.shift();
            _loc1_.init();
            return _loc1_;
         }
         return new NewAddHpNumber();
      }
   }
}

