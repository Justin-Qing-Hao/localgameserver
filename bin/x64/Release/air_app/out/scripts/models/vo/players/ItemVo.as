package models.vo.players
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.VoBasic;
   import flash.text.TextField;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import modules.fashion.model.FashionProxy;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.TipsGemStone;
   
   public class ItemVo extends VoBasic
   {
      
      public var id:int;
      
      public var exp:int;
      
      public var count:int;
      
      public var type:String;
      
      public var isConsume:int;
      
      public var part:String;
      
      public var fiveElements:String = "";
      
      public var entityId:String;
      
      public var key:Number = 0;
      
      public var hpMax:Number = 0;
      
      public var mpMax:Number = 0;
      
      public var atk:Number = 0;
      
      public var phyDef:Number = 0;
      
      public var magRes:Number = 0;
      
      public var reduceMagDef:Number = 0;
      
      public var hit:Number = 0;
      
      public var dodge:Number = 0;
      
      public var critical:Number = 0;
      
      public var toughness:Number = 0;
      
      public var lucky:Number = 0;
      
      public var guardian:Number = 0;
      
      public var reHP:Number = 0;
      
      public var reMP:Number = 0;
      
      public var growthRate:Number = 0;
      
      public var buyTime:Number = 0;
      
      public var orgData:Object;
      public var level:int = 0;
      
      public var injectLevel:int = 0;
      
      public var intensifyExp:Number = 0;
      
      public var titles:Array;
      
      public var xMove:Number = 0;
      
      public var fatigueMax:Number = 0;
      
      public var reFatigue:Number = 0;
      
      public var soar:Number = 0;
      
      public var sprint:Number = 0;
      
      public var expiredTime:Number = 0;
      
      public var startTime:Number = 0;
      
      public var status:Number = 0;
      
      public var wingFacade:int = 0;
      
      public var haloFacade:int = 0;
      
      public var facades:Object = {};
      
      public var inlayInfo:Array = [];
      
      public var pos:int;
      
      public var tempPos:Number = -1;
      
      public var tempType:String;
      
      public var data:Object;
      
      public var data2:Object;
      
      public var isNew:Boolean = false;
      
      public var index:int = 0;
      
      public var inBody:Boolean = false;
      
      public var gemHole:Object = {};
      
      public var petElfAtt:Object = null;
      
      public var lock:int = 0;
      
      protected var _addVo:Object;
      
      private var _resourceId:int;
      
      public var cd:Number = 0;
      
      public var quality:int;
      
      public var lightResist:Number = 0;
      
      public var darkResist:Number = 0;
      
      public var waterResist:Number = 0;
      
      public var fireResist:Number = 0;
      
      public var woodResist:Number = 0;
      
      public var soilResist:Number = 0;
      
      public var windResist:Number = 0;
      
      public var rayResist:Number = 0;
      
      public var name:String = "";
      
      public var step:int = 1;
      
      public var train:ItemVo;
      
      public var haloLevel:int = 0;
      
      public var monsterCardId:Number;
      
      public var sealedSoul:Object;

      // The server merges the seal into equipment totals. Split only the tooltip copy.
      public function tooltipGear() : ItemVo
      {
         if(!sealedSoul || !sealedSoul.id) return this;
         var gear:ItemVo = this.clone;
         var soul:ItemVo = new ItemVo();
         soul.buildFromObject(sealedSoul);
         for each(var row:Object in AttributeValue.getNameValues(soul))
         {
            var field:String = row.attrName;
            gear[field] = this[field] - soul[field] - soul.getLevelAdd(field);
         }
         return gear;
      }

      // 灵装按角色部位强化，旧装备等级表中没有这一系列。
      public function refineLabel(ordinary:Object) : String
      {
         var row:Object = ordinary;
         if(ItemPart.isRoleEquip2ByPart(part ? part : configVo.part))
         {
            row = Unify.vo(1000 + level,"Equ2RefineExp");
         }
         if(row && row.refineName) return row.refineName;
         return "Lv." + level;
      }

      public function hasGemTooltip() : Boolean
      {
         return !ItemPart.isRoleEquip2ByPart(part ? part : configVo.part) && inlayInfo != null;
      }

      // 用装备实例已计算的属性，避免读取另一角色的槽位或重复计算强化。
      public function appendSpiritOrbs(write:Function,x:int,y:int) : int
      {
         if(!ItemPart.isRoleEquip2ByPart(part ? part : configVo.part) || !inlayInfo || !inlayInfo.length) return y;
         var sockets:Object = {};
         for each(var orb:ItemVo in inlayInfo)
         {
            if(!orb || orb.id <= 0) continue;
            var cfg:Object = ItemVoManager.getIns().getConfigVoById(orb.id,"SpiritOrbAtt");
            if(cfg) sockets[cfg.part] = orb;
         }

         // 存档中的槽位是无序对象。固定黄、红、蓝的显示顺序，空槽不占行。
         // 590 像素高的窗口内，五条基础属性、三颗玉和两行装备说明同时出现时收紧行距。
         var compact:Boolean = y >= 205 && sockets.orvYellow && sockets.orvRed && sockets.orvBlue
            && configVo.describe && configVo.describe.length > 13;
         var spacing:int = compact ? 18 : 20;
         var title:TextField;
         for each(var slot:String in ["orvYellow","orvRed","orvBlue"])
         {
            var gem:ItemVo = sockets[slot] as ItemVo;
            if(!gem) continue;
            var stats:Array = AttributeValue.getNameValues(gem);
            if(!stats.length) continue;
            if(!title) title = write("灵玉加成",x,y += 23,15553536);
            for(var i:int = 0; i < stats.length; i++)
            {
               y += spacing;
               if(i == 0)
               {
                  var icon:TipsGemStone = new TipsGemStone(gem.id);
                  if(compact) icon.scaleX = icon.scaleY = 0.9;
                  icon.x = x;
                  icon.y = y;
                  title.parent.addChild(icon);
               }
               write(stats[i].name + "：" + stats[i].num,x + 23,y,6233605,compact ? 15 : 16);
            }
         }
         return y;
      }

      public function appendSeal(write:Function,x:int,y:int) : int
      {
         if(!sealedSoul || !sealedSoul.id) return y;
         var soul:ItemVo = new ItemVo();
         soul.buildFromObject(sealedSoul);
         write(soul.configVo.name + "+" + soul.level,x,y += 23,0xE81985);
         for each(var row:Object in AttributeValue.getNameValues(soul))
            write(row.name + row.sign + row.num,x,y += 23,0xE81985);
         return y;
      }

      // Only one skill slot is configured. Use its saved rank, not unrelated entries.
      public function recastState() : Object
      {
         var cfg:Object = configVo;
         var open:Object = Unify.vo(cfg.part + "_" + cfg.roleConditions,"EquRecastOpen");
         if(!open || !open.skillId_0 || !open.recastLevAll_0) return null;
         var ids:Array = open.skillId_0.split(";");
         var thresholds:Array = open.recastLevAll_0.split(";");
         var current:Object = recastSkill ? recastSkill["0"] : null;
         var rank:int = current ? int(current.level) : 0;
         rank = Math.max(0,Math.min(rank,ids.length));
         var next:int = rank < ids.length && rank < thresholds.length ? int(thresholds[rank]) : 0;
         return {"skillId":int(ids[Math.max(0,rank-1)]),"active":rank>0,"threshold":next};
      }


      public var recast:Object = {};
      
      public var recastSkill:Object = {};
      
      public var wingSkillId:int = -1;
      
      public var extract:Object = {};
      
      public var srValue:Number = 0;
      
      public var baoZhuLv:int = 0;
      
      public var power:int = 0;
      
      private var _skills:Vector.<SkillConfigVO>;
      
      public var classType:String;
      
      public function ItemVo(param1:int = 0, param2:int = 1)
      {
         super();
         this.setItemIdNum(param1,param2);
      }
      
      public function set resourceId(param1:int) : void
      {
      }
      
      public function get resourceId() : int
      {
         var _loc1_:Object = configVo;
         if(_loc1_ && _loc1_.hasOwnProperty("resourceId"))
         {
            _resourceId = _loc1_.resourceId;
         }
         return _resourceId;
      }
      
      public function get clone() : ItemVo
      {
         var _loc1_:ItemVo = new ItemVo();
         _loc1_.buildFromObject(this.cloneToObject());
         _loc1_.inlayInfo = this.inlayInfo;
         return _loc1_;
      }
      
      public function get fiveElementNames() : String
      {
         var _loc5_:int = 0;
         var _loc1_:String = "";
         var _loc2_:Array = new Array("","白虎","青龙","玄武","朱雀","黄麟");
         var _loc4_:Array = fiveElements.split(",");
         _loc4_.sort(16);
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_.push(_loc2_[_loc4_[_loc5_]]);
            _loc5_++;
         }
         return _loc3_.join(",");
      }
      
      public function get fiveElementColors() : String
      {
         var _loc5_:int = 0;
         var _loc1_:String = "";
         var _loc2_:Array = new Array("","#FFFFFF","#006600","#0000FF","#FF0000","#FFFF00");
         var _loc4_:Array = fiveElements.split(",");
         _loc4_.sort(16);
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_.push(_loc2_[_loc4_[_loc5_]]);
            _loc5_++;
         }
         return _loc3_.join(",");
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:Object = null;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc7_:ItemVo = null;
         if(param1.hasOwnProperty("data") && param1.data != null)
         {
            super.buildFromObject(param1.data);
            param1 = param1.data;
         }
         else
         {
            super.buildFromObject(param1);
         }
         orgData = param1;
         // A full equipment refresh also clears the previous seal on removal.
         if(param1.hasOwnProperty("sealedSoul") || param1.hasOwnProperty("entityId") && param1.hasOwnProperty("id"))
            sealedSoul = param1.hasOwnProperty("sealedSoul") ? param1.sealedSoul : null;
         if(param1.hasOwnProperty("inlay"))
         {
            inlayInfo.length = 0;
            for(var _loc8_:String in param1.inlay)
            {
               _loc3_ = int(param1.inlay[_loc8_]);
               if(_loc3_ > 0)
               {
                  _loc4_ = {
                     "id":_loc3_,
                     "pos":_loc8_
                  };
                  _loc6_ = AttributeValue.getPropVoConfigValues(_loc3_)[0];
                  _loc2_ = _loc6_["attributeName"];
                  _loc5_ = int(_loc6_["num"]);
                  _loc4_[_loc2_] = _loc5_;
               }
               else
               {
                  _loc4_ = param1.inlay[_loc8_];
                  _loc4_["pos"] = _loc8_;
               }
               _loc7_ = new ItemVo();
               _loc7_.buildFromObject(_loc4_);
               inlayInfo.push(_loc7_);
            }
         }
         if(param1.hasOwnProperty("train"))
         {
            train = new ItemVo();
            if(param1.train)
            {
               train.buildFromObject(param1.train);
            }
         }
         this.updateStartTime();
      }
      
      public function updateStartTime() : void
      {
         startTime = GameData.serverTime;
      }
      
      public function setItemIdNum(param1:int, param2:int = 1) : void
      {
         this.id = param1;
         this.count = param2;
      }
      
      protected function get addVo() : Object
      {
         if(id > 0)
         {
            _addVo = configVo;
         }
         if(part === "petElf")
         {
            _addVo = Unify.vo(configVo.baseId,"PetElfAtt");
         }
         return _addVo;
      }
      
      public function getLevelAdd(param1:String) : Number
      {
         var _loc2_:Number = 0;
         if(part != "amulet")
         {
            if(addVo && addVo.hasOwnProperty(param1 + "Add"))
            {
               if(part === "petElf")
               {
                  if(this[param1] > 0)
                  {
                     _loc2_ = getCheckLevel(level) * addVo[param1 + "Add"];
                     _loc2_ = getNumber(_loc2_ + 0.0001);
                  }
               }
               else
               {
                  _loc2_ = getCheckLevel(level) * addVo[param1 + "Add"];
                  _loc2_ = getNumber(_loc2_ + 0.0001);
               }
            }
         }
         return _loc2_;
      }
      
      public function setBaoZhuLevel(param1:int) : void
      {
         baoZhuLv = param1;
      }
      
      public function getBaoZhuLevel() : int
      {
         return baoZhuLv;
      }
      
      public function getBaozhu(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         if(param1 > 0 && ItemPart.isRoleFashionByPart(part))
         {
            _loc2_ = Number(FashionProxy.FasExtVo.basicAtt[getBaoZhuLevel()]);
            return Unify.round(param1 * _loc2_);
         }
         return 0;
      }
      
      public function getCheckLevel(param1:int) : int
      {
         var _loc2_:int = param1;
         if(type == "fashion")
         {
            _loc2_ = param1 % 6;
         }
         return _loc2_;
      }
      
      public function getNumber(param1:Number) : Number
      {
         return Math.round(param1 + 0.0001);
      }
      
      public function get configVo() : Object
      {
         if(ItemVoManager.getIns().hasConfigVoById(id))
         {
            return ItemVoManager.getIns().getConfigVoById(id);
         }
         return {};
      }
      
      public function get fashionHasTime() : Boolean
      {
         return expiredTime == -1 || startTime < expiredTime;
      }
      
      public function getBasicAndLevelAdd(param1:Number, param2:String) : Number
      {
         var _loc3_:Number = getNumber(param1) + getLevelAdd(param2);
         if(ItemPart.isRoleFashionByPart(part))
         {
            _loc3_ += getBaozhu(_loc3_);
         }
         return _loc3_;
      }
      
      public function get allhpMax() : Number
      {
         return getBasicAndLevelAdd(hpMax,"hpMax");
      }
      
      public function get allmpMax() : Number
      {
         return getBasicAndLevelAdd(mpMax,"mpMax");
      }
      
      public function get allatk() : Number
      {
         return getBasicAndLevelAdd(atk,"atk");
      }
      
      public function get allphyDef() : Number
      {
         return getBasicAndLevelAdd(phyDef,"phyDef");
      }
      
      public function get allmagRes() : Number
      {
         return getBasicAndLevelAdd(magRes,"magRes");
      }
      
      public function get allreduceMagDef() : Number
      {
         return getBasicAndLevelAdd(reduceMagDef,"reduceMagDef");
      }
      
      public function get allhit() : Number
      {
         return getBasicAndLevelAdd(hit,"hit");
      }
      
      public function get alldodge() : Number
      {
         return getBasicAndLevelAdd(dodge,"dodge");
      }
      
      public function get allcritical() : Number
      {
         return getBasicAndLevelAdd(critical,"critical");
      }
      
      public function get alltoughness() : Number
      {
         return getBasicAndLevelAdd(toughness,"toughness");
      }
      
      public function get alllucky() : Number
      {
         return getBasicAndLevelAdd(lucky,"lucky");
      }
      
      public function get allguardian() : Number
      {
         return getBasicAndLevelAdd(guardian,"guardian");
      }
      
      public function get allreHP() : Number
      {
         return getBasicAndLevelAdd(reHP,"reHP");
      }
      
      public function get allreMP() : Number
      {
         return getBasicAndLevelAdd(reMP,"reMP");
      }
      
      public function get allsoar() : Number
      {
         return getBasicAndLevelAdd(soar,"soar");
      }
      
      public function get allsprint() : Number
      {
         return getBasicAndLevelAdd(sprint,"sprint");
      }
      
      public function get alllightResist() : Number
      {
         return getBasicAndLevelAdd(lightResist,"lightResist");
      }
      
      public function get alldarkResist() : Number
      {
         return getBasicAndLevelAdd(darkResist,"darkResist");
      }
      
      public function get allwaterResist() : Number
      {
         return getBasicAndLevelAdd(waterResist,"waterResist");
      }
      
      public function get allfireResist() : Number
      {
         return getBasicAndLevelAdd(fireResist,"fireResist");
      }
      
      public function get allwoodResist() : Number
      {
         return getBasicAndLevelAdd(woodResist,"woodResist");
      }
      
      public function get allsoilResist() : Number
      {
         return getBasicAndLevelAdd(soilResist,"soilResist");
      }
      
      public function get allwindResist() : Number
      {
         return getBasicAndLevelAdd(windResist,"windResist");
      }
      
      public function get allrayResist() : Number
      {
         return getBasicAndLevelAdd(rayResist,"rayResist");
      }
      
      public function AddSkillVo(param1:SkillConfigVO) : void
      {
         if(!_skills)
         {
            _skills = new Vector.<SkillConfigVO>();
         }
         _skills.push(param1);
         param1.level = 1;
      }
      
      public function GetSkillVOs() : Vector.<SkillConfigVO>
      {
         return _skills;
      }
      
      public function ClearPetElfAtt() : void
      {
         if(part === "petElf")
         {
            petElfAtt = null;
            hpMax = 0;
            mpMax = 0;
            atk = 0;
            phyDef = 0;
            magRes = 0;
            reduceMagDef = 0;
            hit = 0;
            dodge = 0;
            critical = 0;
            toughness = 0;
            lucky = 0;
            guardian = 0;
            reHP = 0;
            reMP = 0;
         }
      }
      
      public function ClearSkillVo() : void
      {
         if(_skills)
         {
            _skills.length = 0;
         }
      }
   }
}

