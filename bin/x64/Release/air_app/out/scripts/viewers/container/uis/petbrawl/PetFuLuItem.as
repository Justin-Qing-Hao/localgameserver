package viewers.container.uis.petbrawl
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.net.AssetsURL;
   import models.constants.ResistType;
   import models.vo.pet.PetBattleFuLuVo;
   
   public class PetFuLuItem
   {
      
      private var vo:PetBattleFuLuVo;
      
      private var _param:Object;
      
      private var _canNotUseFuLu:Boolean;
      
      private var _playerId:Number;
      
      public function PetFuLuItem(param1:PetBattleFuLuVo, param2:Number)
      {
         super();
         this._playerId = param2;
         this.vo = param1;
         if(!this.vo.target_me_petIds)
         {
            this.vo.target_me_petIds = [];
         }
         if(!this.vo.target_me_buffIds)
         {
            this.vo.target_me_buffIds = [];
         }
         if(!this.vo.target_enemy_petIds)
         {
            this.vo.target_enemy_petIds = [];
         }
         if(!this.vo.target_enemy_buffIds)
         {
            this.vo.target_enemy_buffIds = [];
         }
      }
      
      public function get playerId() : Number
      {
         return _playerId;
      }
      
      public function get canNotUseFuLu() : Boolean
      {
         return _canNotUseFuLu;
      }
      
      public function set canNotUseFuLu(param1:Boolean) : void
      {
         _canNotUseFuLu = param1;
      }
      
      public function get param() : Object
      {
         if(vo.param && !_param)
         {
            _param = JSON.parse(vo.param);
         }
         return _param;
      }
      
      public function get icon() : String
      {
         return AssetsURL.getIconUrl(vo.icon);
      }
      
      public function getBuffOnStart(param1:Number, param2:Boolean) : Array
      {
         var _loc3_:Array = [];
         if(this.vo.effect_type == 1)
         {
            if(param2 && this.vo.target_me && (this.vo.target_me_petIds.length == 0 || this.vo.target_me_petIds.indexOf(param1 + "") != -1))
            {
               _loc3_ = _loc3_.concat(this.vo.target_me_buffIds);
            }
            if(!param2 && this.vo.target_enemy && (this.vo.target_enemy_petIds.length == 0 || this.vo.target_enemy_petIds.indexOf(param1 + "") != -1))
            {
               _loc3_ = _loc3_.concat(this.vo.target_enemy_buffIds);
            }
         }
         return _loc3_;
      }
      
      public function getEffectOnStart(param1:Number, param2:Boolean) : Boolean
      {
         if(this.vo.effect_type == 2)
         {
            if(param2 && this.vo.target_me)
            {
               return true;
            }
            if(!param2 && this.vo.target_enemy)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getPropertyOnStart() : Boolean
      {
         if(this.vo.effect_type == 3)
         {
            return true;
         }
         return false;
      }
      
      public function getPropertySwitchOnStart() : Boolean
      {
         if(this.vo.effect_type == 4)
         {
            return true;
         }
         return false;
      }
      
      public function getOtherCanNotUseFuLu() : Boolean
      {
         if(this.vo.effect_type == 5)
         {
            return true;
         }
         return false;
      }
      
      public function getResistBuffs(param1:ManConfigVO, param2:ManConfigVO) : Array
      {
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:* = undefined;
         var _loc9_:int = 0;
         var _loc6_:Array = [];
         if(this.vo.effect_type == 6)
         {
            _loc5_ = [];
            _loc4_ = [];
            _loc3_ = -2147483647;
            _loc8_ = -2147483647;
            _loc7_ = 0;
            while(_loc7_ < ResistType.Types.length)
            {
               _loc10_ = ResistType.Types[_loc7_];
               if(_loc10_)
               {
                  if(param1.hasOwnProperty(_loc10_))
                  {
                     if(param1[_loc10_] >= _loc3_)
                     {
                        _loc3_ = int(param1[_loc10_]);
                        _loc5_.push(_loc10_);
                     }
                  }
                  if(param2.hasOwnProperty(_loc10_))
                  {
                     if(param2[_loc10_] >= _loc8_)
                     {
                        _loc8_ = int(param2[_loc10_]);
                        _loc4_.push(_loc10_);
                     }
                  }
               }
               _loc7_++;
            }
            _loc9_ = 0;
            while(_loc9_ < _loc5_.length)
            {
               if(_loc4_.indexOf(this.param.counter[_loc5_[_loc9_]]) > -1)
               {
                  _loc6_ = _loc6_.concat(this.vo.target_me_buffIds);
                  break;
               }
               _loc9_++;
            }
         }
         return _loc6_;
      }
      
      public function isFuLu() : Boolean
      {
         return vo.type == "petBtlFuLu";
      }
   }
}

