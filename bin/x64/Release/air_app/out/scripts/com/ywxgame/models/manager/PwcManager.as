package com.ywxgame.models.manager
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.utils.ColorConst;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PetBadgeVo;
   import models.vo.module.ToolTopIconVo;
   import models.vo.pet.PetWorldCupGroupHelperVo;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class PwcManager extends Singleton
   {
      
      public var helpVo:PetWorldCupGroupHelperVo;
      
      private var areaData:Object = {};
      
      private var finalData:Object = {};
      
      private var rankData:Object = {};
      
      private var guessData:Array = [];
      
      private var _isFinal:Boolean;
      
      private var _currData:Object;
      
      private var _myRank:int;
      
      private var _guess:Object;
      
      private var _selectArea:int = 0;
      
      private var petBadge:Object = {};
      
      public function PwcManager()
      {
         super();
      }
      
      public static function getIns() : PwcManager
      {
         return Singleton.getIns(PwcManager);
      }
      
      public function get selectArea() : int
      {
         return _selectArea;
      }
      
      public function set selectArea(param1:int) : void
      {
         _selectArea = param1;
      }
      
      public function get isFinal() : Boolean
      {
         return _isFinal;
      }
      
      public function set isFinal(param1:Boolean) : void
      {
         _isFinal = param1;
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.petWorldCupData)
         {
            _loc2_ = Number(param1.petWorldCupData.petLeitaiPoint || 0);
            _loc3_ = Number(param1.petWorldCupData.petJingcaiPoint || 0);
            UserModelManager.getIns().getCurretPlayerInfo().petLeitaiPoint = _loc2_;
            UserModelManager.getIns().getCurretPlayerInfo().petJingcaiPoint = _loc3_;
         }
         if(param1.petBadge)
         {
            petBadge = param1.petBadge;
         }
      }
      
      public function initData(param1:Object) : void
      {
         helpVo = new PetWorldCupGroupHelperVo();
         helpVo.buildFromObject(param1.data);
         _myRank = param1.myRank || 0;
         if(param1.petWorldCupData)
         {
            _guess = param1.petWorldCupData.guess || {};
         }
      }
      
      public function pustAreaData(param1:int, param2:Object) : void
      {
         _currData = param2;
         areaData[param1] = param2;
      }
      
      public function getAreaData(param1:int) : Object
      {
         _currData = areaData[param1];
         return _currData;
      }
      
      public function updateAreaData(param1:int, param2:int, param3:String, param4:Object) : void
      {
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Object = areaData[param1];
         if(_loc7_)
         {
            _loc5_ = _loc7_.data[param2].users;
            if(_loc5_)
            {
               _loc8_ = int(_loc5_.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc6_ = _loc5_[_loc9_];
                  if(_loc6_)
                  {
                     if(_loc6_.rid == param3)
                     {
                        _loc6_.data.pets = param4;
                        break;
                     }
                  }
                  _loc9_++;
               }
            }
         }
      }
      
      public function pustFinalData(param1:int, param2:Object) : void
      {
         _currData = param2;
         finalData[param1] = param2;
         guessData = param2.data[0].users;
      }
      
      public function getFinalData(param1:int) : Object
      {
         _currData = finalData[param1];
         return _currData;
      }
      
      public function updateFinalData(param1:int, param2:int, param3:String, param4:Object) : void
      {
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Object = finalData[param1];
         if(_loc7_)
         {
            _loc5_ = _loc7_.data[param2].users;
            if(_loc5_)
            {
               _loc8_ = int(_loc5_.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc6_ = _loc5_[_loc9_];
                  if(_loc6_)
                  {
                     if(_loc6_.rid == param3)
                     {
                        _loc6_.data.pets = param4;
                        break;
                     }
                  }
                  _loc9_++;
               }
            }
         }
      }
      
      public function pustRankData(param1:int, param2:Object) : void
      {
         rankData[param1] = param2;
      }
      
      public function getRankData(param1:int) : Object
      {
         return rankData[param1];
      }
      
      public function getTimeStr(param1:String) : String
      {
         var _loc3_:Array = param1.split("/");
         var _loc4_:Array = _loc3_[2].split("-");
         var _loc5_:Array = _loc4_[1].split(":");
         return _loc3_[1] + "月" + _loc4_[0] + "日" + Number(_loc5_[0]) + "点" + Number(_loc5_[1]) + "分";
      }
      
      public function timeLayout(param1:int) : String
      {
         if(param1 == 5)
         {
            return "";
         }
         var _loc2_:String = helpVo["stopTime_group" + param1];
         return getTimeStr(_loc2_);
      }
      
      public function timeFight(param1:int) : String
      {
         if(param1 == 5)
         {
            return "";
         }
         var _loc2_:String = helpVo["resultTime_group" + param1];
         return getTimeStr(_loc2_);
      }
      
      public function timeOpen(param1:int, param2:int = 0) : Boolean
      {
         if(GameData.gmLevel == 3)
         {
            return true;
         }
         if(helpVo.area == 1)
         {
            if(isFinal == false)
            {
               return true;
            }
         }
         var _loc4_:String = helpVo["resultTime_group" + param1];
         param2 = PwcManager.getIns().helpVo.gapTime * param2;
         var _loc3_:Number = DateModelManager.getIns().getTimeNumByTimeStr(_loc4_);
         _loc3_ += param2;
         return DateModelManager.getIns().getServerTimeMaxTime(_loc3_);
      }
      
      public function getCurrRankIndex() : int
      {
         return CommonConfig.petWorldCup - 1;
      }
      
      public function get currData() : Object
      {
         return _currData;
      }
      
      public function getCurrGroupTime(param1:int) : String
      {
         return _currData["data"][param1].rt;
      }
      
      public function get myTabbarIndex() : int
      {
         return int(_myRank % 16);
      }
      
      public function get currGroup() : int
      {
         return helpVo.group;
      }
      
      public function updateGuess(param1:*) : void
      {
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         _guess = param1.guess;
         var _loc2_:int = helpVo.area;
         var _loc4_:int = helpVo.group;
         var _loc3_:String = _loc2_ + "_" + _loc4_;
         if(_loc2_ == 0)
         {
            _loc7_ = areaData[selectArea].data[_loc4_].users;
         }
         else
         {
            _loc7_ = finalData[0].data[_loc4_].users;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.rid == _guess[_loc3_])
            {
               _loc5_.data.guessCnt = param1.guessCnt + 1;
               break;
            }
            _loc6_++;
         }
      }
      
      public function get guessList() : Array
      {
         return guessData;
      }
      
      public function get myGuessData() : Object
      {
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:int = helpVo.area;
         var _loc3_:int = helpVo.group;
         var _loc2_:String = _loc1_ + "_" + _loc3_;
         if(_loc1_ == 0)
         {
            _loc6_ = areaData[selectArea].data[_loc3_].users;
         }
         else
         {
            _loc6_ = finalData[0].data[_loc3_].users;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc5_];
            if(_loc4_.rid == _guess[_loc2_])
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getHasGuessData(param1:Object) : Boolean
      {
         for(var _loc2_:String in _guess)
         {
            if(param1.group == _loc2_ && param1.rid == _guess[_loc2_])
            {
               return true;
            }
         }
         return false;
      }
      
      public function getPetName(param1:Object, param2:Boolean = true) : String
      {
         var _loc4_:String = null;
         if(param1.nickName != "")
         {
            _loc4_ = param1.nickName;
         }
         else
         {
            _loc4_ = param1.name;
         }
         _loc4_ = Unify.getSimpleString(_loc4_,15);
         var _loc3_:String = ItemVoManager.getIns().getPropName(param1.id);
         return param2 ? _loc4_ + "（" + _loc3_ + "）" : _loc4_;
      }
      
      public function getTips(param1:Object, param2:Boolean = false) : String
      {
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         var _loc9_:String = "";
         var _loc7_:Array = ColorConst.strings(8);
         var _loc5_:Array = ["玩家：" + param1.data.name];
         var _loc11_:Array = ["前排：","中排：","后排："];
         var _loc3_:Number = 0;
         var _loc8_:Array = param1.data.pets;
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            _loc6_ = _loc8_[_loc10_];
            _loc5_.push(_loc11_[_loc10_] + getPetName(_loc6_),"战力：" + _loc6_.fightPower);
            _loc3_ += _loc6_.fightPower;
            _loc10_++;
         }
         _loc5_.push("总战力：" + _loc3_);
         var _loc4_:String = param2 ? "（点击可竞猜）" : "";
         if(canGuess == false)
         {
            _loc4_ = "";
         }
         _loc5_.push("竞猜人数：" + param1.data.guessCnt + _loc4_);
         _loc7_.push(ColorConst.string(16711680));
         return TipsManager.selectColors(_loc5_,_loc7_,true);
      }
      
      public function get canGuess() : Boolean
      {
         var _loc1_:int = helpVo.area;
         var _loc3_:int = helpVo.group;
         var _loc2_:String = _loc1_ + "_" + _loc3_;
         return _guess[_loc2_] == null;
      }
      
      public function getGuessTips(param1:*) : String
      {
         var _loc3_:Array = Unify.tip(893).split(";");
         var _loc2_:String = _loc3_[helpVo.group];
         return _loc2_.replace("num",param1);
      }
      
      public function getBadgeById(param1:*) : Object
      {
         return petBadge.badges ? petBadge.badges[param1] : null;
      }
      
      public function get curBadge() : String
      {
         return petBadge.curBadge;
      }
      
      public function setCurBadge(param1:*) : void
      {
         petBadge.curBadge = param1;
      }
      
      public function getPetBadgeTips(param1:Boolean = true) : Sprite
      {
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         var _loc10_:TextField = null;
         var _loc11_:TextField = null;
         var _loc7_:TextField = null;
         var _loc8_:TextField = null;
         var _loc9_:Sprite = new Sprite();
         var _loc6_:Scale9Image = MaterialManager.getIns().getScale9Image("tips_background");
         _loc6_.width = 330;
         _loc6_.height = 160;
         _loc9_.addChild(_loc6_);
         var _loc12_:PetBadgeVo = Unify.vo(curBadge,"PetBadge");
         if(_loc12_)
         {
            _loc5_ = DateModelManager.getIns().getDateFormat(_loc12_.underTime,0,2);
            _loc4_ = 15;
            _loc3_ = 15;
            _loc2_ = TextManager.createTextField(_loc4_,_loc3_,100,20,"left",16);
            _loc3_ += 20;
            _loc10_ = TextManager.createTextField(_loc4_,_loc3_,100,20,"left",16);
            _loc3_ += 20;
            _loc11_ = TextManager.createTextField(_loc4_ + 60,_loc3_,100,20,"left",16);
            _loc3_ += 90;
            _loc7_ = TextManager.createTextField(_loc4_,_loc3_,100,20,"left",16);
            _loc3_ += 20;
            _loc8_ = TextManager.createTextField(_loc4_,_loc3_,100,20,"left",16);
            _loc9_.addChild(_loc2_);
            _loc9_.addChild(_loc10_);
            _loc9_.addChild(_loc11_);
            _loc9_.addChild(_loc7_);
            _loc9_.addChild(_loc8_);
            _loc2_.text = "徽章： " + _loc12_.name;
            _loc10_.text = "属性：";
            _loc11_.text = _loc12_.describe1 + "\n" + _loc12_.describe2;
            _loc7_.text = "有效期： " + _loc5_;
            param1 ? (_loc8_.text = "点击可更换徽章") : null;
            _loc6_.height = _loc3_ + 35;
         }
         else
         {
            _loc6_.width = 180;
            _loc6_.height = 55;
            _loc8_ = TextManager.createTextField(15,15,100,20,"left",16);
            _loc8_.text = Unify.tip(894);
            _loc9_.addChild(_loc8_);
         }
         return _loc9_;
      }
      
      public function removeData() : void
      {
         areaData = {};
         finalData = {};
         rankData = {};
         guessData = [];
      }
      
      public function removeDataPetBadge() : void
      {
         petBadge = {};
      }
      
      public function get isApplyTime() : Boolean
      {
         var _loc1_:String = null;
         var _loc3_:String = null;
         var _loc2_:ToolTopIconVo = Unify.vo(79,"ToolTopIcon");
         if(helpVo && _loc2_.showType == 1)
         {
            _loc1_ = helpVo["resultTime_group" + helpVo.group];
            _loc3_ = helpVo["jingcaiTime_group" + helpVo.group];
            SimpleTextLog.getIns().log("helpVo.group: " + helpVo.group);
            SimpleTextLog.getIns().log("start: " + _loc1_);
            SimpleTextLog.getIns().log("end: " + _loc3_);
            if(!_loc3_)
            {
               _loc3_ = helpVo["stopTime_group" + helpVo.group];
            }
            return DateModelManager.getIns().isTimeWithin(_loc1_,_loc3_);
         }
         return false;
      }
   }
}

