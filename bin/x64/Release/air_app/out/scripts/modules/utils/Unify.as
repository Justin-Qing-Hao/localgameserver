package modules.utils
{
   import com.ywxgame.models.vo.ConsumeVo;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.greensock.TweenMax;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.frame.ApplicationFacade;
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.LocalDataManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.SeverStoreManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.utils.StringFilter;
   import controllers.ClickRoleHead;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.external.ExternalInterface;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.net.FileReference;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.CommandModelManager;
   import models.managers.DateModelManager;
   import models.managers.PlatformManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RoleIconVo;
   import models.vo.module.ShopVo;
   import models.vo.pet.PetElfAttVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.abc.AttrManager;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.prop.ItemType;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   import org.moon.basic.BasicUI;
   import org.moon.sun.McTabBar;
   import org.puremvc.as3.interfaces.IMediator;
   import platforms.PlatformModelManager;
   import viewers.component.ManDisplay;
   
   public class Unify
   {
      public static function deepClone(data:Object) : Object
      {
         return JSON.parse(JSON.stringify(data));
      }
      
      public static function getConsumeVo(id:Number, count:Number) : ConsumeVo
      {
         return ConsumeManager.getIns().getConsumeVoById(id,count);
      }

      public static function updateStrongLucky(data:Object) : void
      {
         if(data.strongLuck) Object(player)["strongLuck"] = data.strongLuck;
      }

      private static var _showTime:Number;
      
      private static var seed:Number = 1;
      
      public function Unify()
      {
         super();
      }
      
      public static function sellPrice(param1:Number, param2:String = "backpack") : Number
      {
         if(param2 == "backpack")
         {
            return CommonConfig.sellDiscount * param1;
         }
         if(param2 == "body")
         {
            return CommonConfig.sellDiscount * param1;
         }
         return param1;
      }
      
      public static function getMoney(param1:Number) : String
      {
         if(param1.toString().length >= 10)
         {
            return int(param1 / 100000000) + "亿";
         }
         if(param1.toString().length >= 6)
         {
            return int(param1 / 10000) + "万";
         }
         return param1.toString();
      }
      
      public static function getRoleIdChange(param1:int) : int
      {
         return int(2000 + int(String(param1).substr(3)));
      }
      
      public static function getColor16ByNumber(param1:Number, param2:String = "0X") : String
      {
         return param2 + param1.toString(16);
      }
      
      public static function colorChange(param1:String) : Number
      {
         var _loc2_:String = "0X" + param1.split("#")[1];
         return Number(_loc2_);
      }
      
      public static function getRoleNameByIdNum(param1:int, param2:int = 3) : String
      {
         param1 = 2000 + getRoleFrame(param1);
         var _loc3_:RoleIconVo = ItemVoManager.getIns().getConfigVoById(param1,"RoleIcon") as RoleIconVo;
         if(param2 == 3)
         {
            return _loc3_.fullName;
         }
         return _loc3_.simpleName;
      }
      
      public static function getRoleName(param1:int, param2:int = -1) : String
      {
         var _loc3_:String = "";
         if(param2 == -1)
         {
            return getRoleNameByIdNum(param1);
         }
         return getRoleNameByIdNum(param1,2) + "/" + getRoleNameByIdNum(param2,2);
      }
      
      public static function getRoleFrame(param1:int) : int
      {
         return int(String(param1).substr(3,1));
      }
      
      public static function getLJName(param1:String) : String
      {
         return "【" + param1 + "】";
      }
      
      public static function openWebByUrl(param1:String) : void
      {
         if(PlatformModelManager.air)
         {
            PlatformModelManager.openUrl(param1);
            return;
         }
         navigateToURL(new URLRequest(param1),"_blank");
      }
      
      public static function copyString(param1:String, param2:String = "复制成功", param3:int = 0) : void
      {
         System.setClipboard(param1);
         if(param3 != -1)
         {
            if(param3 > 0)
            {
               param2 = ItemVoManager.getIns().getTipsContentById(param3);
            }
            CreateComponent.createAutoWarnBar(param2);
         }
      }
      
      public static function checkBagItemIsEnoughs(param1:String, param2:String) : Boolean
      {
         var _loc7_:int = 0;
         var _loc4_:Array = param1.split(";");
         var _loc6_:Array = param2.split(";");
         var _loc5_:int = 0;
         var _loc3_:int = int(_loc4_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            if(checkBagItemIsEnough(_loc4_[_loc7_],_loc6_[_loc7_]))
            {
               _loc5_++;
            }
            _loc7_++;
         }
         return _loc5_ == _loc3_;
      }
      
      public static function checkBagItemIsEnough(param1:Number, param2:Number) : Boolean
      {
         return BagModelManager.getIns().getUseItemNumById(param1) >= param2;
      }
      
      public static function itemIsEnough(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:Boolean = checkBagItemIsEnough(param1,param2);
         if(!_loc3_)
         {
            alert(0,"道具不足");
         }
         return _loc3_;
      }
      
      public static function getPartArray(param1:int, param2:int, param3:Array) : Array
      {
         var _loc5_:int = param1 * param2;
         var _loc6_:int = _loc5_ + param2;
         _loc6_ = _loc6_ > param3.length ? param3.length : _loc6_;
         return param3.slice(_loc5_,_loc6_);
      }
      
      public static function getSameArray(param1:Array) : Object
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc5_:Object = {};
         var _loc3_:String = param1.join(";");
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc2_ = _loc3_.split(_loc4_).length - 1;
            if(!_loc5_.hasOwnProperty(_loc4_))
            {
               _loc5_[_loc4_] = _loc2_;
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public static function arraySortByParam(param1:Array, param2:String, param3:Boolean = false) : void
      {
         param1.sortOn(param2,16);
         if(param3)
         {
            param1.reverse();
         }
      }
      
      public static function arraySortByParams(param1:Array, param2:Array, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_.push(16);
            _loc5_++;
         }
         param1.sortOn(param2,_loc4_);
         if(param3)
         {
            param1.reverse();
         }
      }
      
      public static function get playerLevel() : Number
      {
         return UserModelManager.getIns().getMaxPlayerLevel();
      }
      
      public static function get playerPower() : Number
      {
         return FightPowerManager.getIns().bestHeightFight;
      }
      
      public static function get createTime() : Number
      {
         return RecordUserManager.getIns().createTime;
      }
      
      public static function get createRecordTime() : Number
      {
         return RecordUserManager.getIns().currentRecordVo.createTime;
      }
      
      public static function get ticket() : Number
      {
         return player.pointTicket;
      }
      
      public static function get yuanbao() : Number
      {
         return player.yuanbao;
      }
      
      public static function get spirit() : Number
      {
         return player.spirit;
      }
      
      public static function get energy() : Number
      {
         return player.energy;
      }
      
      public static function get sweepEnergy() : Number
      {
         return player.sweepEnergy;
      }
      
      public static function get arenaMoney() : Number
      {
         return player.arenaMoney;
      }
      
      public static function get petArenaMoney() : Number
      {
         return player.petArenaMoney;
      }
      
      public static function get petBtlM() : Number
      {
         return player.petBtlM;
      }
      
      public static function get fairyMoney() : Number
      {
         return player.fairyMoney;
      }
      
      public static function get rechargeMoney() : Number
      {
         return player.rechargeMoney;
      }
      
      public static function get rechargeMoney2() : Number
      {
         return player.rechargeMoney2;
      }
      
      public static function get totalRechargeMoney() : Number
      {
         return player.totalRechargeMoney;
      }
      
      public static function get yuanxiaoMoney() : Number
      {
         return player.yuanxiaoMoney;
      }
      
      public static function get workersMoney() : Number
      {
         return player.workersMoney;
      }
      
      public static function get teacherMoney() : Number
      {
         return player.teacherMoney;
      }
      
      public static function get studentMoney() : Number
      {
         return player.studentMoney;
      }
      
      public static function get trialStone() : Number
      {
         return player.trialStone;
      }
      
      public static function get unionMoney() : Number
      {
         return UnionManager.getIns().unionMoney;
      }
      
      public static function get dailyTaskMoney() : Number
      {
         return DailyTaskManager.getIns().dailyTaskMoney;
      }
      
      public static function get jingshu() : Number
      {
         return player.jingshu;
      }
      
      public static function get petLeitaiPoint() : Number
      {
         return player.petLeitaiPoint;
      }
      
      public static function get petJingcaiPoint() : Number
      {
         return player.petJingcaiPoint;
      }
      
      public static function get lingyu() : Number
      {
         return player.lingyu;
      }
      
      public static function get ticketNum() : String
      {
         return "点券：" + ticket;
      }
      
      public static function get hasP2() : Boolean
      {
         return UserModelManager.getIns().playerUserVo2 != null;
      }
      
      public static function get u1() : UserVO
      {
         return UserModelManager.getIns().playerUserVo1;
      }
      
      public static function get u2() : UserVO
      {
         return UserModelManager.getIns().playerUserVo2;
      }
      
      public static function get player() : PlayerInfoVO
      {
         return UserModelManager.getIns().getCurretPlayerInfo();
      }
      
      public static function get recordUser() : RecordUserManager
      {
         return RecordUserManager.getIns();
      }
      
      public static function getUseName(param1:int = 6) : String
      {
         var _loc2_:String = RecordUserManager.getIns().useName;
         if(param1 == -1)
         {
            return _loc2_;
         }
         return getSimpleString(_loc2_,param1);
      }
      
      public static function roleLevel(param1:int) : Boolean
      {
         return UserModelManager.getIns().playerUserVo1.level >= param1;
      }
      
      public static function get defaultName() : String
      {
         return "紫恩";
      }
      
      public static function getJsonByString(param1:String) : Object
      {
         if(param1 == null || param1 == "" || param1 == "-1")
         {
            return null;
         }
         return JSON.parse(param1);
      }
      
      public static function getDividePercent(param1:Number, param2:int = 100) : String
      {
         var _loc3_:int = Math.round(param1 / param2);
         _loc3_ = _loc3_ > 100 ? 100 : _loc3_;
         return _loc3_ + "%";
      }
      
      public static function getNameAndMoney(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         switch(param1)
         {
            case 1:
               return "点券：" + Unify.ticket;
            case 2:
               return "灵魂：" + Unify.ticket;
            default:
               _loc3_ = ItemVoManager.getIns().getPropName(param1);
               _loc2_ = BagModelManager.getIns().getUseItemNumById(param1);
               return _loc3_ + "：" + _loc2_;
         }
      }
      
      public static function checkTicket(param1:int) : Boolean
      {
         var _loc2_:Boolean = ticket >= param1;
         if(_loc2_ == false)
         {
            CreateComponent.createAutoWarnBar("点券不足");
         }
         return _loc2_;
      }
      
      public static function checkSpirit(param1:int) : Boolean
      {
         var _loc2_:Boolean = spirit >= param1;
         if(_loc2_ == false)
         {
            CreateComponent.createAutoWarnBar("灵魂不足");
         }
         return _loc2_;
      }
      
      public static function isEnough(param1:String, param2:int) : Boolean
      {
         switch(param1)
         {
            case "ticket":
               return checkTicket(param2);
            case "spirit":
               return checkSpirit(param2);
            default:
               return false;
         }
      }
      
      public static function getMoneyName(param1:String, param2:Boolean = true) : String
      {
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:String = param2 ? "：" : "";
         var _loc5_:Array = ItemType.moneyData;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc7_];
            if(param1 == _loc4_.type)
            {
               _loc6_ = _loc4_.name;
               break;
            }
            _loc7_++;
         }
         return _loc6_ + _loc3_;
      }
      
      public static function getLevelFormat(param1:int) : String
      {
         return "Lv." + param1;
      }
      
      public static function getSimpleString(param1:String, param2:int = 6, param3:String = "...", param4:Boolean = true, param5:Boolean = false) : String
      {
         var _loc6_:Array = null;
         var _loc7_:String = null;
         if(param4)
         {
            param1 = StringFilter.filterChatContent(param1);
         }
         if(param5 == false)
         {
            _loc6_ = param1.match(/\d+/);
            if(_loc6_ != null)
            {
               _loc7_ = _loc6_[0];
               param2 += Math.ceil(_loc7_.length / 2);
            }
            if(Number(param1) > 0)
            {
               param2 = 12;
            }
         }
         return param1.length > param2 ? param1.substr(0,param2) + param3 : param1;
      }
      
      public static function getArraySelyConcat(param1:Array, param2:int = 5) : Array
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            param1 = param1.concat(param1);
            _loc3_++;
         }
         return param1;
      }
      
      public static function getArrayByStringAndLabels(param1:String, param2:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_.push(param1.split(param2[_loc4_])[0]);
            param1 = param1.split(param2[_loc4_])[1];
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getRandomArrayByArray(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = param1;
         var _loc6_:Array = [];
         _loc5_ = 0;
         _loc2_ = int(_loc4_.length);
         while(_loc5_ < _loc2_)
         {
            _loc3_ = Math.floor(Math.random() * _loc4_.length);
            _loc6_[_loc5_] = _loc4_[_loc3_];
            _loc4_.splice(_loc3_,1);
            _loc5_++;
         }
         return _loc6_;
      }
      
      public static function getExtractArrayByName(param1:Array, param2:String, param3:*) : Array
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:Array = param1;
         var _loc8_:Array = [];
         _loc7_ = 0;
         _loc5_ = int(_loc6_.length);
         while(_loc7_ < _loc5_)
         {
            _loc4_ = _loc6_[_loc7_];
            if(_loc4_[param2] != param3)
            {
               _loc8_.push(_loc4_);
            }
            _loc7_++;
         }
         return _loc8_;
      }
      
      public static function LetterChange(param1:String, param2:int) : String
      {
         var _loc3_:String = null;
         if(param2 == 0)
         {
            _loc3_ = param1.toLowerCase();
         }
         else
         {
            _loc3_ = param1.toUpperCase();
         }
         return _loc3_;
      }
      
      public static function displayRank(param1:Array, param2:int = 1, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 0, param7:int = 1) : void
      {
         var _loc8_:DisplayObject = null;
         var _loc9_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc8_ = param1[_loc9_];
            _loc8_.x = param5 + int(_loc9_ % param2) * (_loc8_.width + param3) * param7;
            _loc8_.y = param6 + int(_loc9_ / param2) * (_loc8_.height + param4) * param7;
            _loc9_++;
         }
      }
      
      public static function displayRankY(param1:Array, param2:Number) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         var _loc3_:Number = 10;
         var _loc7_:Number = 40;
         var _loc8_:Number = 0;
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc5_ = param1[_loc9_];
            _loc8_ += _loc5_.sizeHeight;
            _loc9_++;
         }
         if(_loc8_ > 0)
         {
            _loc4_ = param2 - _loc8_;
            _loc6_ = param1.length - 1;
            _loc3_ = _loc4_ / _loc6_;
         }
         _loc7_ = 0;
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc5_ = param1[_loc9_];
            _loc5_.x = 26;
            TweenMax.to(_loc5_,0.3,{"y":_loc7_});
            _loc7_ += _loc5_.sizeHeight + _loc3_;
            _loc9_++;
         }
      }
      
      public static function round(param1:*) : int
      {
         return Math.round(Number(param1));
      }
      
      public static function getRemainTime(param1:Number) : Number
      {
         var _loc2_:Number = param1 - GameData.serverTime;
         return _loc2_ > 0 ? _loc2_ : 0;
      }
      
      public static function get isBattle() : Boolean
      {
         return GameData.playerIsInTown == false;
      }
      
      public static function getClassByName(param1:String) : Class
      {
         return getDefinitionByName(param1) as Class;
      }
      
      public static function goTopUp() : void
      {
         PlatformManager.getIns().goTopUp();
      }
      
      public static function checkOpen(param1:Object, param2:Array) : Boolean
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = int(param2.length);
         var _loc3_:int = 0;
         if(param1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = param2[_loc6_];
               if(_loc4_ == "level")
               {
                  if(ClickRoleHead.userVo.level >= param1.level)
                  {
                     _loc3_++;
                  }
               }
               else if(_loc4_ == "levelMax")
               {
                  if(ClickRoleHead.userVo.level < param1.levelMax)
                  {
                     _loc3_++;
                  }
               }
               else if(_loc4_ == "dungeonId")
               {
                  if(param1.dungeonId == -1)
                  {
                     _loc3_++;
                  }
                  else if(ItemVoManager.getIns().isPassLevel(param1.dungeonId))
                  {
                     _loc3_++;
                  }
               }
               else if(_loc4_ == "taskId")
               {
                  if(param1.taskId == -1)
                  {
                     _loc3_++;
                  }
                  else if(TaskManager.getIns().taskIsCompleteById(param1.taskId))
                  {
                     _loc3_++;
                  }
               }
               else if(_loc4_ == "showPreTaskId")
               {
                  if(param1.showPreTaskId == -1)
                  {
                     _loc3_++;
                  }
                  else if(TaskManager.getIns().taskIsCompleteById(param1.showPreTaskId))
                  {
                     _loc3_++;
                  }
               }
               else if(_loc4_ == "hideAfterDungeonId")
               {
                  _loc3_++;
                  if(param1.hideAfterDungeonId > 0)
                  {
                     if(ItemVoManager.getIns().isPassLevel(param1.hideAfterDungeonId))
                     {
                        return false;
                     }
                     if(param1.name === "newPlayerBuff")
                     {
                        if(GiftBagManager.getIns().hasGiftById(CommonConfig.tongtianBuffGiftId))
                        {
                           return false;
                        }
                     }
                  }
               }
               if(_loc4_ == "roleConditions")
               {
                  if(Unify.checkRole(param1.roleConditions))
                  {
                     _loc3_++;
                  }
               }
               _loc6_++;
            }
            if(_loc3_ == _loc5_)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function checkRole(param1:int, param2:UserVO = null) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 == 0)
         {
            return true;
         }
         if(param2)
         {
            _loc3_ = param2.charId;
            _loc4_ = int(String(_loc3_).substr(3,1));
            if(param1 == _loc4_)
            {
               return true;
            }
            return false;
         }
         _loc3_ = UserModelManager.getIns().playerUserVo1.charId;
         _loc4_ = int(String(_loc3_).substr(3,1));
         if(param1 == _loc4_)
         {
            return true;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo2.charId;
            _loc4_ = int(String(_loc3_).substr(3,1));
            if(param1 == _loc4_)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function isPassLevel(param1:int) : Boolean
      {
         return ItemVoManager.getIns().isPassLevel(param1);
      }
      
      public static function get noName() : String
      {
         return "昵称未同步";
      }
      
      public static function get userName() : String
      {
         return RecordUserManager.getIns().useName;
      }
      
      public static function showTestVersion(param1:Sprite, param2:uint = 16777215, param3:int = 880, param4:int = 564) : void
      {
         var _loc5_:TextField = TextManager.createTextField(param3,param4,1,1,"center",18,param2);
         _loc5_.text = "测试版本";
         param1.addChild(_loc5_);
      }
      
      public static function getItemIdByType(param1:String, param2:String) : Array
      {
         var _loc8_:int = 0;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:Number = NaN;
         var _loc9_:Array = [];
         var _loc7_:Array = param1.split(";");
         var _loc6_:Array = param2.split(";");
         if(_loc6_.length > 1)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc4_ = _loc7_[_loc8_];
               if(_loc4_ == "coin")
               {
                  _loc5_ = _loc6_[_loc8_];
                  _loc3_ = ItemVoManager.getIns().getPropIdByCoinType(_loc5_);
                  param2 = param2.replace(_loc5_,_loc3_);
               }
               _loc8_++;
            }
         }
         return getItemIdByString(param2);
      }
      
      public static function getItemIdByString(param1:String) : Array
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = param1.split(";");
         var _loc7_:Array = [];
         if(_loc4_.length > 1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc6_];
               _loc3_ = _loc2_.split(",");
               if(_loc3_.length > 1)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length)
                  {
                     _loc7_.push(_loc3_[_loc5_]);
                     _loc5_++;
                  }
               }
               else
               {
                  _loc7_.push(_loc2_);
               }
               _loc6_++;
            }
         }
         else
         {
            _loc7_ = param1.split(",");
         }
         return _loc7_;
      }
      
      public static function getArrayByString(param1:String) : Array
      {
         param1 = param1.replace(/\;/g,",");
         return param1.split(",");
      }
      
      public static function getReplaces(param1:String, param2:Array, param3:String = "num") : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            param1 = param1.replace(param3,_loc4_);
            _loc5_++;
         }
         return param1;
      }
      
      public static function checkBagItemCount(param1:String, param2:int) : Boolean
      {
         var _loc3_:int = 1;
         if(param1 == "item common")
         {
            _loc3_ = 407;
         }
         if(BagModelManager.getIns().getBagEmpty(param1) < param2)
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipReplace(_loc3_,param2));
            return false;
         }
         return true;
      }
      
      public static function getArrayValueByCount(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_ += int(param1[_loc4_]);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function show(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               rest[0][_loc2_].visible = true;
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               rest[_loc2_].visible = true;
               _loc2_++;
            }
         }
      }
      
      public static function hide(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               rest[0][_loc2_].visible = false;
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               rest[_loc2_].visible = false;
               _loc2_++;
            }
         }
      }
      
      public static function gotoAndStop(param1:Array, param2:int = 1) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_].gotoAndStop(param2);
            _loc3_++;
         }
      }
      
      public static function hideShowNum(param1:Array, param2:Boolean, param3:int = -1) : void
      {
         var _loc4_:int = 0;
         param3 = param3 > 0 ? param3 : param1.length;
         _loc4_ = 0;
         while(_loc4_ < param3)
         {
            param1[_loc4_].visible = param2;
            _loc4_++;
         }
      }
      
      public static function updateData(param1:Array, param2:Object) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_].updateData(param2);
            _loc3_++;
         }
      }
      
      public static function updateItem(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               IUpdate(rest[0][_loc2_]).updateItem();
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               IUpdate(rest[_loc2_]).updateItem();
               _loc2_++;
            }
         }
      }
      
      public static function clearData(... rest) : void
      {
         var _loc2_:int = 0;
         if(rest[0] is Array)
         {
            _loc2_ = 0;
            while(_loc2_ < rest[0].length)
            {
               IClear(rest[0][_loc2_]).clearData();
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               IClear(rest[_loc2_]).clearData();
               _loc2_++;
            }
         }
      }
      
      public static function showTime(param1:int, param2:String = "") : void
      {
         var _loc3_:Number = NaN;
         if(param1 == 0)
         {
            _showTime = getTimer();
         }
         else
         {
            _loc3_ = getTimer();
         }
      }
      
      public static function perItem(param1:*, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc5_ = _loc4_.split(",");
            if(param2 >= int(_loc5_[0]))
            {
               _loc3_ = int(_loc5_[1]);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function hasVo(param1:*, param2:String = null) : Boolean
      {
         return ItemVoManager.getIns().hasConfigVoById(param1,param2);
      }
      
      public static function vo(param1:*, param2:String = null, param3:Boolean = false) : *
      {
         return ItemVoManager.getIns().getConfigVoById(param1,param2,param3);
      }
      
      public static function vos(param1:*, param2:Boolean = true) : Array
      {
         return ItemVoManager.getIns().getConfigVosByKey(param1,param2);
      }
      
      public static function vosByArray(param1:Array, param2:String = null, param3:Boolean = false) : *
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = int(param1[_loc6_]);
            _loc5_.push(ItemVoManager.getIns().getConfigVoById(_loc4_,param2,param3));
            _loc6_++;
         }
         return _loc5_;
      }
      
      public static function tip(param1:int, param2:* = null, param3:Array = null) : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = "";
         if(param2 == null)
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else if(param2 is String || param2 is Number)
         {
            _loc4_ = ItemVoManager.getIns().getTipReplace(param1,param2);
         }
         else
         {
            _loc4_ = ItemVoManager.getIns().getTipReplaces(param1,param2);
         }
         if(param3 != null)
         {
            _loc5_ = 0;
            while(_loc5_ < param3.length)
            {
               _loc4_ = _loc4_.replace(param3[_loc5_],param2[_loc5_]);
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public static function replaces(param1:String, param2:Array, param3:String = "num") : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            param1 = param1.replace(param3,_loc4_);
            _loc5_++;
         }
         return param1;
      }
      
      public static function objLength(param1:Object) : int
      {
         var _loc2_:int = 0;
         for(var _loc3_:String in param1)
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public static function getIdValue(param1:Number, param2:Number) : String
      {
         return Math.min(param1,param2) + "_" + Math.max(param1,param2);
      }
      
      public static function sendNotification(param1:String, param2:Object = null, param3:String = null) : void
      {
         facade.sendNotification(param1,param2,param3);
      }
      
      public static function get facade() : ApplicationFacade
      {
         return ApplicationFacade.getInstance();
      }
      
      public static function sendMessage(param1:String, param2:Function, param3:Object = null) : void
      {
         var _loc4_:RequestProxy = new RequestProxy();
         _loc4_.sendMessage(param1,param2,param3);
      }
      
      public static function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         var _loc4_:RequestProxy = new RequestProxy();
         _loc4_.openModule(param1,param2,param3);
      }
      
      public static function deleteSpacing(param1:String) : String
      {
         return param1.replace(/([ 　]{1})/g,"");
      }
      
      public static function writeTextField(param1:TextField, param2:String) : void
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         param1.text = "";
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc3_ = param2.substr(_loc6_,1);
            if(_loc3_ == "}")
            {
               param1.appendText("\n");
               _loc4_ -= 2;
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  param1.appendText(" ");
                  _loc5_++;
               }
            }
            param1.appendText(_loc3_);
            if(_loc3_ == ",")
            {
               param1.appendText("\n");
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  param1.appendText(" ");
                  _loc5_++;
               }
            }
            if(_loc3_ == "{")
            {
               param1.appendText("\n");
               _loc4_ += 2;
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  param1.appendText(" ");
                  _loc5_++;
               }
            }
            _loc6_++;
         }
      }
      
      public static function saveData(param1:String) : void
      {
         var _loc3_:TextField = new TextField();
         _loc3_.width = _loc3_.height = 800;
         _loc3_.multiline = true;
         Unify.writeTextField(_loc3_,param1);
         var _loc2_:FileReference = new FileReference();
         _loc2_.save(_loc3_.text,"data.json");
      }
      
      public static function readData(param1:Function) : void
      {
         var callBack:Function = param1;
         var selected:* = function(param1:Event):void
         {
            file.load();
            file.addEventListener("complete",onLoaded);
         };
         var onLoaded:* = function(param1:Event):void
         {
            var _loc3_:ByteArray = ByteArray(param1.target.data);
            var _loc2_:String = _loc3_.readMultiByte(_loc3_.bytesAvailable,"utf-8");
            if(Boolean(callBack))
            {
               callBack(_loc2_);
            }
         };
         var file:FileReference = new FileReference();
         file.browse();
         file.addEventListener("select",selected);
      }
      
      public static function log(... rest) : void
      {
         try
         {
            ExternalInterface.call("console.log",rest);
         }
         catch(errObject:Error)
         {
            trace(rest);
         }
      }
      
      public static function callJs(param1:String, param2:*) : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call(param1,param2);
         }
      }
      
      public static function refreshGame(param1:Number = 3) : void
      {
         var downTime:Number = param1;
         CreateComponent.createAutoWarnBar(downTime + "秒后刷自动刷游戏");
         setTimeout(function():void
         {
            ExternalInterface.call("location.reload");
         },downTime * 1000);
      }
      
      public static function setRandomSeed(param1:Number) : void
      {
         Unify.seed = param1;
      }
      
      public static function getRandomBySeed() : Number
      {
         Unify.seed = (Unify.seed * 16807 + 0) % 2147483647;
         return Unify.seed / 2147483647;
      }
      
      public static function getBagEmptyTips(param1:String) : String
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = param1.split(";");
         var _loc3_:String = "";
         var _loc6_:Array = [];
         var _loc5_:BagModelManager = BagModelManager.getIns();
         _loc7_ = 0;
         for(; _loc7_ < _loc4_.length; _loc7_++)
         {
            _loc2_ = int(_loc4_[_loc7_]);
            if(_loc2_ <= 0)
            {
               continue;
            }
            switch(_loc7_)
            {
               case 0:
                  if(_loc5_.equips.hasEmptyNum < _loc2_)
                  {
                     _loc6_.push("装备",_loc2_);
                  }
                  break;
               case 1:
                  if(_loc5_.commonItems.hasEmptyNum < _loc2_)
                  {
                     _loc6_.push("材料",_loc2_);
                  }
                  break;
               case 2:
                  if(_loc5_.useItems.hasEmptyNum < _loc2_)
                  {
                     _loc6_.push("消耗品",_loc2_);
                  }
                  break;
               case 3:
                  if(_loc5_.fashions.hasEmptyNum < _loc2_)
                  {
                     _loc6_.push("时装",_loc2_);
                  }
            }
         }
         if(_loc6_.length > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipReplaces(583,_loc6_);
         }
         return _loc3_;
      }
      
      public static function createStageSide(param1:Stage) : void
      {
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.beginFill(0);
         _loc2_.graphics.drawRect(-500,-500,2500,2500);
         _loc2_.graphics.drawRect(0,0,param1.stageWidth,param1.stageHeight);
         param1.addChild(_loc2_);
      }
      
      public static function uidIsMySelf(param1:Number) : Boolean
      {
         return param1 == GameData.uid;
      }
      
      public static function criticism(param1:Object) : void
      {
         if(param1.criticism)
         {
            if(param1.criticism.like == null)
            {
               param1.criticism["like"] = 0;
            }
            if(param1.criticism.hate == null)
            {
               param1.criticism["hate"] = 0;
            }
         }
      }
      
      public static function sendUrlRequest(param1:String, param2:URLVariables, param3:Function = null, param4:String = "GET") : void
      {
         var urlLoader:URLLoader;
         var url:String = param1;
         var urlVar:URLVariables = param2;
         var callBack:Function = param3;
         var method:String = param4;
         var onError:* = function(param1:Event):void
         {
            Unify.log("接口出错:" + param1);
         };
         var onComplete:* = function(param1:Event):void
         {
            if(Boolean(callBack))
            {
               callBack(param1);
            }
         };
         var request:URLRequest = new URLRequest(url);
         request.method = method;
         request.data = urlVar;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
         urlLoader.addEventListener("securityError",onError);
         urlLoader.addEventListener("complete",onComplete);
      }
      
      public static function saveLogToSever(param1:Object) : void
      {
         var urlLoader:URLLoader;
         var data:Object = param1;
         var onError:* = function(param1:Event):void
         {
            trace("保存本地log到服务器,出错");
         };
         var onSecurityError:* = function(param1:SecurityErrorEvent):void
         {
            trace("保存本地log到服务器,出错");
         };
         var url:String = "http://g236.zm5.3304399.net";
         var request:URLRequest = new URLRequest(url);
         var urlV:URLVariables = new URLVariables();
         urlV.data = JSON.stringify(data);
         request.method = "POST";
         request.data = urlV;
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onError);
         urlLoader.addEventListener("securityError",onSecurityError);
      }
      
      public static function getPass(param1:Number, param2:Number, param3:int = 2) : String
      {
         return param1 == 0 ? "0.00%" : (param1 / param2 * 100).toFixed(param3) + "%";
      }
      
      public static function toFixed(param1:Number, param2:int = 1) : Number
      {
         return Number(param1.toFixed(param2));
      }
      
      public static function getBracket(param1:*) : String
      {
         return "（" + param1 + "）";
      }
      
      public static function removeChildByArray(param1:Array) : void
      {
         for each(var _loc2_:DisplayObject in param1)
         {
            if(_loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
         }
      }
      
      public static function addGlowFilter(param1:DisplayObject, param2:uint = 16776960) : void
      {
         param1.filters = [new GlowFilter(param2,1,6,6,5)];
      }
      
      public static function getOpenTimeId(param1:int) : int
      {
         return int(param1 + DateModelManager.getIns().week);
      }
      
      public static function get redSprite() : Sprite
      {
         var _loc1_:Sprite = BasicUI.getLittleRed();
         _loc1_.x = _loc1_.y = 9;
         return _loc1_;
      }
      
      public static function get redSprite2() : Sprite
      {
         var _loc3_:Sprite = BasicUI.getCircle(8,3277313);
         var _loc4_:Sprite = BasicUI.getCircle(7,16769505);
         var _loc2_:Sprite = BasicUI.getCircle(5,16397875);
         var _loc1_:Sprite = BasicUI.getCircle(2,16770790,-3,-3);
         _loc3_.addChild(_loc4_);
         _loc3_.addChild(_loc2_);
         _loc3_.addChild(_loc1_);
         _loc3_.x = _loc3_.y = 9;
         return _loc3_;
      }
      
      public static function todayIsLogin(param1:Number) : Boolean
      {
         var _loc2_:Date = DateModelManager.getIns().getDateByTime(param1);
         var _loc4_:Date = DateModelManager.getIns().getServeDate();
         var _loc5_:String = _loc2_.fullYear + "" + _loc2_.month + "" + _loc2_.date;
         var _loc3_:String = _loc4_.fullYear + "" + _loc4_.month + "" + _loc4_.date;
         return _loc5_ == _loc3_;
      }
      
      public static function getConfigIds(param1:String) : Array
      {
         var _loc9_:int = 0;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = param1.split(";");
         var _loc4_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc3_ = _loc8_[_loc9_];
            if(isNaN(Number(_loc3_)))
            {
               _loc6_ = _loc3_.split("-");
               _loc2_ = int(_loc6_[0]);
               _loc5_ = int(_loc6_[1]);
               _loc7_ = _loc2_;
               while(_loc7_ <= _loc5_)
               {
                  _loc4_.push(_loc7_);
                  _loc7_++;
               }
            }
            else
            {
               _loc4_.push(Number(_loc3_));
            }
            _loc9_++;
         }
         return _loc4_;
      }
      
      public static function findRangeIndex(param1:String, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length - 1)
         {
            if(param2 < _loc3_[_loc4_] && param2 >= _loc3_[_loc4_ + 1])
            {
               return _loc4_;
            }
            _loc4_++;
         }
         if(param2 >= _loc3_[0])
         {
            return 0;
         }
         if(param2 < _loc3_[_loc3_.length - 1])
         {
            return _loc3_.length - 2;
         }
         return -1;
      }
      
      public static function spriteToBitmap(param1:Sprite) : Bitmap
      {
         var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,0);
         return new Bitmap(_loc2_,"auto",true);
      }
      
      public static function get isTime() : Boolean
      {
         var _loc1_:Date = new Date();
         return false;
      }
      
      public static function get isOpen() : Boolean
      {
         if(Unify.isTime)
         {
            CreateComponent.createAutoWarnBar("暂停一日");
            return false;
         }
         return true;
      }
      
      public static function imageGray(param1:DisplayObject) : void
      {
         if(Unify.isTime)
         {
            Unify.imageIsGray(param1,true);
         }
      }
      
      public static function noShow(param1:DisplayObject) : void
      {
         if(Unify.isTime)
         {
            param1.alpha = 0;
            param1.visible = false;
            param1.y = 1000;
         }
      }
      
      public static function get rid() : String
      {
         return RecordUserManager.getIns().currentRecordVo._id;
      }
      
      public static function nameAddRid(param1:String) : String
      {
         return param1 + Unify.rid;
      }
      
      public static function get pvpCharId() : int
      {
         var _loc1_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc2_:int = SeverStoreManager.getIns().getTeamSelect();
         if(_loc2_ == 2)
         {
            _loc1_ = UserModelManager.getIns().playerUserVo2.charId;
         }
         return _loc1_;
      }
      
      public static function getIdByCharId(param1:*) : int
      {
         return Number(String(param1).substr(3));
      }
      
      public static function imageIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ColorMatrixFilter = null;
         if(param2 == false)
         {
            param1.filters.length = 0;
            param1.filters = null;
         }
         else
         {
            _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc4_ = new ColorMatrixFilter(_loc3_);
            param1.filters = [_loc4_];
         }
      }
      
      public static function showInputType() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc1_.push("room.waitingRoomHandler.chat");
         _loc1_.push("league.leagueHandler.chat");
         _loc1_.push("scene.leagueHandler.changeLeagueName");
         _loc1_.push("scene.leagueHandler.leaveWord");
         _loc1_.push("league.leagueHandler.changeAnnouncement");
         _loc1_.push("scene.leagueHandler.createLeague");
         _loc1_.push("scene.leagueHandler.changeLeagueIntroduction");
         _loc1_.push("scene.apprenticeshipHandler.setManifesto");
         _loc1_.push("scene.apprenticeshipHandler.changeNotice");
         _loc1_.push("scene.apprenticeshipHandler.leaveWord");
         _loc1_.push("scene.petHandler.changeName");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            trace(_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      public static function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public static function objectToArray(param1:Object) : Array
      {
         var _loc2_:Array = [];
         for(var _loc3_:String in param1)
         {
            _loc2_.push(param1[_loc3_]);
         }
         return _loc2_;
      }
      
      public static function displayToBitmap(param1:ManDisplay) : Bitmap
      {
         var _loc10_:uint = 0;
         var _loc7_:uint = 0;
         var _loc17_:BitmapData = null;
         var _loc15_:Bitmap = null;
         var _loc3_:uint = 0;
         var _loc19_:int = 0;
         var _loc18_:int = 0;
         var _loc5_:Sprite = param1.gameObject;
         var _loc16_:Sprite = new Sprite();
         _loc16_.addChild(_loc5_);
         _loc5_.y = _loc5_.height;
         _loc5_.x = (_loc5_.width + 100) / 2;
         var _loc14_:BitmapData = new BitmapData(_loc16_.width + 100,_loc16_.height + 40,true,0);
         _loc14_.draw(_loc16_);
         var _loc12_:Number = _loc14_.width;
         var _loc13_:Number = _loc14_.height;
         var _loc6_:int = -1;
         var _loc8_:int = -1;
         var _loc2_:int = -1;
         var _loc4_:int = -1;
         _loc10_ = 0;
         while(_loc10_ < _loc12_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc13_)
            {
               if(_loc14_.getPixel32(_loc10_,_loc7_))
               {
                  if(_loc6_ == -1)
                  {
                     _loc6_ = int(_loc10_);
                  }
               }
               if(_loc14_.getPixel32(_loc7_,_loc10_))
               {
                  if(_loc8_ == -1)
                  {
                     _loc8_ = int(_loc10_);
                  }
               }
               _loc7_++;
            }
            _loc10_++;
         }
         _loc10_ = _loc12_;
         while(_loc10_ > 0)
         {
            _loc7_ = _loc13_;
            while(_loc7_ > 0)
            {
               if(_loc14_.getPixel32(_loc10_,_loc7_))
               {
                  if(_loc2_ == -1)
                  {
                     _loc2_ = int(_loc10_);
                  }
               }
               if(_loc14_.getPixel32(_loc7_,_loc10_))
               {
                  if(_loc4_ == -1)
                  {
                     _loc4_ = int(_loc10_);
                  }
               }
               _loc7_--;
            }
            _loc10_--;
         }
         var _loc11_:int = _loc2_ - _loc6_;
         var _loc9_:int = _loc4_ - _loc8_;
         if(_loc11_ > 0 && _loc9_ > 0)
         {
            _loc17_ = new BitmapData(_loc11_,_loc9_,true,0);
            _loc15_ = new Bitmap(_loc17_,"auto",true);
            _loc10_ = uint(_loc6_);
            while(_loc10_ < _loc2_)
            {
               _loc7_ = uint(_loc8_);
               while(_loc7_ < _loc4_)
               {
                  _loc3_ = _loc14_.getPixel32(_loc10_,_loc7_);
                  _loc19_ = _loc10_ - _loc6_;
                  _loc18_ = _loc7_ - _loc8_;
                  _loc15_.bitmapData.setPixel32(_loc19_,_loc18_,_loc3_);
                  _loc7_++;
               }
               _loc10_++;
            }
            return _loc15_;
         }
         Unify.alert(0,"再试一次");
         return new Bitmap();
      }
      
      public static function bagToArray(param1:BagVO) : Array
      {
         var _loc4_:ItemVo = null;
         var _loc3_:Array = [];
         var _loc2_:IIterator = param1.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc4_ = _loc2_.next() as ItemVo;
            _loc3_.push(_loc4_);
         }
         return _loc3_;
      }
      
      public static function itemVosSort(param1:Array) : void
      {
         var itemVos:Array = param1;
         itemVos.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:ItemVo, param2:ItemVo):int
            {
               var _loc3_:int = 0;
               var _loc4_:int = 0;
               if(ItemVoManager.getIns().hasConfigVoById(param1.id) && ItemVoManager.getIns().hasConfigVoById(param2.id))
               {
                  _loc3_ = ItemVoManager.getIns().getPropQuality(param1.id);
                  _loc4_ = ItemVoManager.getIns().getPropQuality(param2.id);
                  if(_loc3_ == _loc4_)
                  {
                     return param1.id - param2.id;
                  }
                  return _loc4_ - _loc3_;
               }
               return 0;
            };
         })());
      }
      
      public static function getPetElfItemVo(param1:PetElfVo, param2:int = 0) : ItemVo
      {
         var _loc5_:String = null;
         var _loc4_:Number = NaN;
         var _loc9_:ItemVo = new ItemVo();
         var _loc6_:PetElfAttVo = Unify.vo(param1.baseId,"PetElfAtt");
         var _loc8_:PetElfAttVo = Unify.vo(param1.baseId,"PetElfAtt");
         var _loc7_:IIterator = AttrManager.iterator;
         var _loc3_:Object = {};
         _loc7_.reset();
         while(_loc7_.hasNext())
         {
            _loc5_ = String(_loc7_.next());
            if(_loc8_.hasOwnProperty(_loc5_))
            {
               _loc4_ = Number(String(_loc8_[_loc5_]).split(";")[0]);
               _loc3_[_loc5_] = _loc4_;
            }
         }
         _loc3_["part"] = "petElf";
         _loc3_["id"] = param1.id;
         _loc3_["level"] = param2;
         _loc9_.buildFromObject(_loc3_);
         return _loc9_;
      }
      
      public static function getNumberEndNum(param1:Number, param2:int = 2) : int
      {
         var _loc3_:String = String(param1);
         return Number(_loc3_.substr(_loc3_.length - 2,2));
      }
      
      public static function setTextYLayout(param1:TextField, param2:int = 0, param3:String = "无内容") : void
      {
         var _loc4_:int = 0;
         if(param2 > 0)
         {
            param3 = Unify.tip(param2,"Tips");
         }
         _loc4_ = 0;
         while(_loc4_ < param3.length)
         {
            param1.appendText(param3.substr(_loc4_,1) + "\n");
            _loc4_++;
         }
      }
      
      public static function dateFormat(param1:String, param2:Date) : String
      {
         var _loc3_:* = undefined;
         var _loc5_:Object = {
            "Y+":param2.getFullYear().toString(),
            "M+":(param2.getMonth() + 1).toString(),
            "D+":param2.getDate().toString(),
            "h+":param2.getHours().toString(),
            "m+":param2.getMinutes().toString(),
            "s+":param2.getSeconds().toString(),
            "d+":param2.getDay().toString()
         };
         for(var _loc4_:String in _loc5_)
         {
            _loc3_ = new RegExp("(" + _loc4_ + ")").exec(param1);
            if(_loc3_)
            {
               param1 = param1.replace(_loc3_[1],_loc3_[1].length == 1 ? _loc5_[_loc4_] : (_loc5_[_loc4_].length == 2 ? _loc5_[_loc4_] : (_loc5_[_loc4_] = "0" + _loc5_[_loc4_])));
            }
         }
         return param1;
      }
      
      public static function getNameAndNumById(param1:int) : String
      {
         var _loc3_:String = ItemVoManager.getIns().getPropName(param1);
         var _loc2_:int = BagModelManager.getIns().getUseItemNumById(param1);
         return _loc3_ + "：" + _loc2_;
      }
      
      public static function getExpIndex(param1:Array, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:* = 0;
         var _loc5_:int = int(param1.length);
         if(param2 >= param1[_loc5_ - 1])
         {
            _loc3_ = _loc5_;
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = int(param1[_loc6_]);
               if(param2 < _loc4_)
               {
                  _loc3_ = _loc6_;
                  break;
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public static function hasCdTime(param1:String, param2:Number = 3, param3:String = "请稍后再点") : Boolean
      {
         var _loc4_:ITime = TimeFactory.getIns().getContentTime(param1);
         log(param3);
         if(_loc4_ && _loc4_.time > 0)
         {
            if(param3 != "")
            {
               if(param3.indexOf("num") >= 0)
               {
                  param3 = param3.replace("num",_loc4_.time);
               }
               Unify.alert(0,param3);
            }
            return true;
         }
         TimeFactory.getIns().createTime(param1).setTimeStart(param2);
         return false;
      }
      
      public static function get topLayer() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("topLayer");
         return _loc1_.getViewComponent();
      }
      
      public static function getEndTime(param1:Object, param2:* = 0) : String
      {
         if(param2 > 0)
         {
            param1 = Unify.vo(param2,"Activity");
         }
         var _loc4_:String = "活动截止时间：";
         var _loc3_:String = param1.underTime.split("-")[0];
         _loc3_ = Unify.getReplaces(_loc3_,["年","月"],"/") + "日";
         return _loc4_ + _loc3_;
      }
      
      public static function getItemNumById(param1:Number) : Number
      {
         return BagModelManager.getIns().getUseItemNumById(param1);
      }
      
      public static function getItemNameNum(param1:Number) : String
      {
         var _loc3_:String = vo(param1,"Prop").name + "：";
         var _loc2_:Number = BagModelManager.getIns().getUseItemNumById(param1);
         return _loc3_ + _loc2_;
      }
      
      public static function randomChangePosition(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_.push([param1[_loc2_].x,param1[_loc2_].y]);
            _loc2_++;
         }
         _loc3_ = Unify.getRandomArrayByArray(_loc3_);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            param1[_loc2_].x = _loc3_[_loc2_][0];
            param1[_loc2_].y = _loc3_[_loc2_][1];
            _loc2_++;
         }
      }
      
      public static function oneDayTrue(param1:String) : Boolean
      {
         LocalDataManager.getIns().initData("oneDayTrue");
         var _loc3_:Object = LocalDataManager.getIns().readData;
         var _loc2_:String = DateModelManager.getIns().getFullDateTime(GameData.serverTime);
         if(_loc3_[param1] != _loc2_)
         {
            LocalDataManager.getIns().writeData(param1,_loc2_);
            return true;
         }
         return false;
      }
      
      public static function getIndexByArrayAndValue(param1:Array, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = int(param1[_loc6_]);
            if(_loc6_ == 0 && param2 < _loc4_)
            {
               return _loc6_;
            }
            if(_loc4_ == param2)
            {
               return _loc6_;
            }
            if(_loc6_ < param1.length - 1)
            {
               _loc5_ = _loc6_ + 1;
               _loc3_ = int(param1[_loc5_]);
               if(_loc4_ < param2 && param2 < _loc3_)
               {
                  return _loc6_;
               }
            }
            _loc6_++;
         }
         return param1.length - 1;
      }
      
      public static function hideTabberMove(param1:McTabBar, param2:int, param3:int = 50) : void
      {
         var _loc5_:int = 0;
         var _loc4_:* = null;
      }
      
      public static function getWashItem(param1:String) : Object
      {
         var _loc4_:Array = param1.split(",");
         var _loc2_:int = int(_loc4_[1]);
         var _loc3_:int = int(_loc4_[2]);
         var _loc6_:int = int(Unify.getItemNumById(_loc2_));
         var _loc5_:String = ItemVoManager.getIns().getPropName(_loc2_);
         return {
            "id":_loc2_,
            "num":_loc3_,
            "name":_loc5_,
            "bagNum":_loc6_
         };
      }
      
      public static function orderGive(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:PropVo = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_];
            _loc2_.order = 0;
            if(ItemType.isSeven(_loc2_.type))
            {
               _loc2_.id = _loc2_.subType;
               _loc3_ = Unify.vo(_loc2_.id,"Prop");
               if(_loc3_)
               {
                  _loc2_.order = _loc3_.order;
               }
            }
            _loc4_++;
         }
         Unify.arraySortByParam(param1,"order");
      }
      
      public static function getRoleConditions(param1:int = 1) : int
      {
         var _loc2_:Object = RecordUserManager.getIns().currentRecordVo;
         if(!_loc2_ || !_loc2_.p1)
         {
            return 1;
         }
         var _loc3_:int = 0;
         if(param1 == 1)
         {
            _loc3_ = int(Unify.getRoleFrame(_loc2_.p1.charId));
         }
         else if(_loc2_.p2)
         {
            _loc3_ = int(Unify.getRoleFrame(_loc2_.p2.charId));
         }
         return _loc3_;
      }
      
      public static function goToFight(param1:Number, param2:int = 1) : void
      {
         CommandModelManager.goToBattle(param1,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,param2,null);
      }
      
      public static function get week567() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().week;
         var _loc1_:int = [0,5,6].indexOf(_loc2_);
         return _loc1_ >= 0;
      }
      
      public static function seekName(param1:String, param2:String) : Boolean
      {
         var _loc3_:RegExp = new RegExp(param1,"g");
         var _loc4_:Array = param2.match(_loc3_);
         return _loc4_.length > 0;
      }
      
      public static function setServerData(param1:String, param2:Object) : void
      {
         SeverStoreManager.getIns().saveServerData(param1,param2);
      }
      
      public static function getServerData(param1:String) : Object
      {
         return SeverStoreManager.getIns().getServerData(param1);
      }
      
      public static function toString(param1:Object) : String
      {
         return JSON.stringify(param1);
      }
      
      public static function lock(param1:Object, param2:Function) : void
      {
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.lock(param1,param2);
      }
      
      public static function get speedDevelopRecNum() : int
      {
         var _loc7_:int = 0;
         var _loc6_:ShopVo = null;
         var _loc5_:int = 0;
         var _loc2_:Array = SDProxy.getSDVo().shopId.split(";");
         var _loc4_:int = 0;
         var _loc1_:int = int(_loc2_.length);
         var _loc3_:int = int(Unify.rechargeMoney2);
         _loc7_ = 0;
         while(_loc7_ < _loc1_)
         {
            _loc6_ = Unify.vo(_loc2_[_loc7_],"Shop");
            _loc5_ = ShopMallManager.getIns().getLimitCount(_loc6_);
            if(_loc5_ == 0)
            {
               _loc4_++;
            }
            _loc7_++;
         }
         _loc4_ = _loc1_ - _loc4_;
         if(_loc3_ > _loc4_)
         {
            return _loc4_;
         }
         return _loc3_;
      }
      
      public static function temporary(param1:DisplayObject) : void
      {
      }
      
      public static function setMouseEnabled(param1:*, param2:Boolean = true) : void
      {
         param1.mouseChildren = param2;
         param1.mouseEnabled = param2;
         param1.buttonMode = param2;
         param1.useHandCursor = param2;
      }
      
      public static function toIdAndNums(param1:String, param2:String, param3:String) : Array
      {
         var _loc11_:int = 0;
         var _loc6_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc7_:Array = [[],[]];
         var _loc10_:Array = param1.split(";");
         var _loc9_:Array = param2.split(";");
         var _loc8_:Array = param3.split(";");
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            _loc6_ = _loc10_[_loc11_];
            _loc4_ = _loc9_[_loc11_];
            _loc5_ = _loc8_[_loc11_];
            if(_loc6_ == "coin")
            {
               _loc4_ = Unify.moneyToId(_loc4_);
               _loc7_[0].push(_loc4_);
               _loc7_[1].push(_loc5_);
            }
            else if(_loc4_.indexOf(",") > 0)
            {
               _loc4_ = _loc4_.split(",");
               _loc5_ = _loc5_.split(",");
               _loc7_[0] = _loc7_[0].concat(_loc4_);
               _loc7_[1] = _loc7_[1].concat(_loc5_);
            }
            _loc11_++;
         }
         return _loc7_;
      }
      
      public static function moneyToId(param1:String) : int
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Array = Unify.vos("ObjectType");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.subType == param1)
            {
               return _loc4_.propId;
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function showObject(param1:Object) : void
      {
         trace(JSON.stringify(param1));
      }
      
      public function getPersonParam(param1:String) : Object
      {
         var _loc3_:* = param1.split("_c")[1];
         param1 = param1.split("_c")[0];
         var _loc2_:* = param1.split("_")[0];
         return {
            "rid":param1,
            "uid":_loc2_,
            "index":_loc3_
         };
      }
   }
}

