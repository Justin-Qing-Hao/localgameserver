package modules.utils.prop
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.Bitmap;
   import localfix.ResourceLifecycle;
   import models.managers.DateModelManager;
   import models.vo.GameDataSystemData;
   import models.vo.fairy.FairyVo;
   import models.vo.module.EmojiVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionVo;
   import models.vo.module.FormationFlagVo;
   import models.vo.module.HaloFacadeVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.MazePropConfigVO;
   import models.vo.module.MonsterCardVo;
   import models.vo.module.PropVo;
   import models.vo.module.RuneVo;
   import models.vo.module.TitleVo;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.pet.PetBattleFuLuVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicSprite;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   
   public class Prop extends BasicSprite
   {
      
      public static const BATTLE_BOX:int = 2;
      
      protected var renewIcon:Bitmap;
      
      protected var lockIcon:Bitmap;
      
      protected var icon:Bitmap;
      
      protected var _itemVo:ItemVo;
      
      protected var _propVo:PropVo;
      
      protected var _equipmentVo:EquipmentVo;
      
      protected var _fashionVo:FashionVo;
      
      protected var _magicweaponVo:MagicweaponVo;
      
      protected var _titleVo:TitleVo;
      
      protected var _featherVo:FeatherVo;
      
      protected var _wingVo:WingVo;
      
      protected var _fairyVo:FairyVo;
      
      protected var _formationFlagVo:FormationFlagVo;
      
      protected var _runeVo:RuneVo;
      
      protected var _skillVo:SkillConfigVO;
      
      protected var _mazePropVo:MazePropConfigVO;
      
      protected var _emojiVo:EmojiVo;
      
      protected var _monsterCardVo:MonsterCardVo;
      
      protected var _petElfVo:PetElfVo;
      
      protected var _haloFacadeVo:HaloFacadeVo;
      
      protected var _petBattleFuLuVo:PetBattleFuLuVo;
      
      protected var _weaponSpiritVo:WeaponSpiritVo;
      
      protected var _ID:int;
      
      protected var _Name:String = "prop";
      
      protected var _quality:int = 0;
      
      protected var _itemType:String;
      
      protected var _propType:int = 0;
      
      protected var _part:String = "";
      
      protected var url:String;
      
      public var isSmoothing:Boolean = false;
      
      public var isCenter:Boolean = true;
      
      public var data:Object = {};
      
      public function Prop(param1:int)
      {
         super();
         if(param1)
         {
            this.setPropId(param1);
         }
      }
      
      public function setPropId(param1:int) : void
      {
         _ID = param1;
         initProp();
         setConfigVo();
      }
      
      protected function initProp() : void
      {
         ResourceLifecycle.cancelPicture(this);
         var _loc2_:ResourceVO = null;
         var _loc1_:int = 50;
         if(ItemVoManager.getIns().getSkillVo(ID))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getSkillVo(ID).resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"PetSkill"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getPetSkillVo(ID).resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"MagicweaponEffect"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"MagicweaponEffect").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"WingId"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"WingId").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"WingFacade"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"WingFacade").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"MonsterCard"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"MonsterCard").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"Halo"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"Halo").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"HaloFacade"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"HaloFacade").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"PetElf"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"PetElf").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"WeaponSpirit"))
         {
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID,"WeaponSpirit").resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"FairyId"))
         {
            if(!itemVo)
            {
               return;
            }
            _loc2_ = ItemVoManager.getIns().getResourceVo(ItemVoManager.getIns().getConfigVoById(ID + "_" + itemVo.step,"Fairy").resourceId);
         }
         else if(ItemVoManager.getIns().hasMazePropById(ID))
         {
            _mazePropVo = ItemVoManager.getIns().getMazePropById(ID);
            _loc2_ = ItemVoManager.getIns().getResourceVo(_mazePropVo.resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"Emoji"))
         {
            _emojiVo = Unify.vo(ID,"Emoji");
            _loc2_ = ItemVoManager.getIns().getResourceVo(_emojiVo.resourceId);
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID,"PetBattleFuLu"))
         {
            url = ItemVoManager.getIns().getConfigVoById(ID,"PetBattleFuLu").icon;
         }
         else if(ItemVoManager.getIns().hasConfigVoById(ID))
         {
            _loc2_ = ResourceManager.getIns().getResourceByID(ItemVoManager.getIns().getConfigVoById(ID)["resourceId"]);
         }
         if(!_loc2_ && !url)
         {
            return;
         }
         if(!url)
         {
            url = _loc2_.icon2;
         }
         if(PropList.data[url] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            ResourceLifecycle.picture(this,AssetManager.getIns(),AssetsURL.getIconUrl(url),this.onComplete,this.removeIcon);
            this.addChild(icon);
            icon.smoothing = true;
            icon.width = icon.height = _loc1_;
         }
         else
         {
            addIcon();
         }
      }
      
      protected function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         PropList.data[url] = _loc2_.bitmap.bitmapData.clone();
         addIcon();
      }
      
      protected function removeIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
      }
      
      protected function addIcon() : void
      {
         this.removeIcon();
         icon = PropList.getClone(url);
         this.addChildAt(icon,0);
         this.updatePos();
         if(isSmoothing)
         {
            icon.smoothing = true;
         }
         this.newDispatchEvent("complete");
      }
      
      public function updatePos(param1:Number = 0, param2:Number = 0) : void
      {
         if(this.parent && isCenter)
         {
            if(this.parent is PropBody)
            {
               this.x = (PropBody(this.parent).rect.width - icon.width >> 1) + param1;
               this.y = (PropBody(this.parent).rect.height - icon.height >> 1) + param2;
            }
            else
            {
               this.x = (this.parent.width - icon.width >> 1) + param1;
               this.y = (this.parent.height - icon.height >> 1) + param2;
            }
         }
      }
      
      public function get classType() : int
      {
         return ItemVoManager.getIns().getPropClass(ID);
      }
      
      protected function setConfigVo() : void
      {
         var _loc5_:Boolean = false;
         var _loc2_:MagicweaponVo = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         if(ID.toString().length < 9)
         {
            if(_mazePropVo)
            {
               _Name = _mazePropVo.name;
               _quality = _mazePropVo.quality;
               _propType = _mazePropVo.propType;
            }
            return;
         }
         var _loc3_:int = classType;
         if(_loc3_ == 10)
         {
            _loc5_ = ItemVoManager.getIns().hasConfigVoById(ID);
            if(_loc5_ == false)
            {
               _Name = "更新后可正常显示";
               return;
            }
            _propVo = (ItemVoManager.getIns().getPropVoById(ID) as PropVo).clone;
            _Name = _propVo.name;
            _quality = _propVo.quality;
            _itemType = "item";
            _propType = _propVo.propType;
         }
         else if(_loc3_ == 11)
         {
            _equipmentVo = (ItemVoManager.getIns().getConfigVoById(ID) as EquipmentVo).clone;
            _Name = _equipmentVo.name;
            _quality = _equipmentVo.quality;
            _itemType = "equipment";
            _propType = -1;
            _part = _equipmentVo.part;
         }
         else if(_loc3_ == 12)
         {
            _fashionVo = (ItemVoManager.getIns().getConfigVoById(ID) as FashionVo).clone;
            _Name = _fashionVo.name;
            _quality = _fashionVo.quality;
            _itemType = "fashion";
            _propType = -1;
            _part = _fashionVo.part;
         }
         else if(_loc3_ == 13)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVoById(ID) as MagicweaponVo;
            if(_loc2_)
            {
               _magicweaponVo = _loc2_.clone;
               _Name = _magicweaponVo.name;
               _quality = _magicweaponVo.quality;
               _itemType = "amulet";
               _propType = -1;
               _part = _magicweaponVo.part;
            }
         }
         else if(_loc3_ == 14)
         {
            _titleVo = (ItemVoManager.getIns().getConfigVoById(ID) as TitleVo).clone;
            _Name = _titleVo.name;
            _quality = _titleVo.quality;
            _itemType = "amulet";
            _propType = -1;
            _part = _titleVo.part;
         }
         else if(_loc3_ == 16)
         {
            _featherVo = (ItemVoManager.getIns().getConfigVoById(ID,"Feather") as FeatherVo).clone;
            _Name = _featherVo.name;
            _quality = _featherVo.quality;
            _itemType = "feather";
            _propType = -1;
            _part = _featherVo.part;
         }
         else if(_loc3_ == 15)
         {
            _loc1_ = 1;
            if(itemVo)
            {
               _loc1_ = itemVo.level;
            }
            _wingVo = (ItemVoManager.getIns().getConfigVoById(ID + "_" + _loc1_) as WingVo).clone;
            _Name = _wingVo.name;
            _quality = _wingVo.quality;
            _itemType = "wing";
            _propType = -1;
            _part = _wingVo.part;
         }
         else if(_loc3_ == 19)
         {
            _loc4_ = 1;
            if(itemVo)
            {
               _loc4_ = itemVo.step;
            }
            _fairyVo = (ItemVoManager.getIns().getConfigVoById(ID + "_" + _loc4_) as FairyVo).clone;
            _Name = _fairyVo.name;
            _quality = _fairyVo.quality;
            _itemType = "fairy";
            _propType = -1;
            _part = _fairyVo.part;
         }
         else if(_loc3_ == 20)
         {
            _monsterCardVo = (ItemVoManager.getIns().getConfigVoById(ID,"MonsterCard") as MonsterCardVo).clone;
            _Name = _monsterCardVo.name;
            _quality = _monsterCardVo.quality;
            _propType = -1;
         }
         else if(_loc3_ == 21)
         {
            _runeVo = (ItemVoManager.getIns().getConfigVoById(ID,"Rune") as RuneVo).clone;
            _Name = _runeVo.name;
            _quality = _runeVo.quality;
            _itemType = "rune";
            _propType = -1;
            _part = _runeVo.part;
         }
         else if(_loc3_ == 22)
         {
            _formationFlagVo = (ItemVoManager.getIns().getConfigVoById(ID,"FormationFlag") as FormationFlagVo).clone;
            _Name = _formationFlagVo.name;
            _quality = _formationFlagVo.quality;
            _itemType = "formationFlag";
            _propType = -1;
            _part = _formationFlagVo.part;
         }
         else if(_loc3_ == 24)
         {
            _petElfVo = Unify.vo(ID,"PetElf");
            _Name = _petElfVo.name;
            _quality = _petElfVo.quality;
            _itemType = "petElf";
            _propType = -1;
            _part = _petElfVo.part;
         }
         else if(_loc3_ == 23)
         {
            _haloFacadeVo = Unify.vo(ID,"HaloFacade");
            if(_haloFacadeVo)
            {
               _Name = _haloFacadeVo.name;
               _quality = _haloFacadeVo.quality;
               _propType = -1;
            }
         }
         else if(_loc3_ == 27 || _loc3_ == 26)
         {
            _petBattleFuLuVo = Unify.vo(ID,"PetBattleFuLu");
            _Name = _petBattleFuLuVo.name;
            _quality = _petBattleFuLuVo.quality;
            _itemType = _loc3_ == 27 ? "petBtlFuLu" : "petBtlTianFu";
            _propType = -1;
         }
         else if(_loc3_ == 28)
         {
            _weaponSpiritVo = Unify.vo(ID,"WeaponSpirit");
            _Name = _weaponSpiritVo.name;
            _quality = _weaponSpiritVo.quality;
            _itemType = "weaponSpirit";
            _propType = -1;
         }
         else if(_loc3_ == 29)
         {
            _emojiVo = Unify.vo(ID,"Emoji");
            _Name = _emojiVo.name;
            _quality = _emojiVo.quality;
            _itemType = "emoji";
            _propType = -1;
         }
      }
      
      public function get Quality() : Object
      {
         var _loc1_:Object = PropColor.getColorType(_quality);
         _loc1_.quality = _quality;
         return _loc1_;
      }
      
      public function get ID() : int
      {
         return _ID;
      }
      
      public function get Name() : String
      {
         return _Name;
      }
      
      public function get propVo() : PropVo
      {
         return _propVo;
      }
      
      public function get equipmentVo() : EquipmentVo
      {
         return _equipmentVo;
      }
      
      public function get magicweaponVo() : MagicweaponVo
      {
         return _magicweaponVo;
      }
      
      public function get fashionVo() : FashionVo
      {
         return _fashionVo;
      }
      
      public function get wingVo() : WingVo
      {
         return _wingVo;
      }
      
      public function get fairyVo() : FairyVo
      {
         return _fairyVo;
      }
      
      public function get featherVo() : FeatherVo
      {
         return _featherVo;
      }
      
      public function get titleVo() : TitleVo
      {
         return _titleVo;
      }
      
      public function get runeVo() : RuneVo
      {
         return _runeVo;
      }
      
      public function get mazePropVo() : MazePropConfigVO
      {
         return _mazePropVo;
      }
      
      public function get monsterCardVo() : MonsterCardVo
      {
         return _monsterCardVo;
      }
      
      public function get formationFlagVo() : FormationFlagVo
      {
         return _formationFlagVo;
      }
      
      public function get petElfVo() : PetElfVo
      {
         return _petElfVo;
      }
      
      public function get petBattleFuLuVo() : PetBattleFuLuVo
      {
         return _petBattleFuLuVo;
      }
      
      public function get haloFacadeVo() : HaloFacadeVo
      {
         return _haloFacadeVo;
      }
      
      public function get weaponSpiritVo() : WeaponSpiritVo
      {
         return _weaponSpiritVo;
      }
      
      public function get emojiVo() : EmojiVo
      {
         return _emojiVo;
      }
      
      public function get itemVo() : ItemVo
      {
         return _itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         var _loc2_:String = null;
         _itemVo = param1;
         if(_equipmentVo)
         {
            _equipmentVo.buildFromObject(param1.cloneToObject());
            addNewIcon();
         }
         else if(_magicweaponVo)
         {
            if(param1.fiveElementNames != "")
            {
               _magicweaponVo.buildFromObject(param1.cloneToObject());
            }
            addNewIcon();
         }
         else if(_fashionVo)
         {
            _fashionVo.buildFromObject(param1.cloneToObject());
            _loc2_ = DateModelManager.getIns().getTimeString(itemVo.expiredTime - itemVo.startTime);
            if(itemVo.startTime != 0 && itemVo.expiredTime != -1 && _loc2_ == "-1")
            {
               renewIcon = MaterialManager.getIns().getBitmap("renew_icon");
               renewIcon.x = renewIcon.y = -5;
               this.addChild(renewIcon);
            }
            addNewIcon();
         }
         else if(_titleVo)
         {
            _titleVo.buildFromObject(param1.cloneToObject());
         }
         else if(_featherVo)
         {
            if(param1.entityId != null)
            {
               _featherVo.buildFromObject(param1.cloneToObject());
            }
         }
         else if(_wingVo)
         {
            this.setConfigVo();
         }
         else if(_fairyVo)
         {
            this.removeIcon();
            this.setConfigVo();
            this.initProp();
         }
         else if(_mazePropVo)
         {
            this.setConfigVo();
         }
         else if(_runeVo)
         {
            this.setConfigVo();
         }
         else if(_propVo)
         {
            this.addNewIcon();
         }
         checkLock();
      }
      
      private function addNewIcon() : void
      {
         if(GameDataSystemData.systemData.readSo().hideNew)
         {
            return;
         }
         if(itemVo && itemVo.isNew == true)
         {
            renewIcon = MaterialManager.getIns().getBitmap("new_icon");
            this.addChild(renewIcon);
         }
      }
      
      public function hideRenew() : void
      {
         if(renewIcon)
         {
            renewIcon.visible = false;
         }
      }
      
      public function checkLock() : void
      {
         if(_itemVo.lock)
         {
            lockIcon = MaterialManager.getIns().getBitmap("minLock");
            this.addChild(lockIcon);
         }
         else if(lockIcon)
         {
            this.removeChild(lockIcon);
            lockIcon = null;
         }
      }
      
      override public function dispose() : void
      {
         ResourceLifecycle.cancelPicture(this);
         super.dispose();
         renewIcon = null;
         icon = null;
         lockIcon = null;
         _itemVo = null;
         _propVo = null;
         _equipmentVo = null;
         _magicweaponVo = null;
         _wingVo = null;
         _featherVo = null;
         _haloFacadeVo = null;
      }
      
      public function get itemType() : String
      {
         return _itemType;
      }
      
      public function get propType() : int
      {
         return _propType;
      }
      
      public function get part() : String
      {
         return _part;
      }
      
      public function get skillVo() : SkillConfigVO
      {
         return _skillVo;
      }
      
      public function set skillVo(param1:SkillConfigVO) : void
      {
         _skillVo = param1;
         _Name = param1.name;
      }
      
      public function getIcon() : Bitmap
      {
         return icon;
      }
   }
}

