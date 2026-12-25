package models.vo.players
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.RefineEquipManager;
   import modules.utils.prop.ItemPart;
   import models.managers.ModelManager;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetItemVo;
   
   public class Equipment extends VoBasic
   {
      
      public var amulet:ItemVo;
      
      public var armor_1:ItemVo;
      public var helmet_1:ItemVo;
      public var weapon_1:ItemVo;
      public var ornament_1:ItemVo;
      public var core:ItemVo;
      public var strengthPart:Object = {};
      public var showNewEquip:int;

      public function get realEquip_1() : Vector.<ItemVo>
      {
         var list:Vector.<ItemVo> = new Vector.<ItemVo>();
         for each(var it:ItemVo in _itemVos)
         {
            if(ItemPart.isRoleEquip2ByPart(it.part)) list.push(it);
         }
         return list;
      }
      public var armor:ItemVo;
      
      public var title:ItemVo;
      
      public var weapon:ItemVo;
      
      public var helmet:ItemVo;
      
      public var ornament:ItemVo;
      
      public var suit:ItemVo;
      
      public var wing:ItemVo;
      
      public var fairy:ItemVo;
      
      public var weaponSpirit:ItemVo;
      
      public var fashionWeapon:ItemVo;
      
      public var fashionArmor:ItemVo;
      
      public var fashionHelmet:ItemVo;
      
      public var pet:PetItemVo;
      
      public var armet:ItemVo;
      
      public var glove:ItemVo;
      
      public var armour:ItemVo;
      
      public var caliga:ItemVo;
      
      public var petElf:ItemVo;
      
      public var yfFrame:int;
      
      public var wqFrame:int;
      
      public var suitSkillId:int = -1;
      
      private var _itemVos:Vector.<ItemVo>;
      
      public var updateItemHandler:Function;
      
      public var wardRobeWeapon:int = -1;
      
      public var wardRobeArmor:int = -1;
      
      public var wardRobeHelmet:int = -1;
      
      public var wardRobeWing:int = -1;
      
      public var wardRobeTitle:int = -1;
      public var wardRobeEntranceEffect:int = -1;
      
      public function Equipment()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc6_:Boolean = false;
         var _loc3_:ItemVo = null;
         var _loc5_:String = null;
         // 系统配对的 PetLib 预览没有装备，仍需初始化空列表和强化显示状态。
         if(!param1)
         {
            param1 = {};
         }
         super.buildFromObject(param1);
         strengthPart = param1.strengthPart || {};
         showNewEquip = int(param1.showNewEquip);
         _itemVos = new Vector.<ItemVo>();
         for(var _loc2_:String in param1)
         {
            if(_loc2_ == "strengthPart" || _loc2_ == "showNewEquip") continue;
            _loc4_ = param1[_loc2_];
            if(_loc4_ is Number == false)
            {
               _loc6_ = true;
               _loc5_ = _loc4_.part;
               if(!_loc5_)
               {
                  _loc5_ = ItemVoManager.getIns().getPropPart(_loc4_.id);
               }
               if(_loc5_ == "pet")
               {
                  _loc3_ = new PetItemVo();
               }
               else
               {
                  _loc3_ = new ItemVo();
               }
               _loc3_.count = 1;
               _loc3_.buildFromObject(_loc4_);
               addItem(_loc3_);
            }
         }
      }
      
      public function get itemVos() : Vector.<ItemVo>
      {
         return _itemVos;
      }
      
      protected function getFairy(param1:ItemVo) : void
      {
         var _loc4_:int = 0;
         fairy = param1;
         var _loc3_:FairyVo = ModelManager.getFairyConfigVO(param1.id,fairy.step);
         var _loc2_:Array = _loc3_.skills.split(";");
         param1.ClearSkillVo();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            param1.AddSkillVo(SkillModelManager.getIns().getSkillConfigVOByID(_loc2_[_loc4_],true));
            _loc4_++;
         }
      }
      
      public function addItem(param1:ItemVo) : void
      {
         var _loc2_:String = param1.part;
         _itemVos.push(param1);
         if(ItemPart.isRoleEquip2ByPart(_loc2_) || _loc2_ == "core")
         {
            this[_loc2_] = param1;
            RefineEquipManager.getIns().calcLevelAttr(param1,strengthPart);
         }
         else if(_loc2_ == "amulet")
         {
            amulet = param1;
         }
         else if(_loc2_ == "armor")
         {
            armor = param1;
         }
         else if(_loc2_ == "title")
         {
            title = param1;
         }
         else if(_loc2_ == "ornament")
         {
            ornament = param1;
         }
         else if(_loc2_ == "suit")
         {
            suit = param1;
         }
         else if(_loc2_ == "wing")
         {
            wing = param1;
         }
         else if(_loc2_ == "fairy")
         {
            this.getFairy(param1);
         }
         else if(_loc2_ == "fashionWeapon")
         {
            fashionWeapon = param1;
         }
         else if(_loc2_ == "fashionArmor")
         {
            fashionArmor = param1;
         }
         else if(_loc2_ == "fashionHelmet")
         {
            fashionHelmet = param1;
         }
         else if(_loc2_ == "weapon")
         {
            weapon = param1;
         }
         else if(_loc2_ == "helmet")
         {
            helmet = param1;
         }
         else if(_loc2_ == "pet")
         {
            pet = PetItemVo(param1);
         }
         else if(_loc2_ == "armet")
         {
            armet = param1;
         }
         else if(_loc2_ == "armour")
         {
            armour = param1;
         }
         else if(_loc2_ == "glove")
         {
            glove = param1;
         }
         else if(_loc2_ == "caliga")
         {
            caliga = param1;
         }
         else if(_loc2_ == "petElf")
         {
            petElf = param1;
         }
         else if(_loc2_ == "weaponSpirit")
         {
            weaponSpirit = param1;
         }
         if(updateItemHandler && checkPartChangeAtt(_loc2_))
         {
            this.updateItemHandler(param1,1);
         }
      }
      
      private function checkPartChangeAtt(param1:String) : Boolean
      {
         switch(param1)
         {
            case "pet":
            case "fairy":
               break;
            default:
               return true;
         }
         return false;
      }
      
      public function removeItem(param1:ItemVo) : ItemVo
      {
         var _loc3_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:String = null;
         var _loc2_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < _itemVos.length)
         {
            _loc5_ = _itemVos[_loc6_];
            if(_loc5_.id == param1.id || _loc5_.entityId == param1.entityId)
            {
               _loc3_ = _loc5_;
               _loc4_ = _loc3_.part;
               _loc2_ = true;
               if(ItemPart.isRoleEquip2ByPart(_loc4_) || _loc4_ == "core")
               {
                  this[_loc4_] = null;
               }
               else if(_loc4_ == "amulet")
               {
                  amulet = null;
               }
               else if(_loc4_ == "armor")
               {
                  armor = null;
               }
               else if(_loc4_ == "title")
               {
                  title = null;
               }
               else if(_loc4_ == "ornament")
               {
                  ornament = null;
               }
               else if(_loc4_ == "suit")
               {
                  suit = null;
               }
               else if(_loc4_ == "wing")
               {
                  wing = null;
               }
               else if(_loc4_ == "fairy")
               {
                  fairy = null;
               }
               else if(_loc4_ == "fashionWeapon")
               {
                  fashionWeapon = null;
               }
               else if(_loc4_ == "fashionArmor")
               {
                  fashionArmor = null;
               }
               else if(_loc4_ == "fashionHelmet")
               {
                  fashionHelmet = null;
               }
               else if(_loc4_ == "weapon")
               {
                  weapon = null;
               }
               else if(_loc4_ == "helmet")
               {
                  helmet = null;
               }
               else if(_loc4_ == "pet")
               {
                  pet = null;
               }
               else if(_loc4_ == "armet")
               {
                  armet = null;
               }
               else if(_loc4_ == "armour")
               {
                  armour = null;
               }
               else if(_loc4_ == "glove")
               {
                  glove = null;
               }
               else if(_loc4_ == "caliga")
               {
                  caliga = null;
               }
               else if(_loc4_ == "petElf")
               {
                  petElf = null;
               }
               else if(_loc4_ == "weaponSpirit")
               {
                  weaponSpirit = null;
               }
               _itemVos.splice(_loc6_,1);
               if(updateItemHandler && checkPartChangeAtt(_loc4_))
               {
                  this.updateItemHandler(_loc3_,-1);
               }
               break;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function removeItemById(param1:int) : ItemVo
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.id = param1;
         return removeItem(_loc2_);
      }
      
      public function removeItemByEntityId(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.entityId = param1;
         return removeItem(_loc2_);
      }
      
      public function removeItemByPart(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = null;
         var _loc4_:String = null;
         for each(var _loc3_:ItemVo in _itemVos)
         {
            _loc4_ = ItemVoManager.getIns().getPropPart(_loc3_.id);
            if(_loc4_ == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         if(_loc2_)
         {
            return removeItem(_loc2_);
         }
         return null;
      }
      
      public function getItemByPart(param1:String) : ItemVo
      {
         var _loc3_:String = null;
         for each(var _loc2_:ItemVo in _itemVos)
         {
            if(_loc2_.id > 0)
            {
               _loc3_ = ItemVoManager.getIns().getPropPart(_loc2_.id);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getItemByEntityId(param1:String) : ItemVo
      {
         for each(var _loc2_:ItemVo in _itemVos)
         {
            if(_loc2_.entityId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function updateItemByObject(param1:Object) : void
      {
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.entityId == param1.entityId)
            {
               _loc2_ = removeItem(_loc3_);
               _loc2_.buildFromObject(param1);
               addItem(_loc2_);
               _loc5_ = true;
               break;
            }
            _loc4_++;
         }
         if(_loc5_ == false)
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(param1);
            addItem(_loc3_);
         }
      }
      
      public function hasItem(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _itemVos.length)
         {
            if(_itemVos[_loc2_].id == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function hasItemByEntityId(param1:String) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _itemVos.length)
         {
            if(_itemVos[_loc2_].entityId == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function get realEquip() : Vector.<ItemVo>
      {
         var _loc1_:Vector.<ItemVo> = new Vector.<ItemVo>();
         if(armor)
         {
            _loc1_.push(armor);
         }
         if(weapon)
         {
            _loc1_.push(weapon);
         }
         if(ornament)
         {
            _loc1_.push(ornament);
         }
         if(helmet)
         {
            _loc1_.push(helmet);
         }
         return _loc1_;
      }
      
      public function get fashions() : Vector.<ItemVo>
      {
         var _loc1_:Vector.<ItemVo> = new Vector.<ItemVo>();
         if(fashionWeapon)
         {
            _loc1_.push(fashionWeapon);
         }
         if(fashionArmor)
         {
            _loc1_.push(fashionArmor);
         }
         if(fashionHelmet)
         {
            _loc1_.push(fashionHelmet);
         }
         return _loc1_;
      }
      
      public function get wardRobe() : Array
      {
         return [wardRobeWeapon,wardRobeArmor,wardRobeHelmet,wardRobeWing,wardRobeTitle,wardRobeEntranceEffect];
      }
      
      public function setWardRobe(param1:Array) : void
      {
         wardRobeWeapon = param1[0];
         wardRobeArmor = param1[1];
         wardRobeHelmet = param1[2];
         wardRobeWing = param1[3];
         wardRobeTitle = param1.length > 4 ? param1[4] : -1;
         wardRobeEntranceEffect = param1.length > 5 ? param1[5] : -1;
      }
      
      public function get hasWardRobe() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = wardRobe;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ += _loc2_[_loc3_];
            _loc3_++;
         }
         return _loc1_ > 0;
      }
      
      public function get petEquip() : Vector.<ItemVo>
      {
         var _loc1_:Vector.<ItemVo> = new Vector.<ItemVo>();
         if(armet)
         {
            _loc1_.push(armet);
         }
         if(glove)
         {
            _loc1_.push(glove);
         }
         if(armour)
         {
            _loc1_.push(armour);
         }
         if(caliga)
         {
            _loc1_.push(caliga);
         }
         return _loc1_;
      }
      
      public function getEquipConle(param1:*) : Vector.<ItemVo>
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc3_:Vector.<ItemVo> = param1 == 0 ? realEquip : fashions;
         var _loc2_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_].clone;
            _loc2_.push(_loc4_);
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function setEquipConle(param1:Vector.<ItemVo>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _itemVos = new Vector.<ItemVo>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            this[_loc2_.part] = _loc2_;
            _loc3_++;
         }
      }
      
      public function copyAllItemVo(param1:Vector.<ItemVo>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _itemVos = new Vector.<ItemVo>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            this.addItem(_loc2_);
            _loc3_++;
         }
      }
   }
}

