package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyHaloVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ComposeVo;
   import models.vo.module.EquRecastVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponAdvanceVo;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponResetVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.StrongerHelperVo;
   import models.vo.module.StrongerResourcesVo;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquAdvanceVo;
   import models.vo.refine.EquRefineVo;
   import models.vo.wing.WingVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class CSManager extends Singleton
   {
      
      private var data:Object = {};
      
      private var _helpVo:StrongerHelperVo;
      
      private var _heaMedCops:Array;
      
      public function CSManager()
      {
         super();
      }
      
      public static function getIns() : CSManager
      {
         return Singleton.getIns(CSManager);
      }
      
      public function get helpVo() : StrongerHelperVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"StrongerHelper");
         }
         return _helpVo;
      }
      
      public function initData(param1:Object = null) : void
      {
      }
      
      public function getConsumeParam(param1:*, param2:String = "1") : Object
      {
         return {
            "consume_type":"item",
            "consume_subType":String(param1),
            "consume_count":param2
         };
      }
      
      public function getStrongerShows(param1:Array) : Array
      {
         var vo:StrongerShowVo;
         var part:String;
         var parts:Array = param1;
         var allvos:Array = Unify.vos("StrongerShow");
         var vos:Array = [];
         var len:int = int(allvos.length);
         var i:int = 0;
         while(i < len)
         {
            vo = allvos[i];
            for each(part in parts)
            {
               if(vo.part == part)
               {
                  vos.push(vo);
               }
            }
            i = i + 1;
         }
         vos.sort(function(param1:*, param2:*):int
         {
            return Number(param1.id.split("_")[1]) - Number(param2.id.split("_")[1]);
         });
         return vos;
      }
      
      public function getResoures(param1:Vector.<ConsumeVo>) : Object
      {
         var resoures:Object;
         var i:int;
         var o:ConsumeVo;
         var sr:StrongerResourcesVo;
         var j:int;
         var way:String;
         var name:String;
         var btnName:String;
         var consumeVos:Vector.<ConsumeVo> = param1;
         consumeVos.sort(function(param1:ConsumeVo, param2:ConsumeVo):int
         {
            var v1:ConsumeVo = param1;
            var v2:ConsumeVo = param2;
            var check:* = function(param1:ConsumeVo):int
            {
               if(param1.id > 0)
               {
                  return 0;
               }
               return 1;
            };
            return check(v1) - check(v2);
         });
         resoures = {};
         i = 0;
         while(i < consumeVos.length)
         {
            o = consumeVos[i];
            if(o.type == "item")
            {
               sr = Unify.vo(o.id,"StrongerResources");
               if(sr)
               {
                  j = 1;
                  while(j <= 3)
                  {
                     way = "way_" + j;
                     name = "name_" + j;
                     btnName = "buttonName_" + j;
                     if(sr[way])
                     {
                        resoures[j] = {
                           "way":sr[way],
                           "name":sr[name],
                           "btnName":sr[btnName],
                           "order":j
                        };
                     }
                     j = j + 1;
                  }
               }
            }
            i = i + 1;
         }
         return resoures;
      }
      
      public function getEquipStrong(param1:PropBody) : Object
      {
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc4_:Object = null;
         var _loc5_:ItemVo = param1.prop.itemVo;
         var _loc2_:String = param1.prop.equipmentVo.series + "00" + (_loc5_.level + 1);
         var _loc6_:EquRefineVo = Unify.vo(_loc2_,"EquRefine");
         if(_loc6_)
         {
            _loc3_ = ConsumeManager.getIns().getShowValues(_loc6_);
            _loc4_ = getResoures(_loc3_);
            return {
               "consumeVos":_loc3_,
               "resoures":_loc4_
            };
         }
         return null;
      }
      
      public function getEquipAdvance(param1:PropBody) : Object
      {
         var _loc2_:Vector.<ConsumeVo> = undefined;
         var _loc3_:Object = null;
         var _loc4_:ItemVo = param1.prop.itemVo;
         var _loc5_:EquAdvanceVo = ItemVoManager.getIns().getConfigVoById(_loc4_.id,"EquAdvance") as EquAdvanceVo;
         if(param1.prop.equipmentVo.isAdvance > 0 && _loc5_)
         {
            _loc2_ = ConsumeManager.getIns().getShowValues(_loc5_);
            _loc3_ = getResoures(_loc2_);
            return {
               "consumeVos":_loc2_,
               "resoures":_loc3_
            };
         }
         return null;
      }
      
      public function getEquipInlay(param1:PropBody) : Object
      {
         var _loc4_:String = helpVo.equipInlay;
         var _loc2_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(this.getConsumeParam(_loc4_));
         var _loc3_:Object = getResoures(_loc2_);
         return {
            "consumeVos":_loc2_,
            "resoures":_loc3_
         };
      }
      
      public function getEquipRecast(param1:PropBody) : Object
      {
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc11_:int = 0;
         var _loc3_:Object = null;
         var _loc10_:EquipmentVo = null;
         var _loc9_:String = null;
         var _loc2_:EquRecastVo = null;
         var _loc13_:Object = null;
         var _loc5_:ItemVo = param1.prop.itemVo;
         var _loc6_:EquipmentVo = _loc5_.configVo as EquipmentVo;
         var _loc12_:Array = _loc6_.recastAttr.split(";");
         var _loc4_:Vector.<ConsumeVo> = new Vector.<ConsumeVo>();
         if(_loc6_.recastAttr != "-1")
         {
            _loc8_ = 0;
            while(_loc8_ < _loc12_.length)
            {
               _loc7_ = _loc12_[_loc8_];
               _loc11_ = 0;
               if(_loc5_.recast[_loc7_])
               {
                  _loc3_ = _loc5_.recast[_loc7_];
                  _loc11_ = int(_loc3_ ? _loc3_.level : 0);
               }
               _loc10_ = Unify.vo(_loc5_.id) as EquipmentVo;
               _loc9_ = _loc10_.part + "_" + _loc10_.roleConditions + "_" + _loc7_ + "_" + _loc11_;
               _loc2_ = Unify.vo(_loc9_,"EquRecast");
               if(_loc2_)
               {
                  _loc4_.push(ConsumeManager.getIns().getConsumeVoById(Number(_loc2_.consume_subType),Number(_loc2_.consume_count)));
                  _loc4_[_loc4_.length - 1].type = "item";
               }
               _loc8_++;
            }
         }
         if(_loc4_.length > 0)
         {
            _loc13_ = getResoures(_loc4_);
            return {
               "consumeVos":_loc4_,
               "resoures":_loc13_
            };
         }
         return null;
      }
      
      public function getFabaoStrong(param1:PropBody) : Object
      {
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc4_:Object = null;
         var _loc6_:ItemVo = param1.prop.itemVo;
         var _loc7_:MagicweaponVo = param1.prop.magicweaponVo;
         var _loc5_:String = _loc6_.id + "_" + _loc6_.level;
         var _loc2_:MagicweaponLevVo = ItemVoManager.getIns().getConfigVoById(_loc5_,"MagicweaponLev") as MagicweaponLevVo;
         if(_loc2_)
         {
            _loc3_ = ConsumeManager.getIns().getShowValues(_loc2_);
            _loc4_ = getResoures(_loc3_);
            return {
               "consumeVos":_loc3_,
               "resoures":_loc4_
            };
         }
         return null;
      }
      
      public function getFabaoAdvance(param1:PropBody) : Object
      {
         var _loc2_:Vector.<ConsumeVo> = undefined;
         var _loc3_:Object = null;
         var _loc4_:ItemVo = param1.prop.itemVo;
         var _loc5_:MagicweaponAdvanceVo = ItemVoManager.getIns().getConfigVoById(_loc4_.id,"MagicweaponAdvance") as MagicweaponAdvanceVo;
         if(_loc5_)
         {
            _loc2_ = ConsumeManager.getIns().getShowValues(_loc5_);
            _loc3_ = getResoures(_loc2_);
            return {
               "consumeVos":_loc2_,
               "resoures":_loc3_
            };
         }
         return null;
      }
      
      public function getFabaoWash(param1:PropBody, param2:int) : Object
      {
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc8_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:ItemVo = param1.prop.itemVo;
         var _loc9_:Array = helpVo.faBaoWash.split(";");
         var _loc3_:Array = [_loc9_[param2],_loc9_[2]];
         var _loc7_:MagicweaponResetVo = ItemVoManager.getIns().getConfigVoById(_loc6_.id,"MagicweaponReset") as MagicweaponResetVo;
         if(_loc7_)
         {
            _loc4_ = ConsumeManager.getIns().getShowValues(_loc7_);
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               _loc4_.push(ConsumeManager.getIns().getConsumeVoById(_loc3_[_loc8_],1));
               _loc8_++;
            }
            _loc5_ = getResoures(_loc4_);
            return {
               "consumeVos":_loc4_,
               "resoures":_loc5_
            };
         }
         return null;
      }
      
      public function getFabaoInlay(param1:PropBody) : Object
      {
         var targetId:Number;
         var consumeVos:Vector.<ConsumeVo>;
         var resoures:Object;
         var propBody:PropBody = param1;
         var itemVo:ItemVo = propBody.prop.itemVo;
         var inlays:Array = itemVo.inlayInfo;
         if(inlays.length > 0)
         {
            inlays.sort(function(param1:*, param2:*):int
            {
               return param2.configVo.quality - param1.configVo.quality;
            });
            targetId = Number(inlays[0].id);
         }
         else
         {
            targetId = Number(helpVo.faBaoInlay);
         }
         if(targetId)
         {
            consumeVos = ConsumeManager.getIns().getShowValues(this.getConsumeParam(targetId));
            resoures = getResoures(consumeVos);
            return {
               "consumeVos":consumeVos,
               "resoures":resoures
            };
         }
         return null;
      }
      
      public function getWingInlay(param1:PropBody) : Object
      {
         var _loc6_:Number = NaN;
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc4_:Object = null;
         var _loc5_:ItemVo = param1.prop.itemVo;
         var _loc2_:Array = _loc5_.inlayInfo;
         if(_loc5_.id > 0)
         {
            _loc6_ = _loc5_.id;
         }
         else
         {
            _loc6_ = Number(helpVo.wingInlay);
         }
         if(_loc6_)
         {
            _loc3_ = ConsumeManager.getIns().getShowValues(this.getConsumeParam(_loc6_));
            _loc4_ = getResoures(_loc3_);
            return {
               "consumeVos":_loc3_,
               "resoures":_loc4_
            };
         }
         return null;
      }
      
      public function getWingStrong(param1:PropBody) : Object
      {
         var _loc8_:String = null;
         var _loc3_:String = null;
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc5_:Object = null;
         var _loc7_:ItemVo = param1.prop.itemVo;
         var _loc6_:int = WingManager.getIns().getWingItemVo(_loc7_.id) ? 1 : 0;
         var _loc2_:WingVo = WingManager.getIns().getWingVo(_loc7_.id,_loc7_.level + _loc6_);
         if(_loc2_)
         {
            _loc8_ = _loc2_.consume_subType;
            _loc3_ = _loc2_.consume_count;
         }
         if(_loc8_)
         {
            _loc4_ = ConsumeManager.getIns().getShowValues(this.getConsumeParam(_loc8_,_loc3_));
            _loc5_ = getResoures(_loc4_);
            return {
               "consumeVos":_loc4_,
               "resoures":_loc5_
            };
         }
         return null;
      }
      
      public function getFairyStrong(param1:PropBody) : Object
      {
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc4_:Object = null;
         var _loc5_:ItemVo = param1.prop.itemVo;
         var _loc6_:int = FairyManager.getIns().getItemVo(_loc5_.id) ? _loc5_.step : 0;
         var _loc7_:FairyVo = Unify.vo(_loc5_.id + "_" + _loc5_.step,"Fairy");
         var _loc2_:FairyEvolveVo = ItemVoManager.getIns().getConfigVoById(_loc7_.originalId + "_" + _loc6_,"FairyEvolve") as FairyEvolveVo;
         if(_loc2_)
         {
            _loc3_ = ConsumeManager.getIns().getShowValues(_loc2_);
            _loc4_ = getResoures(_loc3_);
            return {
               "consumeVos":_loc3_,
               "resoures":_loc4_
            };
         }
         return null;
      }
      
      public function getFairyInlay(param1:ItemVo) : Object
      {
         var _loc5_:Vector.<ConsumeVo> = undefined;
         var _loc6_:Object = null;
         var _loc7_:StrongerShowVo = param1.data as StrongerShowVo;
         var _loc4_:int = param1.haloLevel;
         var _loc2_:int = _loc7_.targetId;
         var _loc3_:FairyHaloVo = Unify.vo(_loc2_ + "_" + (_loc4_ + 1),"FairyHalo") as FairyHaloVo;
         if(_loc3_)
         {
            _loc5_ = ConsumeManager.getIns().getShowValues(_loc3_);
            _loc6_ = getResoures(_loc5_);
            return {
               "consumeVos":_loc5_,
               "resoures":_loc6_
            };
         }
         return null;
      }
      
      public function getFashionStrong(param1:ItemVo) : Object
      {
         var _loc5_:StrongerShowVo = param1.data as StrongerShowVo;
         var _loc2_:Object = {
            "consume_type":"item",
            "consume_subType":helpVo.fashionInlay,
            "consume_count":"1,1"
         };
         var _loc3_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc2_);
         var _loc4_:Object = getResoures(_loc3_);
         return {
            "consumeVos":_loc3_,
            "resoures":_loc4_
         };
      }
      
      public function getHeart(param1:ItemVo) : Object
      {
         var _loc5_:StrongerShowVo = param1.data as StrongerShowVo;
         var _loc2_:Object = {
            "consume_type":"spirit",
            "consume_subType":"",
            "consume_count":""
         };
         var _loc3_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc2_);
         var _loc4_:Object = getResoures(_loc3_);
         return {
            "consumeVos":_loc3_,
            "resoures":_loc4_
         };
      }
      
      public function getHeartMedical(param1:ItemVo) : Object
      {
         var _loc6_:int = 0;
         var _loc5_:ComposeVo = null;
         if(_heaMedCops == null)
         {
            _heaMedCops = [];
            _loc6_ = 3001;
            while(_loc6_ <= 3060)
            {
               _heaMedCops.push(Unify.vo(_loc6_,"Compose"));
               _loc6_++;
            }
         }
         var _loc4_:int = int(_heaMedCops.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = _heaMedCops[_loc6_];
            if(_loc5_.targetId == param1.id)
            {
               break;
            }
            _loc6_++;
         }
         var _loc2_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc5_);
         var _loc3_:Object = getResoures(_loc2_);
         return {
            "consumeVos":_loc2_,
            "resoures":_loc3_
         };
      }
      
      public function getZhenfa(param1:ItemVo) : Object
      {
         var _loc2_:Vector.<ConsumeVo> = undefined;
         var _loc4_:Object = null;
         var _loc3_:Object = param1.data;
         if(_loc3_.consume_subType)
         {
            _loc2_ = ConsumeManager.getIns().getShowValues(_loc3_);
            _loc4_ = getResoures(_loc2_);
            return {
               "consumeVos":_loc2_,
               "resoures":_loc4_
            };
         }
         return null;
      }
      
      public function getHalo1(param1:ItemVo) : Object
      {
         var _loc3_:Object = null;
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc6_:Object = null;
         var _loc5_:Object = param1.data;
         var _loc2_:int = int(_loc5_.targetId);
         if(!HaloManager.getIns().getActiveHalo(_loc2_))
         {
            _loc3_ = Unify.vo(_loc2_,"Halo");
            _loc4_ = ConsumeManager.getIns().getShowValues(_loc3_);
            _loc6_ = getResoures(_loc4_);
            return {
               "consumeVos":_loc4_,
               "resoures":_loc6_
            };
         }
         return null;
      }
      
      public function getHalo2(param1:ItemVo) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc5_:Object = null;
         var _loc4_:Object = param1.data;
         if(_loc4_)
         {
            _loc2_ = {
               "consume_type":"item",
               "consume_subType":_loc4_.strongerResources,
               "consume_count":"1,1,1,1,1"
            };
            _loc3_ = ConsumeManager.getIns().getShowValues(_loc2_);
            _loc5_ = getResoures(_loc3_);
            return {
               "consumeVos":_loc3_,
               "resoures":_loc5_
            };
         }
         return null;
      }
      
      public function getHalo3(param1:ItemVo) : Object
      {
         var _loc5_:Object = param1.data;
         var _loc2_:int = int(_loc5_.targetId);
         var _loc3_:Object = Unify.vo(_loc2_,"HaloFacade");
         var _loc4_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc3_);
         var _loc6_:Object = getResoures(_loc4_);
         return {
            "consumeVos":_loc4_,
            "resoures":_loc6_
         };
      }
      
      public function getDataById(param1:Number) : Object
      {
         var _loc2_:Object = {
            "consume_type":"item",
            "consume_subType":String(param1),
            "consume_count":"1,1"
         };
         var _loc3_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc2_);
         var _loc4_:Object = getResoures(_loc3_);
         return {
            "consumeVos":_loc3_,
            "resoures":_loc4_
         };
      }
   }
}

