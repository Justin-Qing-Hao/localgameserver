package com.ywxgame.models.manager
{
   import models.vo.GameDataSystemData;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import com.ywxgame.models.vo.TaskDataVo;
   import localmonthcard.MonthCardBridge;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.UserVO;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyIdVo;
   import models.vo.module.ActivityCommon;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FormationVo;
   import models.vo.module.HaloVo;
   import models.vo.module.HeartLevVo;
   import models.vo.module.HeartVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LivenessRewardVo;
   import models.vo.module.MedicalVo;
   import models.vo.module.PropVo;
   import models.vo.module.ShopVo;
   import models.vo.module.SkillLevVo;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquAdvanceVo;
   import models.vo.refine.EquRefineVo;
   import models.vo.wing.WingIdVo;
   import models.vo.wing.WingVo;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class JudgmentManager extends Singleton
   {
      public function equipIsStrong_1(item:ItemVo) : Boolean
      {
         if(!item || GameDataSystemData.systemData.readSo().hideNewStrongRed) return false;
         var state:Object = RefineEquipManager.getIns().getPartItem(item.part,null,item.tempPos == 2 ? 1 : 0);
         if(!Unify.vo(1001 + int(state.lv),"Equ2RefineExp")) return false;
         for each(var stone:Object in Unify.vos("Equ2Refine"))
         {
            if(stone.part.split(";").indexOf(item.part) >= 0 && Unify.getItemNumById(stone.id) > 0) return true;
         }
         return false;
      }
      
      public function equipIsMake_1(recipe:int = 0) : Boolean
      {
         if(GameDataSystemData.systemData.readSo().hideMakeRed) return false;
         var manager:RefineEquipManager = RefineEquipManager.getIns();
         if(recipe == 0)
         {
            for each(var group:Object in manager.getComposeByLabelType(6))
               for each(var entry:Object in group.list) if(equipIsMake_1(entry.id)) return true;
            return false;
         }
         var data:Object = manager.getMakeData(recipe);
         for(var i:int = 1; i < data.ids.length; i++)
            if(Unify.getItemNumById(data.ids[i]) < int(data.nums[i])) return false;
         return true;
      }

      public function JudgmentManager()
      {
         super();
      }

      public static function getIns() : JudgmentManager
      {
         return Singleton.getIns(JudgmentManager);
      }

      public function skillIsLearn(param1:SkillConfigVO, param2:int) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc3_:String = param1.id + "_" + (int(param1.level + 1));
         var _loc4_:SkillLevVo = ItemVoManager.getIns().getConfigVoById(_loc3_,"SkillLev") as SkillLevVo;
         if(_loc4_)
         {
            _loc5_ = param2 >= _loc4_.roleLev;
            _loc6_ = Unify.spirit >= int(_loc4_.consume_count);
            if(_loc5_ && _loc6_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function equipIsStrong(param1:ItemVo) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc3_:EquipmentVo = ItemVoManager.getIns().getConfigVoById(param1.id) as EquipmentVo;
         var _loc2_:String = _loc3_.series + "00" + (param1.level + 1);
         var _loc6_:EquRefineVo = ItemVoManager.getIns().getConfigVoById(int(_loc2_),"EquRefine") as EquRefineVo;
         if(_loc6_)
         {
            _loc5_ = ConsumeManager.getIns().checkStrongEnough(_loc6_);
            _loc4_ = _loc3_.refineMax > param1.level;
            if(_loc5_ && _loc4_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function equipIsAdvance(param1:ItemVo) : Boolean
      {
         var _loc5_:EquAdvanceVo = null;
         var _loc4_:Boolean = false;
         var _loc3_:EquipmentVo = ItemVoManager.getIns().getConfigVoById(param1.id) as EquipmentVo;
         var _loc2_:Boolean = _loc3_.isAdvance == 1;
         if(ItemVoManager.getIns().hasConfigVoById(param1.id,"EquAdvance") && _loc2_)
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(param1.id,"EquAdvance") as EquAdvanceVo;
            _loc4_ = ConsumeManager.getIns().checkNodeEnough(_loc5_);
            if(_loc4_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function heartIsUpgrade(param1:int) : Boolean
      {
         var _loc8_:int = 0;
         var _loc7_:HeartVo = null;
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc5_:HeartLevVo = null;
         HeartMedicalManager.getIns().setType(param1,1);
         var _loc6_:Array = ItemVoManager.getIns().getConfigVosByKey("Heart");
         var _loc4_:int = 5;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc7_ = _loc6_[_loc8_];
            _loc3_ = 0;
            if(HeartMedicalManager.getIns().data.hasOwnProperty(_loc7_.id))
            {
               _loc3_ = int(HeartMedicalManager.getIns().data[_loc7_.id]);
            }
            if(_loc3_ < _loc4_)
            {
               _loc2_ = _loc7_.id + "_" + (int(_loc3_ + 1));
               if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"HeartLev"))
               {
                  _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"HeartLev") as HeartLevVo;
                  if(Unify.spirit >= int(_loc5_.consume_count))
                  {
                     return true;
                  }
               }
            }
            _loc8_++;
         }
         return false;
      }

      public function checkHeartMedical() : Boolean
      {
         var checkMedical:*;
         var boo:Boolean = heartIsUpgrade(0);
         boo = boo == false ? (UserModelManager.getIns().playerUserVo2 ? heartIsUpgrade(1) : false) : boo;
         if(boo == false)
         {
            checkMedical = function(param1:*):Boolean
            {
               HeartMedicalManager.getIns().setType(param1,2);
               var _loc2_:Array = Unify.vos("Medical");
               var _loc4_:Object = HeartMedicalManager.getIns().data;
               var _loc3_:int = 0;
               for each(var _loc5_:MedicalVo in _loc2_)
               {
                  _loc3_ = 0;
                  if(_loc4_.hasOwnProperty(_loc5_.id))
                  {
                     _loc3_ = int(_loc4_[_loc5_.id]);
                  }
                  if(_loc3_ < _loc5_.numMax)
                  {
                     if(BagModelManager.getIns().getUseItemNumById(_loc5_.id))
                     {
                        return true;
                     }
                  }
               }
               false;
               return undefined;
            };
            boo = checkMedical(0);
            boo = Boolean(boo == false ? (UserModelManager.getIns().playerUserVo2 ? checkMedical(1) : false) : boo);
         }
         return boo;
      }
      
      public function equipIsPuton(param1:int) : Boolean
      {
         var _loc3_:UserVO = null;
         if(param1 == 0)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo1;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().playerUserVo2;
         }
         var _loc2_:Boolean = false;
         if(_loc3_.equipments.armor == null)
         {
            _loc2_ = hasEquipByPart("armor");
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         if(_loc3_.equipments.weapon == null)
         {
            _loc2_ = hasEquipByPart("weapon");
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         if(_loc3_.equipments.ornament == null)
         {
            _loc2_ = hasEquipByPart("ornament");
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         if(_loc3_.equipments.helmet == null)
         {
            _loc2_ = hasEquipByPart("helmet");
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return _loc2_;
      }
      
      public function hasEquipByPart(param1:String) : Boolean
      {
         var _loc3_:ItemVo = null;
         var _loc2_:IIterator = BagModelManager.getIns().equips.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc3_ = _loc2_.next() as ItemVo;
            if(_loc3_.part == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasEmptyBagNumByLevelId(param1:int) : Boolean
      {
         var limits:Array;
         var types:Array;
         var type:int;
         var needNum:int;
         var bm:BagModelManager;
         var typeNames:Array;
         var i:int;
         var bgEmptyNum:int;
         var itemIds:Array;
         var dropIds:Array;
         var checks:Array;
         var dropId:String;
         var itemString:String;
         var dropItemIds:Array;
         var j:int;
         var itemId:int;
         var total:int;
         var curr:int;
         var tipStr:String;
         var o:Object;
         var levelId:int = param1;
         var checkBag:* = function():Object
         {
            var _loc2_:ItemVo = null;
            var _loc4_:int = 0;
            var _loc1_:IIterator = bm.iterator;
            _loc1_.reset();
            var _loc3_:int = bm.getBagEmpty(types[type]);
            while(_loc1_.hasNext())
            {
               _loc2_ = _loc1_.next() as ItemVo;
               _loc4_ = 0;
               while(_loc4_ < itemIds.length)
               {
                  if(_loc2_.id == itemIds[_loc4_])
                  {
                     needNum = needNum - 1;
                  }
                  _loc4_++;
               }
            }
            if(_loc3_ >= needNum)
            {
               return {"value":true};
            }
            return {
               "value":false,
               "type":type,
               "needNum":needNum
            };
         };
         var lvo:LevelConfigVO = LevelModelManager.getIns().getLevelByID(levelId);
         if(lvo.HasbagLimit())
         {
            limits = lvo.bagLimit.split(";");
            types = ["equipment","item common","item use","fashion"];
            bm = BagModelManager.getIns();
            typeNames = ["[装备]背包","[材料]背包","[消耗品]背包","[时装]背包"];
            if(lvo.treasureShareId > 0)
            {
               i = 0;
               while(i < limits.length)
               {
                  needNum = int(limits[i]);
                  type = i;
                  bgEmptyNum = bm.getBagEmpty(types[type]);
                  if(needNum > 0)
                  {
                     if(bgEmptyNum < needNum)
                     {
                        Unify.alert(0,"需要预留" + typeNames[type] + "预留" + needNum + "个格子 ");
                        return false;
                     }
                  }
                  i = i + 1;
               }
               return true;
            }
            itemIds = [];
            dropIds = Unify.getItemIdByString(lvo.dropId);
            checks = [];
            if(lvo.dropId == "-1")
            {
               return true;
            }
            i = 0;
            while(i < dropIds.length)
            {
               dropId = dropIds[i];
               if(dropId != "-1")
               {
                  itemString = ItemVoManager.getIns().getConfigVoById(dropId,"Drop").itemId;
                  dropItemIds = itemString.split(";");
                  j = 0;
                  while(j < dropItemIds.length)
                  {
                     itemId = int(dropItemIds[j]);
                     if(itemIds.indexOf(itemId) == -1)
                     {
                        itemIds.push(itemId);
                     }
                     j = j + 1;
                  }
               }
               i = i + 1;
            }
            i = 0;
            while(i < limits.length)
            {
               needNum = int(limits[i]);
               type = i;
               if(needNum > 0)
               {
                  bm.type = types[i];
                  checks.push(checkBag());
               }
               i = i + 1;
            }
            total = int(checks.length);
            curr = 0;
            tipStr = "需要";
            i = 0;
            while(i < total)
            {
               o = checks[i];
               if(o.value)
               {
                  curr = curr + 1;
               }
               else
               {
                  tipStr += typeNames[o.type] + "预留" + o.needNum + "个格子 ";
               }
               i = i + 1;
            }
            if(curr == total)
            {
               return true;
            }
            CreateComponent.createAutoWarnBar(tipStr);
            return false;
         }
         return false;
      }
      
      public function checkIsHasTaskReceive() : Boolean
      {
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:TaskDataVo = null;
         var _loc1_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc5_:Array = [1,4,2,3];
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc4_ = int(_loc5_[_loc8_]);
            TaskManager.getIns().type = _loc4_;
            _loc2_ = TaskManager.getIns().current;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc7_ = _loc2_[_loc3_];
               if(_loc7_.status == 0)
               {
                  if(_loc4_ == 2)
                  {
                     _loc1_ = TaskManager.getIns().dayTaskNum > 0;
                     _loc6_ = !ActivityManager.getIns().getDataOtherState(ActivityCommon.dayTaskRedPoint);
                     return _loc1_ && _loc6_;
                  }
                  return true;
               }
               _loc3_++;
            }
            _loc8_++;
         }
         return false;
      }
      
      public function checkIsHasVipGift() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:int = VipModelManager.getIns().vipLevel;
         if(_loc3_ > 0)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVosByKey("VIP");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc1_ = GiftBagManager.getIns().hasGiftById(_loc2_[_loc4_].giftBagId);
               if(_loc1_)
               {
                  return false;
               }
               _loc4_++;
            }
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function checkIsHasVipLevelGift() : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = VipModelManager.getIns().vipLevel;
         if(_loc5_ > 0)
         {
            _loc4_ = ItemVoManager.getIns().getConfigVosByKey("VIP");
            Unify.arraySortByParam(_loc4_,"id");
            _loc2_ = 0;
            _loc6_ = 0;
            while(_loc6_ <= _loc5_)
            {
               _loc1_ = int(_loc4_[_loc6_].vipGiftBagId);
               if(_loc1_ > 0)
               {
                  _loc3_ = GiftBagManager.getIns().hasGiftById(_loc1_);
                  if(!_loc3_)
                  {
                     _loc2_++;
                  }
               }
               _loc6_++;
            }
         }
         return _loc2_ > 0;
      }
      
      public function wingIsUpgarde() : Boolean
      {
         var _loc9_:int = 0;
         var _loc8_:WingIdVo = null;
         var _loc3_:int = 0;
         var _loc1_:WingVo = null;
         var _loc7_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:ItemVo = null;
         var _loc2_:Boolean = false;
         var _loc4_:Array = WingManager.getIns().getWingIdData();
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc9_];
            _loc3_ = _loc8_.level;
            if(_loc8_.orderOwn > 0)
            {
               _loc3_++;
            }
            _loc1_ = WingManager.getIns().getWingVo(_loc8_.id,_loc3_);
            if(_loc1_)
            {
               _loc7_ = TaskManager.getIns().taskIsCompleteById(_loc1_.taskId);
               _loc5_ = ConsumeManager.getIns().checkNodeEnough(_loc1_);
               if(_loc5_ && _loc7_)
               {
                  return true;
               }
            }
            _loc6_ = WingManager.getIns().getWingItemVo(_loc8_.id);
            if(_loc6_)
            {
               _loc2_ = WingManager.getIns().checkWingFacade(_loc6_);
               if(_loc2_)
               {
                  return true;
               }
            }
            _loc9_++;
         }
         return false;
      }
      
      private function fairyIsUpgarde2(param1:Array, param2:int = 0) : Boolean
      {
         var _loc10_:int = 0;
         var _loc9_:FairyIdVo = null;
         var _loc7_:int = 0;
         var _loc3_:FairyEvolveVo = null;
         var _loc4_:Boolean = false;
         var _loc6_:ItemVo = null;
         var _loc8_:Boolean = false;
         var _loc5_:Boolean = false;
         _loc10_ = 0;
         while(_loc10_ < param1.length)
         {
            _loc9_ = param1[_loc10_];
            _loc7_ = _loc9_.step;
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc9_.id + "_" + _loc7_,"FairyEvolve") as FairyEvolveVo;
            if(_loc3_)
            {
               _loc4_ = true;
               _loc6_ = FairyManager.getIns().getItemVo(_loc9_.id,param2);
               if(_loc6_)
               {
                  _loc4_ = _loc6_.level >= _loc3_.evolveLevel;
               }
               _loc8_ = true;
               _loc5_ = ConsumeManager.getIns().checkNodeEnough(_loc3_);
               if(_loc5_ && _loc8_ && _loc4_)
               {
                  return true;
               }
            }
            if(_loc9_.orderOwn > 0)
            {
               _loc7_++;
            }
            _loc10_++;
         }
         return false;
      }
      
      public function fairyIsUpgarde() : Boolean
      {
         var _loc2_:Array = FairyManager.getIns().getFairyIdData2(0);
         var _loc1_:Boolean = fairyIsUpgarde2(_loc2_,0);
         if(_loc1_ == false && Unify.hasP2)
         {
            _loc2_ = FairyManager.getIns().getFairyIdData2(1);
            _loc1_ = fairyIsUpgarde2(_loc2_,1);
         }
         return _loc1_;
      }
      
      public function checkIsHasGrowthGitf() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:LivenessRewardVo = null;
         var _loc1_:int = EveryDaySetting.getIns().activePoint;
         var _loc2_:int = EveryWeekSetting.getIns().activePoint;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("LivenessReward");
         Unify.arraySortByParam(_loc3_,"id");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.livenessType == 0)
            {
               if(_loc1_ >= _loc4_.activePoint)
               {
                  if(!EveryDaySetting.getIns().livenessReward.hasOwnProperty(_loc4_.id))
                  {
                     return true;
                  }
               }
            }
            else if(_loc2_ >= _loc4_.activePoint)
            {
               if(!EveryWeekSetting.getIns().livenessReward.hasOwnProperty(_loc4_.id))
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public function checkShopNoBuyByTypeIdCount(param1:ShopVo) : Boolean
      {
         var bg:IIterator;
         var itemVo:ItemVo;
         var inlays:Array;
         var wingBg:IIterator;
         var i:int;
         var vo:ShopVo = param1;
         var checkBody:* = function(param1:UserVO):void
         {
            var _loc2_:int = 0;
            if(param1 && param1.equipments)
            {
               if(param1.equipments.wing)
               {
                  inlays = param1.equipments.wing.inlayInfo;
                  _loc2_ = 0;
                  while(_loc2_ < inlays.length)
                  {
                     if(inlays[_loc2_].id == itemId)
                     {
                        count = count + 1;
                     }
                     _loc2_++;
                  }
               }
            }
         };
         var count:int = 0;
         var array:Array = vo.typeIdCount.split(";");
         var itemType:String = array[0];
         var itemId:int = int(array[1]);
         var itemCount:int = int(array[2]);
         if(itemType == "feather")
         {
            wingBg = BagModelManager.getIns().wings.iterator;
            wingBg.reset();
            while(wingBg.hasNext())
            {
               itemVo = wingBg.next() as ItemVo;
               inlays = itemVo.inlayInfo;
               i = 0;
               while(i < inlays.length)
               {
                  if(inlays[i].id == itemId)
                  {
                     count = count + 1;
                  }
                  i = i + 1;
               }
            }
            bg = BagModelManager.getIns().feathers.iterator;
         }
         bg.reset();
         while(bg.hasNext())
         {
            itemVo = bg.next() as ItemVo;
            if(itemVo.id == itemId)
            {
               count = count + 1;
            }
         }
         if(count >= itemCount)
         {
            return true;
         }
         checkBody(UserModelManager.getIns().playerUserVo1);
         checkBody(UserModelManager.getIns().playerUserVo2);
         if(count >= itemCount)
         {
            return true;
         }
         return false;
      }
      
      public function checkYuanbaoData() : Object
      {
         return MonthCardBridge.stats();
      }
      
      public function getHasCard(param1:Object, param2:Number) : Object
      {
         return param1[param2] || param1[param2 + "_" + Unify.rid];
      }
      
      public function formationIsEquip() : Boolean
      {
         var _loc10_:int = 0;
         var _loc9_:FormationVo = null;
         var _loc4_:Object = null;
         var _loc8_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc5_:ItemVo = null;
         var _loc6_:Array = FormationsManager.getIns().configVos;
         var _loc1_:IIterator = BagModelManager.getIns().formationFlags.iterator;
         var _loc2_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc9_ = _loc6_[_loc10_];
            if(_loc9_.isOpen)
            {
               _loc4_ = FormationsManager.getIns().getDataById(_loc9_.id);
               _loc8_ = _loc9_.pos;
               _loc3_ = 0;
               while(_loc3_ < _loc8_.length)
               {
                  _loc7_ = _loc8_[_loc3_];
                  if(_loc4_ == null || _loc4_[_loc7_] == null)
                  {
                     _loc1_.reset();
                     while(_loc1_.hasNext())
                     {
                        _loc5_ = _loc1_.next() as ItemVo;
                        if(_loc5_.part == _loc7_)
                        {
                           return true;
                        }
                     }
                  }
                  _loc3_++;
               }
            }
            _loc10_++;
         }
         return false;
      }
      
      public function checkHalo() : Boolean
      {
         var _loc7_:int = 0;
         var _loc6_:HaloVo = null;
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Boolean = false;
         var _loc4_:Array = Unify.vos("Halo");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            if(!HaloManager.getIns().getActiveHalo(_loc6_.id))
            {
               _loc3_ = ConsumeManager.getIns().getShowValues(_loc6_);
               _loc2_ = 0;
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  if(_loc3_[_loc5_].hasItem)
                  {
                     _loc2_++;
                  }
                  _loc5_++;
               }
               if(_loc2_ == _loc3_.length)
               {
                  return true;
               }
            }
            else
            {
               _loc1_ = HaloManager.getIns().checkHaloFacade(_loc6_);
               if(_loc1_)
               {
                  return true;
               }
            }
            _loc7_++;
         }
         return false;
      }
      
      public function hasPetEgg() : Boolean
      {
         var _loc2_:ItemVo = null;
         var _loc1_:IIterator = BagModelManager.getIns().useItems.iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as ItemVo;
            if(PropVo(_loc2_.configVo).attributeT1 == "petEgg")
            {
               return true;
            }
         }
         return false;
      }
      
      public function itemVoMaxAttr(param1:ItemVo, param2:int = 2) : Boolean
      {
         var _loc8_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:String = null;
         var _loc5_:Number = NaN;
         var _loc9_:EquipmentVo = Unify.vo(param1.id,"Equipment");
         var _loc7_:int = 0;
         var _loc6_:Array = AttributeValue.getItemVoValues(param1);
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc8_];
            _loc3_ = _loc9_[_loc4_.attributeName];
            _loc5_ = Number(_loc3_.split(";")[1]);
            if(_loc4_.num == _loc5_)
            {
               _loc7_++;
            }
            _loc8_++;
         }
         return _loc7_ >= param2;
      }
      
      public function getWhiteDragonLastDay() : Object
      {
         var _loc3_:Number = Number(Unify.player.whiteDragon.expiredTime);
         var _loc2_:String = DateModelManager.getIns().getFullDatetimeOther(_loc3_);
         var _loc1_:Number = DateModelManager.getIns().getTimeNumber(_loc2_);
         if(_loc1_ < 86400)
         {
            return {"time":_loc1_};
         }
         return {"time":0};
      }
   }
}

