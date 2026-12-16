package models.vo
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.VoBasic;
   import utils.LogicRandom;
   
   public class LevelDropVo extends VoBasic
   {
      
      public var data:Object;
      
      public var id:Number;
      
      public var copyId:Number;
      
      public var type:int;
      
      public var mode:int;
      
      public var role1:int;
      
      public var role2:int;
      
      private var seeds:Object;
      
      private var randoms:Object;
      
      public var config:Object;
      
      private var killCount:Object;
      
      public var drops:Object;
      
      private var mobCount:Number;
      
      private var dropConfigCache:Object = {};
      
      public var pickItems:Object;
      
      private var _dropProbability:Number = 0;
      
      private var _dropExpbability:Number = 0;
      
      private var _dropSpiritbability:Number = 0;
      
      private var _monsterDrop:Object = {};
      
      public function LevelDropVo(param1:Array)
      {
         var _loc3_:int = 0;
         var _loc2_:DropVO = null;
         super();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new DropVO();
            _loc2_.buildFromObject(param1[_loc3_]);
            _loc2_.DropIndex = _loc3_;
            if(param1[_loc3_].hasOwnProperty("dropIndex"))
            {
               _loc2_.DropIndex = param1[_loc3_].dropIndex;
            }
            if(_loc2_.monsterId > 0)
            {
               if(_monsterDrop.hasOwnProperty(_loc2_.monsterId) == false)
               {
                  _monsterDrop[_loc2_.monsterId] = [];
               }
               _monsterDrop[_loc2_.monsterId].push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      public function hasDropByMonsterId(param1:int) : int
      {
         var _loc2_:* = undefined;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:DropVO = null;
         if(_monsterDrop.hasOwnProperty(param1))
         {
            _loc3_ = _monsterDrop[param1];
            _loc6_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc6_.indexOf(_loc4_.index) < 0)
               {
                  _loc6_.push(_loc4_.index);
               }
               _loc5_++;
            }
            return _loc6_.length;
         }
         return 0;
      }
      
      public function getDropByMonsterId(param1:int, param2:int) : Vector.<DropVO>
      {
         var _loc3_:Vector.<DropVO> = undefined;
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:DropVO = null;
         if(_monsterDrop.hasOwnProperty(param1))
         {
            _loc6_ = -1;
            _loc5_ = _monsterDrop[param1];
            _loc3_ = new Vector.<DropVO>();
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc4_ = _loc5_[_loc7_];
               if(_loc4_.index == param2)
               {
                  _loc3_.push(_loc4_);
                  _loc6_ = _loc7_;
               }
               _loc7_++;
            }
            if(_loc6_ > -1)
            {
               _loc5_.splice(_loc6_,1);
            }
         }
         return _loc3_;
      }
      
      public function get dropSpiritbability() : Number
      {
         return _dropSpiritbability;
      }
      
      public function set dropSpiritbability(param1:Number) : void
      {
         _dropSpiritbability = param1;
      }
      
      public function get dropExpbability() : Number
      {
         return _dropExpbability;
      }
      
      public function set dropExpbability(param1:Number) : void
      {
         _dropExpbability = param1;
      }
      
      public function get dropProbability() : Number
      {
         return _dropProbability;
      }
      
      public function set dropProbability(param1:Number) : void
      {
         _dropProbability = param1;
      }
      
      public function dropByMobId(param1:int, param2:Object, param3:int) : Boolean
      {
         var _loc11_:int = 0;
         var _loc15_:int = 0;
         var _loc13_:Number = NaN;
         var _loc6_:int = 0;
         var _loc9_:Object = null;
         var _loc4_:Boolean = false;
         var _loc12_:String = null;
         var _loc8_:String = null;
         var _loc14_:Object = this.config[param1];
         if(!_loc14_)
         {
            SimpleTextLog.getIns().log("在关卡:" + this.id + " 配置中没有找到怪物: " + param1 + " 的掉落信息");
            return false;
         }
         this.killCount[param1] ||= 0;
         if(++this.killCount[param1] > _loc14_.count)
         {
            SimpleTextLog.getIns().log("检测到异常，怪物数量超过最大配置的怪物数！",param1,_loc14_.count);
            return false;
         }
         if(!this.randoms[param1])
         {
            this.randoms[param1] = new LogicRandom(this.seeds[param1]);
         }
         var _loc7_:LogicRandom = this.randoms[param1];
         _loc11_ = 0;
         while(_loc11_ < _loc14_.dropIds.length)
         {
            _loc15_ = this.role1;
            _loc13_ = Math.floor(_loc7_.random() * 1000000);
            if(_loc13_ % this.mode)
            {
               _loc15_ = this.role2;
            }
            _loc6_ = int(_loc14_.dropIds[_loc11_]);
            _loc9_ = getDropConfig(_loc6_,_loc15_);
            if(_loc9_)
            {
               if(!(param3 != 0 && _loc9_.pickByMan != param3))
               {
                  _loc4_ = this.dropByDropIdAndRole(param2,_loc7_,_loc15_,_loc6_);
                  if(!_loc4_)
                  {
                     SimpleTextLog.getIns().log("计算掉落失败, 掉落ID: " + _loc6_ + "mid=" + param1);
                     return false;
                  }
                  _loc12_ = "";
                  for(var _loc10_:String in param2.itemID)
                  {
                     _loc12_ += _loc10_ + ",";
                  }
                  _loc8_ = "";
                  for(var _loc5_:String in param2.equipID)
                  {
                     _loc8_ += _loc5_ + ",";
                  }
               }
            }
            _loc11_++;
         }
         return true;
      }
      
      private function dropByDropIdAndRole(param1:Object, param2:LogicRandom, param3:int, param4:int) : Boolean
      {
         var config:Object;
         var dropItems:Array;
         var dropItemProbs:Array;
         var dropEquips:Array;
         var dropEquipProbs:Array;
         var dropfeathers:Array;
         var dropfeatherProbs:Array;
         var dropItemId:int;
         var d1:Number;
         var adddropProbability:Number;
         var num:int;
         var i:int;
         var dropEqId:int;
         var eqNum:int;
         var eqRand:int;
         var j:int;
         var feaNum:int;
         var feaRand:int;
         var dropFeatherId:int;
         var j3:int;
         var self:LevelDropVo;
         var dropValue:Function;
         var drops:Object = param1;
         var random:LogicRandom = param2;
         var roleId:int = param3;
         var dropId:int = param4;
         if(dropId < 1)
         {
            return false;
         }
         config = getDropConfig(dropId,roleId);
         if(!config)
         {
            return false;
         }
         dropItems = config.dropItems;
         dropItemProbs = config.dropItemProbs;
         dropEquips = config["dropEquips:" + roleId];
         dropEquipProbs = config["dropEquipProbs:" + roleId];
         dropfeathers = config.dropfeathers;
         dropfeatherProbs = config.dropfeatherProbs;
         drops.itemID ||= {};
         drops.equipID ||= {};
         this.drops.itemID ||= {};
         this.drops.equipID ||= {};
         drops.featherID ||= {};
         adddropProbability = 1 + this.dropProbability;
         num = 0;
         while(num < config.itemMaxNum)
         {
            if(config.type == 0)
            {
               dropItemId = int(dropItems[random.getArrayRand(dropItemProbs)]);
               if(dropItemId > 0)
               {
                  drops.itemID[dropItemId] ||= 0;
                  drops.itemID[dropItemId]++;
                  this.drops.itemID[dropItemId] ||= 0;
                  this.drops.itemID[dropItemId]++;
               }
            }
            else
            {
               i = 0;
               while(i < dropItems.length)
               {
                  d1 = dropItemProbs[i] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropItemId = int(dropItems[i]);
                     if(dropItemId > 0)
                     {
                        drops.itemID[dropItemId] ||= 0;
                        drops.itemID[dropItemId]++;
                        this.drops.itemID[dropItemId] ||= 0;
                        this.drops.itemID[dropItemId]++;
                     }
                  }
                  i = i + 1;
               }
            }
            num = num + 1;
         }
         eqNum = 0;
         while(eqNum < config.equMaxNum)
         {
            if(config.type == 0)
            {
               eqRand = random.getArrayRand(dropEquipProbs);
               dropEqId = int(dropEquips[eqRand]);
               if(dropEqId > 0)
               {
                  drops.equipID[dropEqId] ||= 0;
                  drops.equipID[dropEqId]++;
                  this.drops.equipID[dropEqId] ||= 0;
                  this.drops.equipID[dropEqId]++;
               }
            }
            else
            {
               j = 0;
               while(j < dropEquips.length)
               {
                  d1 = dropEquipProbs[j] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropEqId = int(dropEquips[j]);
                     if(dropEqId > 0)
                     {
                        drops.equipID[dropEqId] ||= 0;
                        drops.equipID[dropEqId]++;
                        this.drops.equipID[dropEqId] ||= 0;
                        this.drops.equipID[dropEqId]++;
                     }
                  }
                  j = j + 1;
               }
            }
            eqNum = eqNum + 1;
         }
         feaNum = 0;
         while(feaNum < config.feaMaxNum)
         {
            if(config.type == 0)
            {
               feaRand = random.getArrayRand(dropfeatherProbs);
               dropFeatherId = int(dropfeathers[feaRand]);
               if(dropFeatherId > 0)
               {
                  drops.featherID[dropFeatherId] ||= 0;
                  drops.featherID[dropFeatherId]++;
                  this.drops.featherID[dropFeatherId] ||= 0;
                  this.drops.featherID[dropFeatherId]++;
               }
            }
            else
            {
               j3 = 0;
               while(j3 < dropfeathers.length)
               {
                  d1 = dropfeatherProbs[j3] * adddropProbability;
                  d1 = Math.round(d1 * 100) / 100;
                  if(random.randomOcced(d1))
                  {
                     dropFeatherId = int(dropfeathers[j3]);
                     if(dropFeatherId > 0)
                     {
                        drops.featherID[dropFeatherId] ||= 0;
                        drops.featherID[dropFeatherId]++;
                        this.drops.featherID[dropFeatherId] ||= 0;
                        this.drops.featherID[dropFeatherId]++;
                     }
                  }
                  j3 = j3 + 1;
               }
            }
            feaNum = feaNum + 1;
         }
         self = this;
         dropValue = function(param1:*, param2:Number):void
         {
            drops[param1] ||= 0;
            if(config[param1])
            {
               var _loc3_:* = param1;
               var _loc4_:Number = drops[_loc3_] + parseInt(config[param1]);
               drops[_loc3_] = _loc4_;
               drops[param1] += int(config[param1] * param2);
            }
            self.drops[param1] ||= 0;
            if(config[param1])
            {
               _loc3_ = param1;
               _loc4_ = self.drops[_loc3_] + parseInt(config[param1]);
               self.drops[_loc3_] = _loc4_;
               self.drops[param1] += int(config[param1] * param2);
            }
         };
         dropValue("exp",this._dropExpbability);
         dropValue("spirit",this._dropSpiritbability);
         dropValue("fuIntegral",0);
         return true;
      }
      
      private function getDropConfig(param1:int, param2:int) : Object
      {
         var _loc7_:Object = null;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc11_:int = 0;
         var _loc10_:String = null;
         var _loc9_:Array = null;
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc6_:Array = null;
         dropConfigCache[param1] ||= {};
         if(!dropConfigCache[param1][param2])
         {
            _loc7_ = data[param1.toString()];
            if(!_loc7_)
            {
               trace("没有找到该掉落配置, id: " + param1);
               return null;
            }
            _loc5_ = _loc7_.itemId.split(";");
            _loc4_ = _loc7_.itemProbability.split(";");
            if(_loc5_.length != _loc4_.length)
            {
               trace("掉落编码: " + param1 + " 的物品类型和概率数量不一致");
               return null;
            }
            _loc7_.dropItems = _loc5_;
            _loc7_.dropItemProbs = _loc4_;
            _loc11_ = 1;
            while(_loc11_ <= 5)
            {
               _loc10_ = "equ" + _loc11_;
               if(!_loc7_[_loc10_])
               {
                  trace("掉落编码: " + param1 + " 没有配置职业: " + param2 + " 的掉落");
                  return null;
               }
               _loc9_ = _loc7_[_loc10_].split(";");
               _loc3_ = _loc7_.equProbability.split(";");
               if(_loc9_.length != _loc3_.length)
               {
                  trace("掉落编码: " + param1 + " 的装备类型和概率数量不一致");
                  return null;
               }
               _loc7_["dropEquips:" + _loc11_] = _loc9_;
               _loc7_["dropEquipProbs:" + _loc11_] = _loc3_;
               _loc11_++;
            }
            if(_loc7_.hasOwnProperty("featherID"))
            {
               _loc8_ = _loc7_.featherID.split(";");
               _loc6_ = _loc7_.feaProbability.split(";");
               if(_loc8_.length != _loc6_.length)
               {
                  trace("掉落编码: " + param1 + " 的羽毛类型和概率数量不一致");
                  return null;
               }
               _loc7_.dropfeathers = _loc8_;
               _loc7_.dropfeatherProbs = _loc6_;
            }
            dropConfigCache[param1][param2] = _loc7_;
         }
         return dropConfigCache[param1][param2];
      }
      
      public function Destroy() : void
      {
         for(var _loc1_:String in _monsterDrop)
         {
            delete _monsterDrop[_loc1_];
         }
      }
   }
}

