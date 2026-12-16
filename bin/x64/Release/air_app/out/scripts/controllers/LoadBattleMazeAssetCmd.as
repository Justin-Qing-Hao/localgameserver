package controllers
{
   import com.wdcgame.engine.managers.ItemModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class LoadBattleMazeAssetCmd extends SimpleCommand
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      private var _mans:Array;
      
      private var _lastTime:Number;
      
      private var levo:LevelConfigVO;
      
      private var szurl:Array;
      
      private var _newarr:Array;
      
      private var bp:BattleLevelParam;
      
      private var _items:Array = [];
      
      private var _props:Array = [];
      
      private var _magicWeaponRes:Array = [];
      
      private var _hasRemoveTip:Boolean;
      
      private var _fairyRes:Array = [];
      
      private var _sounds:Array = [];
      
      public function LoadBattleMazeAssetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc14_:UserVO = null;
         var _loc44_:int = 0;
         var _loc5_:int = 0;
         var _loc34_:PropVo = null;
         var _loc10_:Array = null;
         var _loc41_:int = 0;
         var _loc31_:Object = null;
         var _loc3_:Array = null;
         var _loc20_:int = 0;
         var _loc9_:int = 0;
         var _loc38_:int = 0;
         var _loc36_:int = 0;
         var _loc35_:int = 0;
         var _loc16_:MazePropVO = null;
         var _loc7_:Array = null;
         _loc20_ = 0;
         var _loc23_:int = 0;
         var _loc40_:int = 0;
         var _loc2_:RoleConfigVO = null;
         var _loc21_:int = 0;
         var _loc22_:String = null;
         var _loc6_:int = 0;
         var _loc13_:DungeonItemVO = null;
         var _loc30_:ResourceVO = null;
         var _loc33_:PropVo = null;
         var _loc42_:int = 0;
         var _loc19_:ItemVo = null;
         var _loc12_:MagicweaponVo = null;
         var _loc24_:Array = null;
         _loc23_ = 0;
         var _loc39_:SkillConfigVO = null;
         var _loc4_:* = null;
         var _loc28_:* = null;
         var _loc29_:int = 0;
         _loc39_ = null;
         _loc23_ = 0;
         var _loc43_:int = 0;
         _loc43_ = 0;
         facade.sendNotification("CMD_WANT_GO_WHERE",null,"battle");
         bp = param1.getBody() as BattleLevelParam;
         facade.sendNotification("nfLoadingAssets",[0,0,0]);
         var _loc27_:LevelConfigVO = bp.Config;
         var _loc25_:String = ".tmx";
         if(GameData.isRelease == false)
         {
            SimpleTextLog.getIns().log("LoadBattleMazeAssetCmd");
         }
         var _loc18_:String = AssetsURL.getMapURL(_loc27_.mapURL + _loc25_);
         var _loc17_:String = AssetsURL.getMapURL((_loc27_.swfURL || _loc27_.mapURL) + ".swf");
         var _loc11_:ResBundle = new ResBundle(onLoadC,onLoadProgress,onIoError);
         _loc11_.Add(_loc18_,"bytes");
         _loc11_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc11_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _loc11_.Add(_loc17_,"bytes");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("gameOver");
         _loc11_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("gameWin");
         _loc11_.Add(_loc17_,"swf");
         szurl = [];
         _mans = [];
         _loc44_ = 0;
         while(_loc44_ < bp.users.length)
         {
            _loc14_ = bp.users[_loc44_] as UserVO;
            if(!_loc14_.isNotJoinBattle)
            {
               _mans.push(bp.users[_loc44_].charId);
               _loc5_ = int(bp.users[_loc44_].getYJDogOtherMid());
               if(_loc5_ > 0)
               {
                  _mans.push(_loc5_);
               }
               if(_loc14_.takeSkills)
               {
                  for each(var _loc26_:TakeSkillParam in _loc14_.takeSkills)
                  {
                     if(_loc26_.isItem())
                     {
                        _loc34_ = ItemVoManager.getIns().getPropVoById(_loc26_.itemId);
                        if(_loc34_ && (_loc34_.propType == 1010 || _loc34_.propType == 1017))
                        {
                           _loc10_ = _loc34_.attributeV1.split(";");
                           _mans = _mans.concat(_loc10_);
                        }
                     }
                  }
               }
            }
            _loc44_++;
         }
         if(_loc27_.isUnionBoss() || _loc27_.isUnionBossWait() || _loc27_.isWorldBoss())
         {
            _mans.push(2001,2002,2003,2004,2005);
         }
         if(_mans.indexOf(2011) > -1 || _mans.indexOf(2081) > -1)
         {
            _mans.push(2041);
         }
         if(_mans.indexOf(2081) > -1)
         {
            _mans.push(2051);
         }
         if(_loc27_.isUnionBoss() == false && _loc27_.isWorldBoss() == false)
         {
            if(_mans.indexOf(2002) > -1 || _mans.indexOf(2012) > -1 || _mans.indexOf(2022) > -1 || _mans.indexOf(2082) > -1 || _mans.indexOf(2092) > -1)
            {
               _mans.push(2032,2042);
            }
         }
         if(_mans.indexOf(2022) > -1 || _mans.indexOf(2092) > -1)
         {
            _mans.push(2052);
         }
         if(_mans.indexOf(2024) > -1 || _mans.indexOf(2094) > -1)
         {
            _mans.push(2034);
            _mans.push(2054);
         }
         if(_mans.indexOf(2006) > -1 || _mans.indexOf(2016) > -1 || _mans.indexOf(2026) > -1 || _mans.indexOf(2086) > -1 || _mans.indexOf(2096) > -1)
         {
            _mans.push(2061);
         }
         if(_mans.indexOf(2086) > -1)
         {
            _mans.push(2062);
         }
         if(_mans.indexOf(2082) > -1)
         {
            _mans.push(2033);
         }
         _mans = ManModelManager.getIns().checkTakeOtherMan(_mans);
         if(_loc27_.preloadMonsterRes && _loc27_.preloadMonsterRes.length > 0)
         {
            _loc41_ = 0;
            while(_loc41_ < _loc27_.preloadMonsterRes.length)
            {
               _loc31_ = _loc27_.preloadMonsterRes[_loc41_];
               if(_loc31_.hasOwnProperty("mRandom"))
               {
                  _loc3_ = ArrayUtils.randNum(0,_loc31_.mIds.length - 1);
                  _loc3_.length = _loc31_.mRandom;
                  _loc20_ = 0;
                  while(_loc20_ < _loc3_.length)
                  {
                     _loc9_ = int(_loc3_[_loc20_]);
                     _loc38_ = 0;
                     while(_loc38_ < _loc31_.mNums[_loc9_])
                     {
                        bp.addRandomMonsterBirth(_loc31_.birthId,_loc31_.mIds[_loc9_]);
                        _loc38_++;
                     }
                     _loc20_++;
                  }
               }
               _loc41_++;
            }
            bp;
         }
         else if(_loc27_.monsterID)
         {
            _mans = _mans.concat(_loc27_.monsterID);
         }
         if(bp.preloadMonsterIds)
         {
            _loc36_ = 0;
            while(_loc36_ < bp.preloadMonsterIds.length)
            {
               _mans.push(bp.preloadMonsterIds[_loc36_]);
               _loc36_++;
            }
         }
         var _loc32_:Vector.<MazePropVO> = MazeDungeonManager.getIns().GetEquipSkills();
         _loc35_ = 0;
         while(_loc35_ < _loc32_.length)
         {
            _loc16_ = _loc32_[_loc35_];
            for each(var _loc15_:int in _loc16_.monster)
            {
               if(_loc15_ > 0)
               {
                  _mans.push(_loc15_);
               }
            }
            _loc35_++;
         }
         _loc7_ = getMansURls(_mans);
         _loc20_ = 0;
         while(_loc20_ < bp.users.length)
         {
            if(!bp.users[_loc20_].isNotJoinBattle)
            {
               _loc7_ = _loc7_.concat(getRoleAllSkillAssUrl(bp.users[_loc20_].configVo.skills)[0]);
            }
            _loc20_++;
         }
         _loc23_ = 0;
         while(_loc23_ < _mans.length)
         {
            _loc40_ = int(_mans[_loc23_]);
            _loc2_ = ManModelManager.getIns().getManById(_loc40_);
            _loc23_++;
         }
         var _loc37_:Array = [];
         var _loc8_:Vector.<int> = _loc27_.itemIds;
         if(_loc8_)
         {
            _loc21_ = 0;
            while(_loc21_ < _loc8_.length)
            {
               _loc6_ = _loc8_[_loc21_];
               if(_loc6_ != 0)
               {
                  _loc13_ = ItemModelManager.getIns().getDunItemById(_loc6_);
                  if(_loc13_)
                  {
                     _loc30_ = ResourceManager.getIns().getResourceByID(_loc13_.resourceId);
                     _loc22_ = _loc30_.getItemURL();
                     if(_loc22_)
                     {
                        _loc7_.push(_loc22_);
                        _items.push(_loc30_);
                     }
                  }
                  else
                  {
                     _loc33_ = ItemVoManager.getIns().getPropVoById(_loc6_);
                     if(_loc33_)
                     {
                        _loc30_ = ResourceManager.getIns().getResourceByID(_loc33_.resourceId);
                        if(_loc30_ && _loc30_.icon1 != null)
                        {
                           _loc22_ = _loc30_.getIcon1Url();
                        }
                        if(_loc22_)
                        {
                           _loc37_.push(_loc22_);
                           _props.push(_loc30_);
                        }
                     }
                  }
               }
               _loc21_++;
            }
         }
         _loc42_ = 0;
         while(_loc42_ < bp.users.length)
         {
            _loc14_ = bp.users[_loc42_] as UserVO;
            _loc19_ = _loc14_.equipments.amulet;
            if(_loc19_)
            {
               _loc30_ = ModelManager.getMagicWeaponResVo(_loc19_.id);
               if(_loc30_)
               {
                  _loc7_.push(_loc30_.getManNormalURL());
                  _magicWeaponRes.push(_loc30_);
               }
               if(_loc19_.configVo && false)
               {
                  _loc12_ = _loc19_.configVo as MagicweaponVo;
                  _loc24_ = [_loc12_.effect1,_loc12_.effect2,_loc12_.effect3,_loc12_.effect4,_loc12_.effect5];
                  _loc23_ = 1;
                  while(_loc23_ <= _loc24_.length)
                  {
                     _loc39_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc24_[_loc23_ - 1],false);
                     if(_loc39_)
                     {
                        _loc7_.push(AssetsURL.getAssetsUrlBySkc(_loc39_));
                     }
                     _loc23_++;
                  }
               }
            }
            _loc19_ = _loc14_.equipments.fairy;
            if(_loc19_)
            {
               _loc30_ = ModelManager.getFairyResVo(_loc19_.id,_loc19_.step);
               if(_loc30_)
               {
                  _loc7_.push(_loc30_.getManNormalURL());
                  _loc7_.push(_loc30_.getManBattleURL());
                  _fairyRes.push(_loc30_);
               }
            }
            _loc42_++;
         }
         OLD_MAN_RESOURCE = OLD_MAN_RESOURCE.concat(_loc7_);
         _loc23_ = 0;
         while(_loc23_ < _loc7_.length)
         {
            _loc11_.Add(_loc7_[_loc23_],"bytes");
            _loc23_++;
         }
         _loc43_ = 0;
         while(_loc43_ < _loc37_.length)
         {
            _loc11_.Add(_loc37_[_loc43_],"pic");
            _loc43_++;
         }
         _loc43_ = 0;
         while(_loc43_ < this._sounds.length)
         {
            _loc11_.Add(this._sounds[_loc43_],"sound");
            AssetManager.getIns().addBattleByUrl(this._sounds[_loc43_]);
            _loc43_++;
         }
         _loc11_.start();
         TipsManager.getIns().removeTips();
         CreateComponent.closeAutoWarnBar();
      }
      
      private function getRoleAllSkillAssUrl(param1:Dictionary) : Array
      {
         var _loc5_:ResourceVO = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         if(GameData.isDebug)
         {
         }
         for each(var _loc3_:SkillConfigVO in param1)
         {
            if(_loc3_ && _loc3_.resourceId > 0)
            {
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
               if(_loc5_.battle != null)
               {
                  _loc2_.push(_loc5_.getManBattleURL());
                  _loc4_.push({
                     "url":_loc5_.getManBattleURL(),
                     "type":_loc5_.resourceType || 11
                  });
               }
               if(_loc5_.battle2 != null)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.getManBattle2URLs().length)
                  {
                     _loc4_.push({
                        "url":_loc5_.getManBattle2URLs()[_loc6_],
                        "type":_loc5_.resourceType || 11
                     });
                     _loc6_++;
                  }
               }
            }
         }
         return [_loc2_,_loc4_];
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc7_:String = null;
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc6_ = int(param1[_loc8_]);
            if(_loc6_ != 111)
            {
               _loc3_ = ManModelManager.getIns().getManById(_loc6_);
               _loc4_ = _loc3_.resourceId;
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
               if(_loc5_.normal)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
               }
               if(_loc5_.battle)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
               }
               if(_loc5_.battle2 != null)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
               }
               if(_loc3_ is PetConfigVO)
               {
                  _loc4_ = int(PetConfigVO(_loc3_).resource_female);
                  _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
                  if(_loc5_)
                  {
                     _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
                     if(_loc5_.battle)
                     {
                        _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
                     }
                  }
               }
               _loc7_ = _loc5_.sound;
               if(_loc7_ && _loc7_ != "")
               {
                  _loc7_ = _loc5_.getSoundUrl();
                  this._sounds.push(_loc7_);
               }
            }
            _loc8_++;
         }
         return _loc2_;
      }
      
      private function onLoadProgress(... rest) : void
      {
         if(!_hasRemoveTip)
         {
            _hasRemoveTip = true;
            TipsManager.getIns().removeTips();
         }
         if(bp.isPvP == false)
         {
            facade.sendNotification("nfLoadingAssets",rest[0]);
         }
      }
      
      private function onIoError(param1:String) : void
      {
         facade.sendNotification("NF_LOADING_ASSETS_ERROR","找不到=" + param1);
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc7_:AssetItem = null;
         var _loc8_:ManResourceVO = null;
         var _loc14_:int = 0;
         var _loc19_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc24_:int = 0;
         var _loc10_:int = 0;
         var _loc16_:ManResourceVO = null;
         var _loc17_:int = 0;
         var _loc4_:Dictionary = null;
         var _loc6_:Array = null;
         var _loc23_:ManResourceVO = null;
         var _loc9_:int = 0;
         _loc4_ = null;
         _loc6_ = null;
         _loc23_ = null;
         _loc9_ = 0;
         var _loc22_:int = 0;
         _loc6_ = null;
         _loc23_ = null;
         _loc9_ = 0;
         var _loc3_:int = 0;
         var _loc13_:ResourceVO = null;
         _loc13_ = null;
         var _loc18_:int = 0;
         var _loc11_:int = 0;
         var _loc21_:int = 0;
         var _loc20_:int = 0;
         _loc14_ = 0;
         while(_loc14_ < _mans.length)
         {
            _loc19_ = int(_mans[_loc14_]);
            if(_loc19_ != 111)
            {
               _loc2_ = ModelManager.getManResVO(_loc19_);
               _loc24_ = 0;
               while(_loc24_ < param1.length)
               {
                  _loc7_ = param1[_loc24_];
                  if(_loc7_.url == _loc2_.getManNormalURL())
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc7_.url,_loc7_.data,_loc2_.resourceType,null);
                  }
                  if(_loc7_.url == _loc2_.getManBattleURL())
                  {
                     _loc10_ = 11;
                     if(_loc2_.resourceType == 12)
                     {
                        _loc10_ = 12;
                     }
                     else if(_loc2_.resourceType == 120)
                     {
                        _loc10_ = 120;
                     }
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc7_.url,_loc7_.data,_loc10_,null);
                  }
                  _loc24_++;
               }
               _loc16_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
               if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
               {
                  _loc16_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
                  if(_loc16_)
                  {
                     _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                     if(_loc8_)
                     {
                        _loc16_.AddManResourceVo(_loc8_);
                     }
                  }
               }
               if(_loc2_.battle2 != null)
               {
                  for each(var _loc15_:String in _loc2_.getManBattle2URLs())
                  {
                     _loc7_ = AssetManager.getIns().getAsset(_loc15_);
                     _loc17_ = 11;
                     if(_loc2_.resourceType == 12)
                     {
                        _loc17_ = 12;
                     }
                     else if(_loc2_.resourceType == 120)
                     {
                        _loc17_ = 120;
                     }
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc15_,_loc7_.data,_loc17_,null);
                     _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc15_);
                     _loc16_.AddManResourceVo(_loc8_);
                  }
               }
               _loc4_ = ManModelManager.getIns().getManById(_mans[_loc14_]).skills;
               _loc6_ = getRoleAllSkillAssUrl(_loc4_)[1];
               _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(_mans[_loc14_]));
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  _loc7_ = AssetManager.getIns().getAsset(_loc6_[_loc9_].url);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc6_[_loc9_].url,_loc7_.data,_loc6_[_loc9_].type,null);
                  _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc6_[_loc9_].url);
                  if(_loc23_)
                  {
                     _loc23_.AddManResourceVo(_loc8_);
                  }
                  _loc9_++;
               }
               if(UserModelManager.getIns().isRole(_mans[_loc14_]))
               {
                  _loc4_ = ManModelManager.getIns().getManById(_mans[_loc14_]).skills;
                  _loc6_ = getRoleAllSkillAssUrl(_loc4_)[1];
                  _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(_mans[_loc14_]));
                  _loc9_ = 0;
                  while(_loc9_ < _loc6_.length)
                  {
                     _loc7_ = AssetManager.getIns().getAsset(_loc6_[_loc9_].url);
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc6_[_loc9_].url,_loc7_.data,_loc6_[_loc9_].type,null);
                     _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc6_[_loc9_].url);
                     _loc23_.AddManResourceVo(_loc8_);
                     _loc9_++;
                  }
               }
            }
            _loc14_++;
         }
         _loc22_ = 0;
         while(_loc22_ < bp.users.length)
         {
            if(!bp.users[_loc22_].isNotJoinBattle)
            {
               _loc6_ = getRoleAllSkillAssUrl(bp.users[_loc22_].configVo.skills)[1];
               _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(bp.users[_loc22_].charId));
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  _loc7_ = AssetManager.getIns().getAsset(_loc6_[_loc9_].url);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc6_[_loc9_].url,_loc7_.data,_loc6_[_loc9_].type,null);
                  _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc6_[_loc9_].url);
                  _loc23_.AddManResourceVo(_loc8_);
                  _loc9_++;
               }
               if(bp.users[_loc22_].isPetPk)
               {
                  _loc3_ = bp.users[_loc22_].configVo.resourceId;
                  if(PetUserVO(bp.users[_loc22_]).sex == 2)
                  {
                     _loc3_ = int(PetConfigVO(bp.users[_loc22_].configVo).resource_female);
                  }
                  _loc13_ = ResourceManager.getIns().getResourceByID(_loc3_);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc13_.getManNormalURL(),AssetManager.getIns().getAsset(_loc13_.getManNormalURL()).data,_loc13_.resourceType,null);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc13_.getManBattleURL(),AssetManager.getIns().getAsset(_loc13_.getManBattleURL()).data,11,null);
               }
            }
            _loc22_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _items.length)
         {
            _loc13_ = _items[_loc11_];
            if(_loc13_)
            {
               _loc7_ = AssetManager.getIns().getAsset(_loc13_.getItemURL());
               _loc18_ = _loc13_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc7_.url,_loc7_.data,_loc18_,null);
            }
            _loc11_++;
         }
         _loc21_ = 0;
         while(_loc21_ < _magicWeaponRes.length)
         {
            _loc13_ = _magicWeaponRes[_loc21_];
            if(_loc13_)
            {
               _loc7_ = AssetManager.getIns().getAsset(_loc13_.getManNormalURL());
               _loc18_ = _loc13_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc7_.url,_loc7_.data,_loc18_,null);
            }
            _loc21_++;
         }
         _loc20_ = 0;
         while(_loc20_ < _loc6_.length)
         {
            _loc13_ = _fairyRes[_loc20_];
            if(_loc13_)
            {
               _loc7_ = AssetManager.getIns().getAsset(_loc13_.getManNormalURL());
               _loc18_ = _loc13_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc7_.url,_loc7_.data,_loc18_,null);
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc13_.getManBattleURL(),AssetManager.getIns().getAsset(_loc13_.getManBattleURL()).data,11,null);
            }
            _loc20_++;
         }
         var _loc12_:String = ResourceManager.getIns().getAssetURLByName("mission2");
         OLD_MAN_RESOURCE.push(_loc12_);
         var _loc5_:ByteArray = AssetManager.getIns().getAsset(_loc12_).data;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc12_,_loc5_,11,null);
         facade.sendNotification("cmdCreateBattle",bp);
      }
      
      private function onLoadC1() : void
      {
      }
   }
}

