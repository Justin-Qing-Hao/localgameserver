package models.managers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.BitmapMovieClip;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.ScreenManManager;
   import com.ywxgame.models.manager.WingManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import models.configs.ObjectTypeConfigVO;
   import models.proxys.ObjectTypeProxy;
   import models.vo.GameDataSystemData;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.fairy.FairyVo;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.MallVo;
   import models.vo.module.VIPVo;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.pet.PetInfoVo;
   import modules.systemSet.model.SystemVo;
   import modules.tool.model.ToolProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import viewers.component.HurtEffect;
   
   public class ModelManager extends Singleton
   {
      
      private static var _propSkillQualBgBds:Object;
      
      private static var _getFighting:Boolean = false;
      
      public static var CurrCg:String;
      
      public static const isOpenP12Key:Boolean = true;
      
      private static var _friendRequest:Array = [];
      
      private var _ObjectTypeConfigs:Vector.<ObjectTypeConfigVO>;
      
      public var isTownCityShowOtherPlayer:Boolean = true;
      
      public var lastRquestQcTime:int = 0;
      
      public var lastTownPostion:Vector2D = Vector2D.zero;
      
      private var _relationData:Object = {};
      
      private var _dungeonHelperVos:Array;
      
      public var cgVer:int = 1;
      
      public function ModelManager()
      {
         super();
      }
      
      public static function getIns() : ModelManager
      {
         return Singleton.getIns(ModelManager);
      }
      
      public static function getManBattleUrl(param1:int) : String
      {
         var _loc2_:int = ManModelManager.getIns().getManById(param1).resourceId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc2_);
         return _loc3_.getManBattleURL();
      }
      
      public static function getManResVO(param1:Number, param2:int = 1) : ResourceVO
      {
         var _loc3_:PetConfigVO = null;
         var _loc4_:int = ManModelManager.getIns().getManById(param1).resourceId;
         if(param2 == 2)
         {
            _loc3_ = PetModelManamger.getIns().getPetById(param1) as PetConfigVO;
            _loc4_ = _loc3_.resource_female;
         }
         return ResourceManager.getIns().getResourceByID(_loc4_);
      }
      
      public static function getNpcResVO(param1:int) : ResourceVO
      {
         var _loc2_:int = ManModelManager.getIns().getNPCById(param1).resourceId;
         return ResourceManager.getIns().getResourceByID(_loc2_);
      }
      
      public static function getFairyConfigVO(param1:int, param2:int) : FairyVo
      {
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("Fairy");
         var _loc5_:String = param1.toString();
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            if(_loc6_.originalId == param1 && _loc6_.step == param2)
            {
               return _loc6_ as FairyVo;
            }
            _loc7_++;
         }
         return ItemVoManager.getIns().getConfigVoById(_loc5_,"Fairy") as FairyVo;
      }
      
      public static function getWeaponSpiritConfigVO(param1:int, param2:int) : WeaponSpiritVo
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("WeaponSpirit");
         var _loc4_:String = param1.toString();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.id == param1)
            {
               return _loc5_ as WeaponSpiritVo;
            }
            _loc6_++;
         }
         return null;
      }
      
      public static function getFairyResVo(param1:int, param2:int) : ResourceVO
      {
         var _loc3_:FairyVo = getFairyConfigVO(param1,param2);
         return ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
      }
      
      public static function getWeaponSpiritResVo(param1:int, param2:int) : ResourceVO
      {
         var _loc3_:WeaponSpiritVo = getWeaponSpiritConfigVO(param1,param2);
         return ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
      }
      
      public static function getMagicWeaponConfigVO(param1:int) : MagicweaponVo
      {
         return ItemVoManager.getIns().getConfigVoById(param1,"Magicweapon") as MagicweaponVo;
      }
      
      public static function getMagicWeaponResVo(param1:int) : ResourceVO
      {
         var _loc2_:MagicweaponVo = getMagicWeaponConfigVO(param1);
         return ResourceManager.getIns().getResourceByID(_loc2_.resourceId);
      }
      
      public static function getMission2Textures(param1:String) : Vector.<Texture>
      {
         var _loc2_:Vector.<Texture> = undefined;
         var _loc3_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(ResourceManager.getIns().getAssetURLByName("mission2"));
         if(_loc3_)
         {
            _loc2_ = _loc3_.getTexturesByName(param1);
         }
         return _loc2_;
      }
      
      public static function getMissionClass(param1:String) : Class
      {
         return AssetManager.getIns().getClass("mission",param1);
      }
      
      public static function getSkillResourceUrlBySkillId(param1:Number) : ResourceVO
      {
         var _loc3_:ResourceVO = null;
         var _loc2_:int = SkillModelManager.getIns().getSkillConfigVOByID(param1).resourceId;
         if(_loc2_ > 0)
         {
            _loc3_ = ResourceManager.getIns().getResourceByID(_loc2_);
         }
         return _loc3_;
      }
      
      public static function getSkillResourceUrlByItemId(param1:Number) : ResourceVO
      {
         var _loc2_:int = int(ItemVoManager.getIns().getConfigVoById(param1).resourceId);
         return ResourceManager.getIns().getResourceByID(_loc2_);
      }
      
      public static function getMpBySkillConfig(param1:SkillConfigVO, param2:int = -1) : int
      {
         var _loc3_:int = param1.level;
         if(param2 > -1)
         {
            _loc3_ = param2;
         }
         if(_loc3_ >= param1.consumeMP.length)
         {
            _loc3_ = int(param1.consumeMP.length);
            if(param1.consumeMP.length == 1)
            {
               _loc3_ = 0;
            }
         }
         if(param1.consumeMP.length < 1)
         {
            return 0;
         }
         return int(param1.consumeMP[_loc3_]);
      }
      
      public static function getHpBySkillConfig(param1:SkillConfigVO) : int
      {
         var _loc2_:int = param1.level;
         if(_loc2_ >= param1.consumeHP.length)
         {
            _loc2_ = int(param1.consumeHP.length);
            if(param1.consumeHP.length == 1)
            {
               _loc2_ = 0;
            }
         }
         if(param1.consumeHP.length < 1)
         {
            return 0;
         }
         return int(param1.consumeHP[_loc2_]);
      }
      
      public static function getHurtEffectAll(param1:Point) : HurtEffect
      {
         var _loc2_:Vector.<Texture> = ModelManager.getMission2Textures("hurtEffectAll");
         return new HurtEffect(_loc2_,0);
      }
      
      public static function getLevelUpgrade() : BitmapMovieClip
      {
         var _loc2_:BitmapMovieClip = null;
         var _loc1_:Vector.<Texture> = ModelManager.getMission2Textures("levelUpgrade");
         if(_loc1_)
         {
            _loc2_ = new BitmapMovieClip(_loc1_,0);
            _loc2_.Play();
         }
         return _loc2_;
      }
      
      public static function getTransMonsterEffectAll(param1:Vector2D) : MovieClipAni
      {
         var _loc2_:Class = ModelManager.getMissionClass("transEff");
         var _loc3_:MovieClipAni = new MovieClipAni(_loc2_);
         _loc3_.display.x = param1.x;
         _loc3_.display.y = param1.y;
         return _loc3_;
      }
      
      public static function getWaterEffectAll(param1:Vector2D, param2:String = "enterwater") : MovieClipAni
      {
         var _loc3_:Class = ModelManager.getMissionClass(param2);
         var _loc4_:MovieClipAni = new MovieClipAni(_loc3_);
         _loc4_.display.x = param1.x;
         _loc4_.display.y = param1.y;
         return _loc4_;
      }
      
      public static function getRoleDefaultResourceId(param1:int) : int
      {
         var _loc6_:int = 0;
         var _loc5_:Array = [2001,2011,2021,2081,2091,2031];
         var _loc8_:Array = [2003,2013,2023,2083,2093];
         var _loc4_:Array = [2002,2012,2022,2082,2092];
         var _loc10_:Array = [2004,2014,2024,2084,2094];
         var _loc3_:Array = [2005,2015,2025,2085,2095];
         var _loc2_:Array = [2006,2016,2026,2086,2096];
         var _loc7_:Array = [2007,2017,2027,2087,2097];
         var _loc9_:Array = [2008,2018,2028,2088,2098];
         if(_loc5_.indexOf(param1) > -1)
         {
            _loc6_ = 1;
         }
         if(_loc8_.indexOf(param1) > -1)
         {
            _loc6_ = 3;
         }
         if(_loc4_.indexOf(param1) > -1)
         {
            _loc6_ = 2;
         }
         if(_loc10_.indexOf(param1) > -1)
         {
            _loc6_ = 11;
         }
         if(_loc3_.indexOf(param1) > -1)
         {
            _loc6_ = 13;
         }
         if(_loc2_.indexOf(param1) > -1)
         {
            _loc6_ = 15;
         }
         if(_loc7_.indexOf(param1) > -1)
         {
            _loc6_ = 18;
         }
         if(_loc9_.indexOf(param1) > -1)
         {
            _loc6_ = 19;
         }
         return _loc6_;
      }
      
      public static function getItemResVo(param1:Number) : ResourceVO
      {
         var _loc2_:Number = ItemVoManager.getIns().getResourceIdById(param1);
         return ResourceManager.getIns().getResourceByID(_loc2_);
      }
      
      public static function getEquipQualityBy(param1:Number) : int
      {
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(param1);
         return _loc2_.quality;
      }
      
      public static function getEquipBodySizeBy(param1:Number) : int
      {
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(param1);
         return _loc2_.bodySize;
      }
      
      public static function getPropSkillQualBg(param1:int) : Bitmap
      {
         var _loc3_:Class = null;
         var _loc2_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc4_:BitmapData = null;
         if(!_propSkillQualBgBds)
         {
            _loc3_ = AssetManager.getIns().getClass("mission","qualitybg");
            _loc2_ = new _loc3_();
            _loc5_ = 1;
            _propSkillQualBgBds = {};
            while(_loc5_ <= _loc2_.totalFrames)
            {
               _loc2_.gotoAndStop(_loc5_);
               _loc4_ = new BitmapData(_loc2_.width,_loc2_.height,true,0);
               _loc4_.draw(_loc2_);
               _propSkillQualBgBds[_loc5_ - 1] = _loc4_;
               _loc5_++;
            }
         }
         return new Bitmap(_propSkillQualBgBds[param1]);
      }
      
      public static function getNightmareDailyCount(param1:int) : int
      {
         var _loc7_:int = 0;
         var _loc6_:LevelRecordVO = LevelModelManager.getIns().getRecordById(param1);
         var _loc5_:Array = ItemVoManager.getIns().getDungeonHelpers(2);
         var _loc8_:DungeonHelperVo = _loc5_[0];
         var _loc2_:int = _loc6_.dailyCountMax;
         var _loc4_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc8_ = _loc5_[_loc7_];
            _loc4_ += LevelModelManager.getIns().getRecordById(_loc8_.id).dailyCount;
            _loc7_++;
         }
         var _loc3_:int = _loc2_ - _loc4_;
         if(_loc3_ < 0)
         {
            _loc3_ = -1;
         }
         return _loc3_;
      }
      
      public static function getFreeResurrection() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc1_)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().freeResurrectCnt;
            _loc3_ = _loc1_.resurrectionNum - _loc2_;
         }
         Debug.Log("剩余免费次数=" + _loc3_);
         return _loc3_;
      }
      
      public static function getShopPropItem(param1:Number) : MallVo
      {
         var _loc3_:int = 0;
         var _loc2_:Array = Unify.vos("Mall",false);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(Number(_loc2_[_loc3_].sell_subType) == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function addFriendRequest(param1:Object) : void
      {
         _friendRequest.push(param1);
      }
      
      public static function get friendRequest() : Array
      {
         return _friendRequest;
      }
      
      public static function getMapAssetClass(param1:String) : Class
      {
         var _loc3_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         if(GameFrame.battleModelManager.levelInfo.Config.swfURL)
         {
            _loc3_ = GameFrame.battleModelManager.levelInfo.Config.swfURL;
         }
         _loc3_ = AssetsURL.getMapURL(_loc3_) + ".swf";
         var _loc4_:AssetItem = AssetManager.getIns().getAsset(_loc3_);
         return _loc4_.getClass(param1) as Class;
      }
      
      public static function toAddFriend(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("social.socialHandler.requestAddFriend",{"targetId":param1},null,onSendAddFrinedComplete);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private static function onSendAddFrinedComplete(param1:Object) : void
      {
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            CreateComponent.createAutoWarnBar(null,3,292);
         }
      }
      
      public static function toChat(param1:Number, param2:String) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_CHAT_PRIVATE",{
            "uid":param1,
            "name":param2
         });
      }
      
      public static function getCanIn(param1:int, param2:Function) : void
      {
         var _loc3_:RequestVO = new RequestVO("scene.copyHandler.canEnterCopy",{"mid":param1},null,param2);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      public static function getPlayerHasSkillCanLearn() : Boolean
      {
         var _loc1_:ToolProxy = ApplicationFacade.getInstance().retrieveProxy("ToolProxy") as ToolProxy;
         if(_loc1_)
         {
            return _loc1_.checkSkill;
         }
         return false;
      }
      
      public static function getPlayerHasHeartCanLearn() : Boolean
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            return JudgmentManager.getIns().heartIsUpgrade(0);
         }
         return JudgmentManager.getIns().heartIsUpgrade(0) || JudgmentManager.getIns().heartIsUpgrade(1);
      }
      
      public static function getPlayeCanEquip() : Boolean
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            return JudgmentManager.getIns().equipIsPuton(0);
         }
         return JudgmentManager.getIns().equipIsPuton(0) || JudgmentManager.getIns().equipIsPuton(1);
      }
      
      public static function getNeedCheckSKilHeartEquip() : Boolean
      {
         if(FightPowerManager.getIns().p1CurrentFight < 1)
         {
            if(_getFighting == false)
            {
               _getFighting = true;
               FightPowerManager.getIns().getFightPower(null);
            }
            return false;
         }
         return FightPowerManager.getIns().p1CurrentFight < 10000;
      }
      
      public static function getPetPKUserVos() : Vector.<PetUserVO>
      {
         var _loc2_:PetUserVO = null;
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:PetConfigVO = null;
         var _loc3_:PetUserVO = null;
         var _loc1_:Vector.<PetUserVO> = new Vector.<PetUserVO>();
         var _loc5_:Array = PetHorseManager.getIns().petTeams.concat();
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = PetInfoVo(_loc5_[_loc7_]).petUserVo.cloneToObject();
            _loc4_.id = _loc4_.charId;
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc4_.id) as PetConfigVO;
            if(_loc6_.type == 2)
            {
               _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc6_.switchId) as PetConfigVO;
               _loc4_.charId = _loc4_.id = _loc6_.id;
            }
            _loc4_.isMe = true;
            _loc4_.campId = 1;
            _loc4_.petPerks = PetInfoVo(_loc5_[_loc7_]).petItemVo.petPerks;
            _loc3_ = UserModelManager.getIns().BuildUserVoByObject(_loc4_,1,0,"pet",1,"pet",false,false,false,{"resistRatio":0.45}) as PetUserVO;
            if(!_loc2_)
            {
               _loc2_ = _loc3_;
            }
            _loc3_.calHitcomboxAddUserVo = _loc2_;
            _loc3_.equipments = PetInfoVo(_loc5_[_loc7_]).petUserVo.equipments;
            _loc1_.push(_loc3_);
            _loc7_++;
         }
         return _loc1_;
      }
      
      public static function getPetUserVos(param1:*) : PetUserVO
      {
         var _loc3_:PetUserVO = null;
         var _loc4_:Object = null;
         var _loc5_:PetConfigVO = null;
         var _loc2_:PetUserVO = PetModelManamger.getIns().getMyFight(param1);
         if(_loc2_)
         {
            _loc4_ = _loc2_.cloneToObject();
            _loc4_.id = _loc4_.charId;
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc4_.id) as PetConfigVO;
            if(_loc5_.type == 2)
            {
               _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc5_.switchId) as PetConfigVO;
               _loc4_.charId = _loc4_.id = _loc5_.id;
            }
            _loc4_.isMe = true;
            _loc4_.campId = 1;
            _loc3_ = UserModelManager.getIns().BuildUserVoByObject(_loc4_,1,0,"pet",1,"pet") as PetUserVO;
            _loc3_.equipments = _loc2_.equipments;
         }
         return _loc3_;
      }
      
      public static function getWingResourceId(param1:int, param2:Number, param3:Number) : int
      {
         return WingManager.getIns().getWingResourceId(param2,param1,param3);
      }
      
      public static function checkItemCanUseInLevel(param1:Number) : Boolean
      {
         var _loc5_:Object = null;
         if(GameFrame.battleModelManager.levelInfo.getCanUseBattleIds(param1) > 0)
         {
            return true;
         }
         var _loc3_:Boolean = true;
         var _loc4_:LevelConfigVO = GameFrame.battleModelManager.levelInfo.Config;
         var _loc2_:Array = _loc4_.canCarryItemIds;
         if(_loc2_ && _loc2_.length > 0)
         {
            if(_loc2_.indexOf(param1.toString()) <= -1)
            {
               _loc3_ = false;
            }
         }
         if(_loc3_)
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(param1);
            if(_loc5_.hasOwnProperty("canUseBattleIds"))
            {
               if(_loc5_.canUseBattleIds && _loc5_.canUseBattleIds.length > 0)
               {
                  if(_loc5_.canUseBattleIds.indexOf(_loc4_.id.toString()) > -1)
                  {
                     _loc3_ = true;
                  }
                  else
                  {
                     _loc3_ = false;
                  }
               }
            }
            GameFrame.battleModelManager.levelInfo.addCanUseBattleIds(param1,_loc3_);
         }
         return _loc3_;
      }
      
      public static function getCanUseItem() : Boolean
      {
         if(GameFrame.battleModelManager.levelInfo.Config.isTongTian())
         {
            return false;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
         {
            return false;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isTongTian())
         {
            return false;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isSingleThree())
         {
            return false;
         }
         return true;
      }
      
      public static function getCanOpenBag() : Boolean
      {
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isTongTian())
            {
               return false;
            }
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
            {
               return false;
            }
            if(GameFrame.battleModelManager.levelInfo.Config.isRelic())
            {
               return false;
            }
            if(GameFrame.battleModelManager.levelInfo.Config.islh())
            {
               return false;
            }
         }
         return true;
      }
      
      public static function getHaloRes(param1:Number) : String
      {
         var _loc2_:Number = Number(ItemVoManager.getIns().getConfigVoById(param1,"HaloFacade").resourceId);
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc2_);
         return AssetsURL.getAssetsUrl(_loc3_.normal);
      }
      
      public static function getYinYangFilter() : Array
      {
         return [new ColorMatrixFilter([-0.2611983120441437,2.0561892986297607,-0.7949910163879395,0,0,0.2199002355337143,0.36910709738731384,0.4109926223754883,0,0,1.1460480690002441,0.6321128010749817,-0.7781607508659363,0,0,0,0,0,1,0]),new GlowFilter(255,1,5,5,1,1)];
      }
      
      public function getObjectTypeVOById(param1:int) : ObjectTypeConfigVO
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         if(!_ObjectTypeConfigs)
         {
            _ObjectTypeConfigs = new Vector.<ObjectTypeConfigVO>();
            _loc3_ = ApplicationFacade.getInstance().retrieveProxy("ObjectTypeProxy").getData();
            for each(var _loc2_:Object in _loc3_)
            {
               _ObjectTypeConfigs.push(ObjectTypeProxy.getConfigById(_loc2_.id));
            }
         }
         _loc4_ = 0;
         while(_loc4_ < _ObjectTypeConfigs.length)
         {
            if(_ObjectTypeConfigs[_loc4_].id == param1)
            {
               return _ObjectTypeConfigs[_loc4_];
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getObjectTypeVO(param1:String, param2:String) : ObjectTypeConfigVO
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(!_ObjectTypeConfigs)
         {
            _ObjectTypeConfigs = new Vector.<ObjectTypeConfigVO>();
            _loc4_ = ApplicationFacade.getInstance().retrieveProxy("ObjectTypeProxy").getData();
            for each(var _loc3_:Object in _loc4_)
            {
               _ObjectTypeConfigs.push(ObjectTypeProxy.getConfigById(_loc3_.id));
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _ObjectTypeConfigs.length)
         {
            if(isNaN(Number(param2)) == false)
            {
               if(_ObjectTypeConfigs[_loc5_].type == param1)
               {
                  return _ObjectTypeConfigs[_loc5_];
               }
            }
            if(_ObjectTypeConfigs[_loc5_].type == param1 && _ObjectTypeConfigs[_loc5_].subType == param2)
            {
               return _ObjectTypeConfigs[_loc5_];
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getObjectIsTicket(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 1;
      }
      
      public function getObjectIsExp(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 2;
      }
      
      public function getObjectIsPetExp(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 73;
      }
      
      public function getObjectIsSpirit(param1:String, param2:String) : Boolean
      {
         var _loc3_:ObjectTypeConfigVO = getObjectTypeVO(param1,param2);
         if(_loc3_)
         {
            return _loc3_.id == 3;
         }
         return false;
      }
      
      public function getObjectIsItem(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 4;
      }
      
      public function getObjectIsEquip(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 5;
      }
      
      public function getObjectIsFeather(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 30;
      }
      
      public function getObjectIsRune(param1:String, param2:String) : Boolean
      {
         return getObjectTypeVO(param1,param2).id == 53;
      }
      
      public function getAccpetQc() : Boolean
      {
         return ScreenManManager.getIns().isReceivePk;
      }
      
      public function getMapStatus(param1:Function) : void
      {
         var _loc2_:RequestVO = new RequestVO("map.mainLandHandler.getMapStatus",null,param1);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      public function getRelation(param1:Number, param2:Function) : void
      {
         var r:RequestVO;
         var userId:Number = param1;
         var onGetRelationDataBack:Function = param2;
         var has:Boolean = false;
         if(has)
         {
            if(_relationData.hasOwnProperty(userId) == false)
            {
               _relationData[userId] = 1;
            }
         }
         if(_relationData.hasOwnProperty(userId))
         {
            onGetRelationDataBack(_relationData[userId]);
         }
         else
         {
            r = new RequestVO("social.socialHandler.getFriendType",{"targetId":userId},null,function(param1:Object):void
            {
               var _loc2_:int = 0;
               if(param1.code == 200)
               {
                  _loc2_ = int(param1.type);
               }
               _relationData[userId] = _loc2_;
               onGetRelationDataBack(_loc2_);
            });
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",r);
         }
      }
      
      private function onGetRelationComplete(param1:Object) : void
      {
         onGetRelationComplete;
      }
      
      public function init() : void
      {
      }
      
      public function clearRelationData() : void
      {
         _relationData = {};
      }
      
      public function getDungeonHelpersByDungeonId(param1:Number) : DungeonHelperVo
      {
         var _loc2_:int = 0;
         if(!this._dungeonHelperVos)
         {
            this._dungeonHelperVos = ItemVoManager.getIns().getConfigVosByKey("DungeonHelper");
         }
         _loc2_ = 0;
         while(_loc2_ < this._dungeonHelperVos.length)
         {
            if(this._dungeonHelperVos[_loc2_].shareDailyDungeonId.indexOf(param1) > -1)
            {
               return this._dungeonHelperVos[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function ResetCg(param1:AssetItem) : void
      {
         if(param1.fzDict["version"] == 2)
         {
            this.cgVer = 2;
         }
      }
      
      public function canAutoPick() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:SystemVo = GameDataSystemData.systemData.readSo();
         if(_loc2_)
         {
            _loc1_ = _loc2_["autoPick"] == 1;
         }
         return _loc1_;
      }
   }
}

