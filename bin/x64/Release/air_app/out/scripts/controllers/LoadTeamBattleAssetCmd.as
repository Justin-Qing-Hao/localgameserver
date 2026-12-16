package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ItemModelManager;
   import com.wdcgame.engine.managers.LevelModelManager;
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
   import com.wdcgame.utils.Alert;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import models.managers.ModelManager;
   import models.net.LoginSocketProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.component.ProgressBarFlash;
   import viewers.container.uis.LoadingBattleProgressMediator;
   
   public class LoadTeamBattleAssetCmd extends SimpleCommand
   {
      
      public static var readyData:Object;
      
      public static var levo:LevelConfigVO;
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      public static var randomBirth:Array = [];
      
      private var _mans:Array;
      
      private var _lastTime:Number = 0;
      
      private var levo:LevelConfigVO;
      
      private var szurl:Array;
      
      private var _newarr:Array;
      
      private var data:Object;
      
      private var _items:Array = [];
      
      private var _props:Array = [];
      
      private var _magicWeaponRes:Array = [];
      
      private var loadingMc:ProgressBarFlash;
      
      private var _isAsseReady:Boolean;
      
      private var _stop:Boolean;
      
      private var _sounds:Array = [];
      
      public function LoadTeamBattleAssetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         startload();
      }
      
      private function onPreBack(param1:Object) : void
      {
         if(param1.code != 200)
         {
            SimpleTextLog.getIns().log(JSON.stringify(param1));
         }
      }
      
      private function startload() : void
      {
         var _loc18_:Object = null;
         var _loc46_:int = 0;
         var _loc25_:Number = NaN;
         var _loc38_:PropVo = null;
         var _loc11_:Array = null;
         var _loc22_:Object = null;
         var _loc43_:int = 0;
         var _loc36_:Object = null;
         var _loc5_:Array = null;
         var _loc26_:int = 0;
         var _loc9_:int = 0;
         var _loc40_:int = 0;
         var _loc34_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = 0;
         var _loc7_:Array = null;
         _loc26_ = 0;
         var _loc27_:int = 0;
         var _loc28_:String = null;
         var _loc6_:int = 0;
         var _loc15_:DungeonItemVO = null;
         var _loc35_:ResourceVO = null;
         var _loc37_:PropVo = null;
         var _loc29_:int = 0;
         var _loc42_:int = 0;
         var _loc4_:RoleConfigVO = null;
         var _loc44_:int = 0;
         _loc22_ = null;
         var _loc13_:MagicweaponVo = null;
         var _loc30_:Array = null;
         _loc29_ = 0;
         var _loc41_:SkillConfigVO = null;
         var _loc24_:int = 0;
         var _loc14_:SkillConfigVO = null;
         _loc35_ = null;
         _loc29_ = 0;
         var _loc45_:int = 0;
         _loc45_ = 0;
         var _loc17_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("preload"),"asset_loading");
         loadingMc = new ProgressBarFlash(new _loc17_());
         var _loc21_:IMediator = facade.retrieveMediator("loadingLayer");
         var _loc16_:Sprite = new Sprite();
         _loc16_.addChild(loadingMc);
         loadingMc.x = 940 / 2;
         loadingMc.y = 590 / 2;
         _loc21_.getViewComponent().addChild(_loc16_);
         facade.registerMediator(new LoadingBattleProgressMediator(_loc16_,data,this));
         if(!data)
         {
            return;
         }
         PlayPvpVideoCmd.needPlay = false;
         SimpleTextLog.getIns().log2("loadTeam:=====================",JSON.stringify(this.data));
         var _loc31_:int = int(data.data.dungeonId);
         var _loc33_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc31_);
         var _loc32_:String = ".tmx";
         var _loc20_:String = AssetsURL.getMapURL(_loc33_.mapURL + _loc32_);
         var _loc19_:String = AssetsURL.getMapURL((_loc33_.swfURL || _loc33_.mapURL) + ".swf");
         var _loc12_:ResBundle = new ResBundle(onLoadC,onLoadProgress,onIoError);
         _loc12_.Add(_loc20_,"bytes");
         _loc12_.Add(_loc19_,"swf");
         _loc19_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc12_.Add(_loc19_,"swf");
         _loc19_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _loc12_.Add(_loc19_,"bytes");
         if(_loc33_.isQc() || _loc33_.isXzQc() || _loc33_.isPk() || _loc33_.isPvP2() || _loc33_.isQc2() || _loc33_.showRoleArrow)
         {
            _loc19_ = ResourceManager.getIns().getAssetURLByName("qc");
            _loc12_.Add(_loc19_,"swf");
         }
         _loc19_ = ResourceManager.getIns().getAssetURLByName("gameOver");
         _loc12_.Add(_loc19_,"swf");
         _loc19_ = ResourceManager.getIns().getAssetURLByName("gameWin");
         _loc12_.Add(_loc19_,"swf");
         _loc19_ = ResourceManager.getIns().getAssetURLByName("pvp2over");
         _loc12_.Add(_loc19_,"swf");
         szurl = [];
         _mans = [];
         _loc46_ = 0;
         while(_loc46_ < data.players.length)
         {
            _loc18_ = data.players[_loc46_];
            if(_loc18_)
            {
               if(_loc46_ == 0)
               {
                  if(_loc18_.hasOwnProperty("isVideo") && _loc18_.isVideo)
                  {
                     _loc19_ = ResourceManager.getIns().getAssetURLByName("petpk");
                     _loc12_.Add(_loc19_,"swf");
                  }
               }
               _mans.push(int(_loc18_.charId));
               if(_loc18_.keyboard)
               {
                  for(var _loc3_:String in _loc18_.keyboard)
                  {
                     _loc25_ = Number(_loc18_.keyboard[_loc3_]);
                     if(_loc3_ == "Item1" || _loc3_ == "Item2")
                     {
                        _loc38_ = ItemVoManager.getIns().getPropVoById(_loc25_);
                        if(_loc38_ && (_loc38_.propType == 1010 || _loc38_.propType == 1017))
                        {
                           _loc11_ = _loc38_.attributeV1.split(";");
                           _mans = _mans.concat(_loc11_);
                        }
                     }
                  }
               }
               _loc22_ = _loc18_.equipments && _loc18_.equipments.amulet;
               if(_loc22_)
               {
                  if(_loc22_.id == 130160001)
                  {
                     this._mans.push(401402);
                  }
                  else if(_loc22_.id == 130160002)
                  {
                     this._mans.push(401405);
                  }
               }
            }
            _loc46_++;
         }
         if(_mans.indexOf(2011) > -1 || _mans.indexOf(2081) > -1)
         {
            _mans.push(2041);
         }
         if(_mans.indexOf(2081) > -1)
         {
            _mans.push(2051);
         }
         if(_mans.indexOf(2002) > -1 || _mans.indexOf(2012) > -1 || _mans.indexOf(2022) > -1 || _mans.indexOf(2082) > -1 || _mans.indexOf(2092) > -1)
         {
            _mans.push(2032,2042);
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
         if(_loc33_.monsterID)
         {
            _mans = _mans.concat(_loc33_.monsterID);
         }
         if(_loc33_.preloadMonsterRes && _loc33_.preloadMonsterRes.length > 0)
         {
            LoadTeamBattleAssetCmd.levo = _loc33_;
            LoadTeamBattleAssetCmd.randomBirth.length = 0;
            _loc43_ = 0;
            while(_loc43_ < _loc33_.preloadMonsterRes.length)
            {
               _loc36_ = _loc33_.preloadMonsterRes[_loc43_];
               if(_loc36_.hasOwnProperty("mRandom"))
               {
                  _loc5_ = ArrayUtils.randNum(0,_loc36_.mIds.length - 1);
                  _loc5_.length = _loc36_.mRandom;
                  _loc26_ = 0;
                  while(_loc26_ < _loc5_.length)
                  {
                     _loc9_ = int(_loc5_[_loc26_]);
                     _loc40_ = 0;
                     while(_loc40_ < _loc36_.mNums[_loc9_])
                     {
                        LoadTeamBattleAssetCmd.randomBirth.push([_loc36_.birthId,_loc36_.mIds[_loc9_]]);
                        _mans.push(_loc36_.mIds[_loc9_]);
                        _loc40_++;
                     }
                     _loc26_++;
                  }
               }
               _loc43_++;
            }
         }
         var _loc23_:int = int(_mans.length);
         _loc34_ = 0;
         while(_loc34_ < _loc23_)
         {
            _loc10_ = ManModelManager.getIns().getManById(_mans[_loc34_]).addOtherMid;
            if(_loc10_ && _loc10_.length > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc10_.length)
               {
                  this._mans.push(Number(_loc10_[_loc2_]));
                  _loc2_++;
               }
            }
            _loc34_++;
         }
         _loc7_ = getMansURls(_mans);
         _loc26_ = 0;
         while(_loc26_ < data.players.length)
         {
            _loc18_ = data.players[_loc26_];
            if(_loc18_)
            {
               _loc7_ = _loc7_.concat(getRoleAllSkillAssUrl(ManModelManager.getIns().getManById(_loc18_.charId).skills)[0]);
            }
            _loc26_++;
         }
         var _loc39_:Array = [];
         var _loc8_:Vector.<int> = _loc33_.itemIds;
         if(_loc8_)
         {
            _loc27_ = 0;
            while(_loc27_ < _loc8_.length)
            {
               _loc6_ = _loc8_[_loc27_];
               if(_loc6_ != 0)
               {
                  _loc15_ = ItemModelManager.getIns().getDunItemById(_loc6_);
                  if(_loc15_)
                  {
                     _loc35_ = ResourceManager.getIns().getResourceByID(_loc15_.resourceId);
                     _loc28_ = _loc35_.getItemURL();
                     if(_loc28_)
                     {
                        _loc7_.push(_loc28_);
                        _items.push(_loc35_);
                        if(_loc35_.battle)
                        {
                           _loc7_.push(_loc35_.getItemBattleURL());
                        }
                     }
                  }
                  else
                  {
                     _loc37_ = ItemVoManager.getIns().getPropVoById(_loc6_);
                     if(_loc37_)
                     {
                        _loc35_ = ResourceManager.getIns().getResourceByID(_loc37_.resourceId);
                        if(_loc35_ && _loc35_.icon1 != null)
                        {
                           _loc28_ = _loc35_.getIcon1Url();
                        }
                        if(_loc28_)
                        {
                           _loc39_.push(_loc28_);
                           _props.push(_loc35_);
                        }
                     }
                  }
               }
               _loc27_++;
            }
         }
         var _loc1_:Array = [];
         _loc29_ = 0;
         while(_loc29_ < _mans.length)
         {
            _loc42_ = int(_mans[_loc29_]);
            _loc4_ = ManModelManager.getIns().getManById(_loc42_);
            if(_loc4_.boss == 1)
            {
               for each(_loc41_ in _loc4_.skills)
               {
                  if(_loc41_.dialogIcon && _loc41_.dialogIcon != "")
                  {
                     _loc39_.push(AssetsURL.getDialogIcon(_loc41_.dialogIcon));
                  }
               }
            }
            _loc29_++;
         }
         _loc44_ = 0;
         while(_loc44_ < data.players.length)
         {
            _loc18_ = data.players[_loc44_];
            if(_loc18_)
            {
               _loc22_ = _loc18_.equipments.amulet;
               if(_loc22_)
               {
                  _loc35_ = ModelManager.getMagicWeaponResVo(_loc22_.id);
                  if(_loc35_)
                  {
                     _loc7_.push(_loc35_.getManNormalURL());
                     _magicWeaponRes.push(_loc35_);
                  }
                  if(_loc22_.configVo && false)
                  {
                     _loc13_ = _loc22_.configVo as MagicweaponVo;
                     _loc30_ = [_loc13_.effect1,_loc13_.effect2,_loc13_.effect3,_loc13_.effect4,_loc13_.effect5];
                     _loc29_ = 1;
                     while(_loc29_ <= _loc30_.length)
                     {
                        _loc41_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc30_[_loc29_ - 1]);
                        if(_loc41_)
                        {
                           _loc7_.push(AssetsURL.getAssetsUrlBySkc(_loc41_));
                        }
                        _loc29_++;
                     }
                  }
               }
               if(_loc18_.equipments && _loc18_.equipments.wing)
               {
                  _loc24_ = int(_loc18_.equipments.wing.wingSkillId || 0);
                  _loc24_ = int(_loc18_.wingSkill || _loc24_);
                  if(_loc24_)
                  {
                     _loc14_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc24_);
                     _loc35_ = ResourceManager.getIns().getResourceByID(_loc14_.resourceId);
                     if(_loc35_.battle != null)
                     {
                        _loc7_.push(_loc35_.getManBattleURL());
                     }
                  }
               }
            }
            _loc44_++;
         }
         OLD_MAN_RESOURCE = OLD_MAN_RESOURCE.concat(_loc7_);
         _loc29_ = 0;
         while(_loc29_ < _loc7_.length)
         {
            _loc12_.Add(_loc7_[_loc29_],"bytes");
            _loc29_++;
         }
         _loc45_ = 0;
         while(_loc45_ < _loc39_.length)
         {
            _loc12_.Add(_loc39_[_loc45_],"pic");
            _loc45_++;
         }
         _loc45_ = 0;
         while(_loc45_ < this._sounds.length)
         {
            _loc12_.Add(this._sounds[_loc45_],"sound");
            AssetManager.getIns().addBattleByUrl(this._sounds[_loc45_]);
            _loc45_++;
         }
         _loc12_.start();
         TipsManager.getIns().removeTips();
         CreateComponent.closeAutoWarnBar();
      }
      
      private function getRoleSkillAssUrl(param1:UserVO) : Array
      {
         var _loc3_:SkillConfigVO = null;
         var _loc5_:ResourceVO = null;
         var _loc2_:Array = [];
         for each(var _loc4_:TakeSkillParam in param1.takeSkills)
         {
            if(_loc4_.isSkill())
            {
               _loc3_ = param1.getSkillConfigByID(_loc4_.skid);
               if(!_loc3_)
               {
                  Alert.show("找不到skid=" + _loc4_.skid);
               }
               if(_loc3_ && _loc3_.resourceId > 0)
               {
                  _loc5_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
                  if(_loc5_.battle != null)
                  {
                     _loc2_.push(_loc5_.getManBattleURL());
                  }
                  if(_loc5_.battle2 != null)
                  {
                     _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
                  }
               }
            }
         }
         return _loc2_;
      }
      
      private function getRoleAllSkillAssUrl(param1:Dictionary) : Array
      {
         var _loc5_:ResourceVO = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:Array = [];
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
            _loc7_ = _loc5_.sound;
            if(_loc7_ && _loc7_ != "")
            {
               _loc7_ = _loc5_.getSoundUrl();
               this._sounds.push(_loc7_);
            }
            _loc8_++;
         }
         return _loc2_;
      }
      
      private function onLoadProgress(... rest) : void
      {
         var _loc3_:LoadingBattleProgressMediator = null;
         var _loc4_:Number = NaN;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         if(facade.hasMediator("LoadingBattleProgressMediator"))
         {
            _loc3_ = facade.retrieveMediator("LoadingBattleProgressMediator") as LoadingBattleProgressMediator;
            if(_loc3_.timeOut)
            {
               return;
            }
         }
         _loc4_ = Number(rest[0][0]);
         _loc2_ = "正在加载...\t(" + rest[0][1] + ")\t";
         loadingMc.update(_loc4_,_loc2_);
         if(getTimer() - _lastTime > 3000)
         {
            _lastTime = getTimer();
            if(getProxy())
            {
               _loc4_ = int(50 - rest[0][1]);
               if(_loc4_ < 0)
               {
                  _loc4_ = 0;
               }
               if(data.isVideo)
               {
                  _loc5_ = 0;
                  while(_loc5_ < this.data.players.length)
                  {
                     facade.sendNotification("onLoadingProgress",{
                        "playerId":this.data.players[_loc5_].playerId,
                        "percent":_loc4_
                     });
                     _loc5_++;
                  }
               }
               else
               {
                  getProxy().notify("room.waitingRoomHandler.loadingProgress",{
                     "roomId":this.data.roomId,
                     "percent":_loc4_,
                     "version":1
                  });
               }
            }
         }
      }
      
      private function onIoError(param1:String) : void
      {
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc11_:AssetItem = null;
         var _loc12_:ManResourceVO = null;
         var _loc3_:int = 0;
         var _loc18_:int = 0;
         var _loc21_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc25_:int = 0;
         var _loc5_:ManResourceVO = null;
         var _loc7_:Dictionary = null;
         var _loc10_:Array = null;
         var _loc23_:ManResourceVO = null;
         var _loc13_:int = 0;
         var _loc24_:int = 0;
         _loc7_ = null;
         _loc10_ = null;
         _loc23_ = null;
         _loc13_ = 0;
         var _loc14_:int = 0;
         var _loc6_:SkillConfigVO = null;
         var _loc19_:ResourceVO = null;
         var _loc9_:String = null;
         var _loc16_:ResourceVO = null;
         var _loc20_:int = 0;
         var _loc15_:int = 0;
         var _loc22_:int = 0;
         _loc18_ = 0;
         while(_loc18_ < _mans.length)
         {
            _loc21_ = int(_mans[_loc18_]);
            _loc2_ = ModelManager.getManResVO(_loc21_);
            _loc25_ = 0;
            while(_loc25_ < param1.length)
            {
               _loc11_ = param1[_loc25_];
               if(_loc11_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_.url,_loc11_.data,_loc2_.resourceType,null);
               }
               if(_loc11_.url == _loc2_.getManBattleURL())
               {
                  _loc3_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc3_ = 12;
                  }
                  else if(_loc2_.resourceType == 120)
                  {
                     _loc3_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_.url,_loc11_.data,_loc3_,null);
               }
               _loc25_++;
            }
            _loc5_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
            {
               _loc5_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
               if(_loc5_)
               {
                  _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                  if(_loc12_)
                  {
                     _loc5_.AddManResourceVo(_loc12_);
                  }
               }
            }
            if(_loc2_.battle2 != null)
            {
               for each(var _loc4_:String in _loc2_.getManBattle2URLs())
               {
                  _loc11_ = AssetManager.getIns().getAsset(_loc4_);
                  _loc3_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc3_ = 12;
                  }
                  else if(_loc2_.resourceType == 120)
                  {
                     _loc3_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc4_,_loc11_.data,_loc3_,null);
                  _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc4_);
                  _loc5_.AddManResourceVo(_loc12_);
               }
            }
            _loc7_ = ManModelManager.getIns().getManById(_mans[_loc18_]).skills;
            _loc10_ = getRoleAllSkillAssUrl(_loc7_)[1];
            _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(_mans[_loc18_]));
            _loc13_ = 0;
            while(_loc13_ < _loc10_.length)
            {
               _loc11_ = AssetManager.getIns().getAsset(_loc10_[_loc13_].url);
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc10_[_loc13_].url,_loc11_.data,_loc10_[_loc13_].type,null);
               _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc10_[_loc13_].url);
               if(_loc23_)
               {
                  _loc23_.AddManResourceVo(_loc12_);
               }
               _loc13_++;
            }
            _loc18_++;
         }
         _loc24_ = 0;
         while(_loc24_ < data.players.length)
         {
            if(data.players[_loc24_])
            {
               _loc7_ = ManModelManager.getIns().getManById(data.players[_loc24_].charId).skills;
               _loc10_ = getRoleAllSkillAssUrl(_loc7_)[1];
               _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(data.players[_loc24_].charId));
               _loc13_ = 0;
               while(_loc13_ < _loc10_.length)
               {
                  _loc11_ = AssetManager.getIns().getAsset(_loc10_[_loc13_].url);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc10_[_loc13_].url,_loc11_.data,_loc10_[_loc13_].type,null);
                  _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc10_[_loc13_].url);
                  if(_loc23_)
                  {
                     _loc23_.AddManResourceVo(_loc12_);
                  }
                  _loc13_++;
               }
               if(data.players[_loc24_].equipments && data.players[_loc24_].equipments.wing)
               {
                  _loc14_ = int(data.players[_loc24_].equipments.wing.wingSkillId || 0);
                  _loc14_ = int(data.players[_loc24_].wingSkill || _loc14_);
                  if(_loc14_ > 0)
                  {
                     _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc14_);
                     _loc19_ = ResourceManager.getIns().getResourceByID(_loc6_.resourceId);
                     if(_loc19_.battle != null)
                     {
                        _loc9_ = _loc19_.getManBattleURL();
                        _loc11_ = AssetManager.getIns().getAsset(_loc9_);
                        ManResourceManager.getIns().BuildManResourceVOByLoad(_loc9_,_loc11_.data,_loc19_.resourceType,null);
                     }
                  }
               }
            }
            _loc24_++;
         }
         _loc15_ = 0;
         while(_loc15_ < _items.length)
         {
            _loc16_ = _items[_loc15_];
            if(_loc16_)
            {
               _loc11_ = AssetManager.getIns().getAsset(_loc16_.getItemURL());
               _loc20_ = _loc16_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_.url,_loc11_.data,_loc20_,null);
               if(_loc16_.battle)
               {
                  _loc11_ = AssetManager.getIns().getAsset(_loc16_.getItemBattleURL());
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_.url,_loc11_.data,11,null);
               }
            }
            _loc15_++;
         }
         _loc22_ = 0;
         while(_loc22_ < _magicWeaponRes.length)
         {
            _loc16_ = _magicWeaponRes[_loc22_];
            if(_loc16_)
            {
               _loc11_ = AssetManager.getIns().getAsset(_loc16_.getManNormalURL());
               _loc20_ = _loc16_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_.url,_loc11_.data,_loc20_,null);
            }
            _loc22_++;
         }
         var _loc17_:String = ResourceManager.getIns().getAssetURLByName("mission2");
         OLD_MAN_RESOURCE.push(_loc17_);
         var _loc8_:ByteArray = AssetManager.getIns().getAsset(_loc17_).data;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc17_,_loc8_,11,null);
         GameFrame.stage.addEventListener("enterFrame",onEnter);
      }
      
      protected function onEnter(param1:Event) : void
      {
         if(!_isAsseReady)
         {
            if(this._stop)
            {
               SimpleTextLog.getIns().log("===========_stop");
               GameFrame.stage.removeEventListener("enterFrame",onEnter);
               return;
            }
            if(ManResourceManager.getIns().isAllReady)
            {
               LoadTeamBattleAssetCmd.readyData = data;
               _isAsseReady = true;
               loadingMc.update(1,"初始化完成,准备进入");
               SimpleTextLog.getIns().log("LoadTeamBattleAssetCmd 初始化完成,准备进入");
               if(this.data.isVideo)
               {
                  facade.sendNotification("cmdServerPushMessage",{
                     "type":"onCreateOnlineCopy",
                     "message":this.data
                  });
               }
               GameFrame.stage.removeEventListener("enterFrame",onEnter);
            }
            checkBuildPer();
         }
      }
      
      private function checkBuildPer() : void
      {
         var _loc1_:LoadingBattleProgressMediator = null;
         var _loc4_:int = 0;
         if(facade.hasMediator("LoadingBattleProgressMediator"))
         {
            _loc1_ = facade.retrieveMediator("LoadingBattleProgressMediator") as LoadingBattleProgressMediator;
            if(_loc1_.timeOut)
            {
               return;
            }
         }
         var _loc3_:Array = ManResourceManager.getIns().getReadyPerArr();
         var _loc2_:Number = _loc3_[0] / _loc3_[1];
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         loadingMc.update(_loc2_ - 0.01,"关卡初始化中...");
         if(getTimer() - _lastTime > 3000 || _loc2_ == 1)
         {
            _lastTime = getTimer();
            if(data.isVideo)
            {
               _loc4_ = 0;
               while(_loc4_ < this.data.players.length)
               {
                  facade.sendNotification("onLoadingProgress",{
                     "playerId":this.data.players[_loc4_].playerId,
                     "percent":50 + _loc2_ * 50
                  });
                  _loc4_++;
               }
            }
            else if(getProxy())
            {
               SimpleTextLog.getIns().log("loadTeamBattleAssetCmd percent=",50 + _loc2_ * 50);
               getProxy().notify("room.waitingRoomHandler.loadingProgress",{
                  "roomId":this.data.roomId,
                  "percent":50 + _loc2_ * 50,
                  "version":1
               });
            }
         }
      }
      
      private function getProxy() : LoginSocketProxy
      {
         return facade.retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
      }
      
      public function stop() : void
      {
         GameFrame.stage.removeEventListener("enterFrame",onEnter);
         LoadTeamBattleAssetCmd.readyData = null;
         this._stop = true;
         SimpleTextLog.getIns().log("LoadTeamBattleAssetCmd,stop");
      }
   }
}

