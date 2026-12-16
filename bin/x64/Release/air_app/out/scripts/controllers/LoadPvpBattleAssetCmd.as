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
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.managers.ModelManager;
   import models.net.LoginSocketProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.component.ProgressBarFlash;
   import viewers.container.uis.LoadingBattleProgressMediator;
   
   public class LoadPvpBattleAssetCmd extends SimpleCommand
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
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
      
      private var otherPer:int;
      
      private var _sounds:Array = [];
      
      public function LoadPvpBattleAssetCmd()
      {
         super();
      }
      
      public static function onEscape() : void
      {
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         startload();
      }
      
      private function startload() : void
      {
         var _loc14_:Object = null;
         var _loc13_:Object = null;
         var _loc15_:Object = null;
         var _loc39_:int = 0;
         var _loc20_:Number = NaN;
         var _loc33_:PropVo = null;
         var _loc8_:Array = null;
         var _loc19_:Object = null;
         var _loc6_:Array = null;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc11_:SkillConfigVO = null;
         var _loc31_:ResourceVO = null;
         var _loc25_:int = 0;
         var _loc36_:int = 0;
         var _loc2_:RoleConfigVO = null;
         var _loc23_:int = 0;
         var _loc24_:String = null;
         var _loc5_:int = 0;
         var _loc12_:DungeonItemVO = null;
         _loc31_ = null;
         var _loc32_:PropVo = null;
         var _loc37_:int = 0;
         _loc36_ = 0;
         _loc2_ = null;
         var _loc30_:int = 0;
         var _loc16_:ResourceVO = null;
         _loc19_ = null;
         var _loc10_:MagicweaponVo = null;
         var _loc26_:Array = null;
         _loc25_ = 0;
         var _loc35_:SkillConfigVO = null;
         _loc25_ = 0;
         var _loc38_:int = 0;
         _loc38_ = 0;
         var _loc3_:Boolean = false;
         if(_loc3_)
         {
            data = {};
            data.data = {};
            data.data.dungeonId = 1;
            data.players = [];
            _loc14_ = {"charId":2011};
            data.players[0] = _loc14_;
            _loc13_ = {"charId":2091};
            data.players[1] = _loc14_;
            _loc14_.equipments = {};
            _loc13_.equipments = {};
         }
         if(!data)
         {
            return;
         }
         PlayPvpVideoCmd.needPlay = false;
         var _loc27_:int = int(data.data.dungeonId);
         var _loc4_:int = int(data.data.battleType);
         var _loc29_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc27_);
         var _loc28_:String = ".tmx";
         var _loc18_:String = AssetsURL.getMapURL(_loc29_.mapURL + _loc28_);
         var _loc17_:String = AssetsURL.getMapURL((_loc29_.swfURL || _loc29_.mapURL) + ".swf");
         var _loc9_:ResBundle = new ResBundle(onLoadC,onLoadProgress,onIoError);
         _loc9_.Add(_loc18_,"bytes");
         _loc9_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc9_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _loc9_.Add(_loc17_,"bytes");
         if(_loc29_.isPvP())
         {
            _loc17_ = ResourceManager.getIns().getAssetURLByName("qc");
            _loc9_.Add(_loc17_,"swf");
         }
         _loc17_ = ResourceManager.getIns().getAssetURLByName("gameOver");
         _loc9_.Add(_loc17_,"swf");
         _loc17_ = ResourceManager.getIns().getAssetURLByName("gameWin");
         _loc9_.Add(_loc17_,"swf");
         szurl = [];
         _mans = [];
         _loc39_ = 0;
         while(_loc39_ < data.players.length)
         {
            _loc15_ = data.players[_loc39_];
            _loc15_.charId = int(_loc15_.charId);
            if(_loc39_ == 0)
            {
               if(_loc15_.hasOwnProperty("isVideo"))
               {
                  if(_loc15_.isVideo == true)
                  {
                     _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
                     _loc9_.Add(_loc17_,"swf");
                  }
               }
            }
            _mans.push(int(_loc15_.charId));
            if(_loc15_.keyboard)
            {
               for(var _loc1_:String in _loc15_.keyboard)
               {
                  _loc20_ = Number(_loc15_.keyboard[_loc1_]);
                  if(_loc1_ == "Item1" || _loc1_ == "Item2")
                  {
                     _loc33_ = ItemVoManager.getIns().getPropVoById(_loc20_);
                     if(_loc33_ && (_loc33_.propType == 1010 || _loc33_.propType == 1017))
                     {
                        _loc8_ = _loc33_.attributeV1.split(";");
                        _mans = _mans.concat(_loc8_);
                     }
                  }
               }
            }
            _loc19_ = _loc15_.equipments && _loc15_.equipments.amulet;
            if(_loc19_)
            {
               if(_loc19_.id == 130160001)
               {
                  this._mans.push(401402);
               }
               else if(_loc19_.id == 130160002)
               {
                  this._mans.push(401405);
               }
            }
            _loc39_++;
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
         if(_loc29_.monsterID)
         {
            _mans = _mans.concat(_loc29_.monsterID);
         }
         _loc6_ = getMansURls(_mans);
         _loc21_ = 0;
         while(_loc21_ < data.players.length)
         {
            _loc15_ = data.players[_loc21_];
            _loc6_ = _loc6_.concat(getRoleAllSkillAssUrl(ManModelManager.getIns().getManById(_loc15_.charId).skills)[0]);
            if(_loc15_ && _loc15_.equipments && _loc15_.equipments.wing)
            {
               _loc22_ = int(_loc15_.equipments.wing.wingSkillId || 0);
               _loc22_ = int(_loc15_.wingSkill || _loc22_);
               if(_loc22_)
               {
                  _loc11_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc22_);
                  _loc31_ = ResourceManager.getIns().getResourceByID(_loc11_.resourceId);
                  if(_loc31_.battle != null)
                  {
                     _loc6_.push(_loc31_.getManBattleURL());
                  }
               }
            }
            _loc21_++;
         }
         _loc25_ = 0;
         while(_loc25_ < _mans.length)
         {
            _loc36_ = int(_mans[_loc25_]);
            _loc2_ = ManModelManager.getIns().getManById(_loc36_);
            _loc25_++;
         }
         var _loc34_:Array = [];
         var _loc7_:Vector.<int> = _loc29_.itemIds;
         if(_loc7_)
         {
            _loc23_ = 0;
            while(_loc23_ < _loc7_.length)
            {
               _loc5_ = _loc7_[_loc23_];
               if(_loc5_ != 0)
               {
                  _loc12_ = ItemModelManager.getIns().getDunItemById(_loc5_);
                  if(_loc12_)
                  {
                     _loc31_ = ResourceManager.getIns().getResourceByID(_loc12_.resourceId);
                     _loc24_ = _loc31_.getItemURL();
                     if(_loc24_)
                     {
                        _loc6_.push(_loc24_);
                        _items.push(_loc31_);
                     }
                  }
                  else
                  {
                     _loc32_ = ItemVoManager.getIns().getPropVoById(_loc5_);
                     if(_loc32_)
                     {
                        _loc31_ = ResourceManager.getIns().getResourceByID(_loc32_.resourceId);
                        if(_loc31_ && _loc31_.icon1 != null)
                        {
                           _loc24_ = _loc31_.getIcon1Url();
                        }
                        if(_loc24_)
                        {
                           _loc34_.push(_loc24_);
                           _props.push(_loc31_);
                        }
                     }
                  }
               }
               _loc23_++;
            }
         }
         _loc37_ = 0;
         while(_loc37_ < data.players.length)
         {
            _loc15_ = data.players[_loc37_];
            _loc36_ = int(_loc15_.charId);
            _loc2_ = ManModelManager.getIns().getManById(_loc36_);
            _loc30_ = _loc2_.resourceId;
            _loc16_ = ResourceManager.getIns().getResourceByID(_loc30_);
            if(_loc16_ && _loc16_.icon1 && _loc16_.icon1 != "")
            {
               _loc34_.push(_loc16_.getIcon1Url());
            }
            _loc19_ = _loc15_.equipments.amulet;
            if(_loc19_)
            {
               _loc31_ = ModelManager.getMagicWeaponResVo(_loc19_.id);
               if(_loc31_)
               {
                  _loc6_.push(_loc31_.getManNormalURL());
                  _magicWeaponRes.push(_loc31_);
               }
               if(_loc19_.configVo && false)
               {
                  _loc10_ = _loc19_.configVo as MagicweaponVo;
                  _loc26_ = [_loc10_.effect1,_loc10_.effect2,_loc10_.effect3,_loc10_.effect4,_loc10_.effect5];
                  _loc25_ = 1;
                  while(_loc25_ <= _loc26_.length)
                  {
                     _loc35_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc26_[_loc25_ - 1]);
                     if(_loc35_)
                     {
                        _loc6_.push(AssetsURL.getAssetsUrlBySkc(_loc35_));
                     }
                     _loc25_++;
                  }
               }
            }
            _loc37_++;
         }
         OLD_MAN_RESOURCE = OLD_MAN_RESOURCE.concat(_loc6_);
         _loc25_ = 0;
         while(_loc25_ < _loc6_.length)
         {
            _loc9_.Add(_loc6_[_loc25_],"bytes");
            _loc25_++;
         }
         _loc38_ = 0;
         while(_loc38_ < _loc34_.length)
         {
            _loc9_.Add(_loc34_[_loc38_],"pic");
            AssetManager.getIns().addBattleByUrl(_loc34_[_loc38_]);
            _loc38_++;
         }
         _loc38_ = 0;
         while(_loc38_ < this._sounds.length)
         {
            _loc9_.Add(this._sounds[_loc38_],"sound");
            AssetManager.getIns().addBattleByUrl(this._sounds[_loc38_]);
            _loc38_++;
         }
         _loc9_.start();
         TipsManager.getIns().removeTips();
         CreateComponent.closeAutoWarnBar();
         if(data.isRobot || data.isVideo)
         {
            otherPer = Math.random() * 10;
            if(Math.random() < 0.5)
            {
               otherPer *= -1;
            }
            setTimeout(sendOtherPer,1000);
         }
      }
      
      private function sendOtherPer() : void
      {
         otherPer += 10 + Math.random() * 3;
         var _loc1_:Number = otherPer;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         else if(_loc1_ >= 100)
         {
            _loc1_ = 100;
         }
         facade.sendNotification("onLoadingProgress",{
            "playerId":this.data.players[1].playerId,
            "percent":_loc1_
         });
         if(data.isVideo)
         {
            facade.sendNotification("onLoadingProgress",{
               "playerId":this.data.players[0].playerId,
               "percent":_loc1_
            });
         }
         if(_loc1_ < 100)
         {
            setTimeout(sendOtherPer,1000);
         }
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
         var _loc3_:Number = NaN;
         var _loc2_:* = null;
         if(GameFrame.battleModelManager.isEscape)
         {
            return;
         }
         _loc3_ = Number(rest[0][0]);
         if(getTimer() - _lastTime > 3000)
         {
            _lastTime = getTimer();
            if(getProxy())
            {
               _loc3_ = int(50 - rest[0][1]);
               if(_loc3_ < 0)
               {
                  _loc3_ = 0;
               }
               if(data.isRobot)
               {
                  facade.sendNotification("onLoadingProgress",{
                     "playerId":this.data.players[0].playerId,
                     "percent":_loc3_
                  });
               }
               else
               {
                  getProxy().notify("room.waitingRoomHandler.loadingProgress",{
                     "roomId":this.data.roomId,
                     "percent":_loc3_,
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
               _loc10_ = getRoleAllSkillAssUrl(ManModelManager.getIns().getManById(data.players[_loc24_].charId).skills)[1];
               _loc23_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(data.players[_loc24_].charId));
               _loc13_ = 0;
               while(_loc13_ < _loc10_.length)
               {
                  _loc11_ = AssetManager.getIns().getAsset(_loc10_[_loc13_].url);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc10_[_loc13_].url,_loc11_.data,_loc10_[_loc13_].type,null);
                  _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc10_[_loc13_].url);
                  _loc23_.AddManResourceVo(_loc12_);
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
            if(ManResourceManager.getIns().isAllReady)
            {
               SimpleTextLog.getIns().log2(1,"初始化完成,准备进入");
               if(data.isRobot || data.isVideo)
               {
                  if(otherPer >= 100)
                  {
                     _isAsseReady = true;
                     facade.sendNotification("cmdServerPushMessage",{
                        "type":"onCreateOnlineCopy",
                        "message":this.data
                     });
                     GameFrame.stage.removeEventListener("enterFrame",onEnter);
                  }
               }
               else
               {
                  _isAsseReady = true;
                  GameFrame.stage.removeEventListener("enterFrame",onEnter);
               }
            }
            checkBuildPer();
         }
      }
      
      private function checkBuildPer() : void
      {
         var _loc1_:LoadingBattleProgressMediator = null;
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
         if(getTimer() - _lastTime > 3000 || _loc2_ == 1)
         {
            _lastTime = getTimer();
            if(data.isRobot)
            {
               facade.sendNotification("onLoadingProgress",{
                  "playerId":this.data.players[0].playerId,
                  "percent":50 + _loc2_ * 50
               });
            }
            else if(getProxy())
            {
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
   }
}

