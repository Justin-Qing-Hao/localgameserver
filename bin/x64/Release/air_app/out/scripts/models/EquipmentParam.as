package models
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import models.vo.PetUserVO;
   import models.vo.players.ItemVo;
   
   public class EquipmentParam
   {
      
      public static const CHANGE_YF_MZ_WQ:uint = 1;
      
      public static const CHANGE_PET_TAKE:uint = 2;
      
      public static const CHANGE_MAGICWEAPON_TAKE:uint = 3;
      
      public static const SHOW_FASHION:uint = 4;
      
      public static const CHANGE_MAN_TITLE:uint = 5;
      
      public static const SHOW_WING:uint = 6;
      
      public static const CHANGE_FAIRY_TAKE:uint = 7;
      
      public static const CHANGE_PET_BADGE:uint = 8;
      
      public static const CHANGE_HALO:uint = 9;
      
      public static const SHOW_HALO:uint = 10;
      
      public static const CHANGE_PETELF_TAKE:uint = 11;
      
      public static const SHOW_TITLE:uint = 12;
      
      public static const CHANGE_WEAPON_SPIRIT_TAKE:uint = 13;
      
      public static const SHOW_WEAPON_SPIRIT:uint = 14;
      
      private var _resourceId:int;
      
      private var _itemPart:String;
      
      private var _userId:Number;
      
      private var _pNum:int;
      
      private var _petUserVo:PetUserVO;
      
      private var _type:uint;
      
      private var _itemVo:ItemVo;
      
      private var _isTake:Boolean;
      
      private var _isShow:Boolean;
      
      private var _pbadgeId:int;
      
      private var _haloId:Number;
      
      public var deleted:Boolean;
      
      public function EquipmentParam()
      {
         super();
      }
      
      public function get haloId() : Number
      {
         return _haloId;
      }
      
      public function get pbadgeId() : int
      {
         return _pbadgeId;
      }
      
      public function get isShow() : Boolean
      {
         return _isShow;
      }
      
      public function get isTake() : Boolean
      {
         return _isTake;
      }
      
      public function set resourceId(param1:int) : void
      {
         _resourceId = param1;
      }
      
      public function ChangeYf_Mz_Wp_Cb(param1:Number, param2:int, param3:String, param4:int) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._itemPart = param3;
         this._resourceId = param4;
         this._type = 1;
      }
      
      public function ChangeFashionSuit(param1:Number, param2:int, param3:Boolean) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._isShow = param3;
         this._type = 4;
      }
      
      public function ChangeShowWing(param1:Number, param2:int, param3:Boolean) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._isShow = param3;
         this._type = 6;
      }
      
      public function ChangeShowHalo(param1:Number, param2:int, param3:Boolean) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._isShow = param3;
         this._type = 10;
      }
      
      public function ChangeShowTitle(param1:Number, param2:int, param3:Boolean) : void
      {
         this._isTake = param3;
         this._userId = param1;
         this._pNum = param2;
         this._type = 12;
      }
      
      public function ChangeShowWeaponSpirit(param1:Number, param2:int, param3:Boolean) : void
      {
         this._isTake = param3;
         this._userId = param1;
         this._pNum = param2;
         this._type = 14;
      }
      
      public function ChangePet(param1:Number, param2:int, param3:PetUserVO, param4:Boolean) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._petUserVo = param3;
         this._petUserVo.isTake = param4;
         this._type = 2;
      }
      
      public function ChangePetElf(param1:Number, param2:int, param3:PetUserVO, param4:Boolean) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._petUserVo = param3;
         this._isTake = param4;
         this._type = 11;
      }
      
      public function ChangeMagicWeapon(param1:Number, param2:int, param3:ItemVo, param4:Boolean) : void
      {
         this._isTake = param4;
         this._userId = param1;
         this._pNum = param2;
         this._itemVo = param3;
         this._type = 3;
      }
      
      public function ChangeFairy(param1:Number, param2:int, param3:ItemVo, param4:Boolean) : void
      {
         this._isTake = param4;
         this._userId = param1;
         this._pNum = param2;
         this._itemVo = param3;
         this._type = 7;
      }
      
      public function ChangeWeaponSpirit(param1:Number, param2:int, param3:ItemVo, param4:Boolean) : void
      {
         this._isTake = param4;
         this._userId = param1;
         this._pNum = param2;
         this._itemVo = param3;
         this._type = 13;
      }
      
      public function ChangeManTitle(param1:Number, param2:int, param3:int, param4:Boolean) : void
      {
         this._isTake = param4;
         this._userId = param1;
         this._pNum = param2;
         this._type = 5;
         this._resourceId = param3;
      }
      
      public function ChangePetBadge(param1:Number, param2:int, param3:int) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._type = 8;
         this._pbadgeId = param3;
         this._isTake = this._pbadgeId > 0;
      }
      
      public function ChangeHalo(param1:Number, param2:int, param3:Number) : void
      {
         this._userId = param1;
         this._pNum = param2;
         this._type = 9;
         this._isTake = param3 > 0;
         this._haloId = param3;
      }
      
      public function get type() : uint
      {
         return _type;
      }
      
      public function get petUserVo() : PetUserVO
      {
         return _petUserVo;
      }
      
      public function get pNum() : int
      {
         return _pNum;
      }
      
      public function get userId() : Number
      {
         return _userId;
      }
      
      public function get itemPart() : String
      {
         return _itemPart;
      }
      
      public function get resourceId() : int
      {
         return _resourceId;
      }
      
      public function getResUrl() : String
      {
         var _loc1_:ResourceVO = ResourceManager.getIns().getResourceByID(_resourceId);
         if(!_loc1_)
         {
            return null;
         }
         return _loc1_.getManNormalURL();
      }
      
      public function getResType() : int
      {
         var _loc1_:ResourceVO = ResourceManager.getIns().getResourceByID(_resourceId);
         if(!_loc1_)
         {
            return null;
         }
         return _loc1_.resourceType;
      }
      
      public function getPart() : String
      {
         var _loc1_:String = null;
         switch(_itemPart)
         {
            case "armor":
            case "fashionArmor":
               _loc1_ = "yf";
               break;
            case "weapon":
            case "fashionWeapon":
               _loc1_ = "wq";
               break;
            case "helmet":
            case "fashionHelmet":
               _loc1_ = "mz";
               break;
            case "wing":
               _loc1_ = "cb";
         }
         return _loc1_;
      }
      
      public function getPartIsFashion() : Boolean
      {
         var _loc1_:Boolean = false;
         switch(_itemPart)
         {
            case "fashionArmor":
               _loc1_ = true;
               break;
            case "fashionWeapon":
               _loc1_ = true;
               break;
            case "fashionHelmet":
               _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function destroy() : void
      {
         this.deleted = true;
      }
   }
}

