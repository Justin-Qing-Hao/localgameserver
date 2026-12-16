package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.prop.ItemType;
   
   public class ConsumeManager extends Singleton
   {
      
      private var bag:BagModelManager = BagModelManager.getIns();
      
      public function ConsumeManager()
      {
         super();
      }
      
      public static function getIns() : ConsumeManager
      {
         return Singleton.getIns(ConsumeManager);
      }
      
      public function getShowValues(param1:Object) : Vector.<ConsumeVo>
      {
         var _loc8_:ConsumeVo = null;
         var _loc16_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc9_:int = 0;
         var _loc7_:String = null;
         var _loc17_:String = null;
         var _loc4_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc10_:Object = null;
         var _loc15_:Array = null;
         var _loc13_:Array = null;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:Boolean = false;
         var _loc2_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc18_:Vector.<ConsumeVo> = new Vector.<ConsumeVo>();
         var _loc20_:Array = param1.consume_type.split(";");
         var _loc21_:Array = param1.consume_subType.split(";");
         var _loc19_:Array = param1.consume_count.split(";");
         _loc9_ = 0;
         while(_loc9_ < _loc20_.length)
         {
            _loc7_ = _loc20_[_loc9_];
            _loc17_ = _loc21_[_loc9_];
            _loc4_ = _loc19_[_loc9_];
            _loc8_ = new ConsumeVo();
            _loc11_ = int(_loc4_);
            if(_loc7_ == "coin")
            {
               _loc8_.type = _loc17_;
               _loc8_.numFormat = _loc4_;
               _loc3_ = ItemType.moneyData;
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc10_ = _loc3_[_loc5_];
                  if(_loc17_ == _loc10_.type)
                  {
                     _loc16_ = Number(_loc10_.count);
                     break;
                  }
                  _loc5_++;
               }
               renderColorCoin(_loc8_,_loc16_,_loc11_);
               _loc18_.push(_loc8_);
            }
            else if(_loc17_.split(",").length > 1)
            {
               _loc15_ = _loc17_.split(",");
               _loc13_ = _loc4_.split(",");
               _loc6_ = 0;
               while(_loc6_ < _loc15_.length)
               {
                  _loc8_ = new ConsumeVo();
                  _loc8_.type = _loc7_;
                  _loc8_.id = int(_loc15_[_loc6_]);
                  _loc11_ = int(_loc13_[_loc6_]);
                  _loc16_ = BagModelManager.getIns().getUseItemNumById(_loc8_.id);
                  renderNum(_loc8_,_loc16_,_loc11_);
                  renderColorItem(_loc8_,_loc16_,_loc11_);
                  _loc18_.push(_loc8_);
                  _loc6_++;
               }
            }
            else if(_loc17_.split("+").length > 1)
            {
               _loc15_ = _loc17_.split("+");
               _loc11_ = int(_loc4_);
               _loc6_ = 0;
               while(_loc6_ < _loc15_.length)
               {
                  _loc8_ = new ConsumeVo();
                  _loc8_.type = _loc7_;
                  _loc8_.id = int(_loc15_[_loc6_]);
                  _loc16_ = BagModelManager.getIns().getUseItemNumById(_loc8_.id);
                  _loc8_.numFormat = _loc16_ + "/" + _loc11_;
                  _loc8_.num = _loc11_;
                  _loc18_.push(_loc8_);
                  if(_loc16_ > 0 && _loc16_ >= _loc11_)
                  {
                     _loc8_.colorItem = hasColor;
                     _loc8_.hasItem = true;
                  }
                  else
                  {
                     _loc8_.colorItem = noColor;
                     _loc8_.hasItem = false;
                  }
                  _loc6_++;
               }
            }
            else
            {
               _loc8_.type = _loc7_;
               _loc8_.id = int(_loc17_);
               _loc16_ = BagModelManager.getIns().getUseItemNumById(int(_loc17_));
               renderNum(_loc8_,_loc16_,_loc11_);
               renderColorItem(_loc8_,_loc16_,_loc11_);
               _loc18_.push(_loc8_);
            }
            _loc9_++;
         }
         return _loc18_;
      }
      
      public function renderNum(param1:ConsumeVo, param2:Number, param3:Number) : void
      {
         param1.num = param3;
         param1.ownNum = param2;
         param1.numFormat = param2 + "/" + param3;
      }
      
      public function renderColorCoin(param1:ConsumeVo, param2:Number, param3:Number) : void
      {
         if(param2 > 0 && param2 >= param3)
         {
            param1.hasCoin = true;
            param1.colorCoin = hasColor;
         }
         else
         {
            param1.hasCoin = false;
            param1.colorCoin = noColor;
         }
      }
      
      public function renderColorItem(param1:ConsumeVo, param2:Number, param3:Number) : void
      {
         if(param2 > 0 && param2 >= param3)
         {
            param1.hasItem = true;
            param1.colorItem = hasColor;
         }
         else
         {
            param1.hasItem = false;
            param1.colorItem = noColor;
         }
      }
      
      public function get hasColor() : uint
      {
         return 62470;
      }
      
      public function get noColor() : uint
      {
         return 16766976;
      }
      
      public function checkNodeEnough(param1:Object) : Boolean
      {
         var _loc5_:ConsumeVo = null;
         var _loc4_:int = 0;
         var _loc3_:Vector.<ConsumeVo> = getShowValues(param1);
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_];
            if(_loc5_.hasCoin == true)
            {
               _loc2_++;
            }
            else if(_loc5_.hasItem == true)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         if(_loc2_ == _loc3_.length)
         {
            return true;
         }
         return false;
      }
      
      public function checkStrongEnough(param1:Object) : Boolean
      {
         var _loc5_:Vector.<ConsumeVo> = undefined;
         var _loc3_:int = 0;
         var _loc4_:ConsumeVo = null;
         var _loc2_:ConsumeVo = null;
         var _loc7_:int = 0;
         var _loc6_:ConsumeVo = null;
         if(checkNodeEnough(param1))
         {
            return true;
         }
         _loc5_ = getShowValues(param1);
         _loc3_ = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            if(_loc6_.hasCoin == true)
            {
               _loc3_++;
            }
            else if(_loc6_.id == 101005001)
            {
               _loc2_ = _loc6_;
            }
            else
            {
               _loc4_ = _loc6_;
            }
            _loc7_++;
         }
         if(_loc4_.hasItem)
         {
            if(_loc3_ == 1)
            {
               _loc3_ = int(_loc5_.length);
            }
         }
         if(_loc3_ == _loc5_.length)
         {
            return true;
         }
         return false;
      }
      
      public function getConsumeVoById(param1:int, param2:int = 1, param3:String = "item") : ConsumeVo
      {
         var _loc6_:ItemVo = null;
         var _loc7_:ConsumeVo = new ConsumeVo();
         var _loc5_:int = 0;
         var _loc4_:int = param2;
         _loc7_.type = param3;
         _loc7_.id = param1;
         if(param3 == "item")
         {
            _loc6_ = BagModelManager.getIns().getUseItemVoById(param1);
            if(_loc6_ == null)
            {
               _loc6_ = BagModelManager.getIns().getUseItemVoById(param1);
            }
            if(_loc6_)
            {
               _loc5_ = _loc6_.count;
            }
         }
         if(param3 === "petElf")
         {
            _loc5_ = BagModelManager.getIns().petElfs.getItemNumById(param1);
         }
         renderNum(_loc7_,_loc5_,_loc4_);
         renderColorItem(_loc7_,_loc5_,_loc4_);
         return _loc7_;
      }
      
      public function getConsumeVosByConfigIds(param1:Array) : Vector.<ConsumeVo>
      {
         var _loc5_:int = 0;
         var _loc3_:Vector.<ConsumeVo> = undefined;
         var _loc2_:Vector.<ConsumeVo> = new Vector.<ConsumeVo>();
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = getShowValues(ItemVoManager.getIns().getConfigVoById(param1[_loc5_],"ConsumeConfig"));
            for each(var _loc4_:ConsumeVo in _loc3_)
            {
               _loc2_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function getConsumeVoByConfigId(param1:int) : ConsumeVo
      {
         return getShowValues(ItemVoManager.getIns().getConfigVoById(param1,"ConsumeConfig"))[0];
      }
   }
}

