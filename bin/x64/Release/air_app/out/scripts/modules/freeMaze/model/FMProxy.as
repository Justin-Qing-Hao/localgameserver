package modules.freeMaze.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import localfix.LocalFreeMazeUI;
   import models.proxys.RequestProxy;
   import models.vo.module.FreeMazeCommon;
   import models.vo.module.FreeMazeItemVo;
   import models.vo.module.FreeMazeShopVo;
   import models.vo.module.ItemVoManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.map.MapEditTool;
   import modules.freeMaze.view.map.MapItem;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import org.moon.TipsManager;
   
   public class FMProxy extends RequestProxy
   {
      
      public static const NAME:String = "FMProxy";
      
      public static const TIME_RECOMMEND:String = "FMProxy-getRecommend";
      
      private static var maps:Array;
      
      private static var doorCurr:int;
      
      private static var doorTotal:int;
      
      private static var recommendData:Object;
      
      public static var myInfoVo:FMMyInfoVo;
      
      private static var doorData:Object = {};
      
      private var fightMazeData:FMDataVo;
      
      public function FMProxy(param1:String = null, param2:Object = null)
      {
         super("FMProxy",param2);
      }
      
      public static function get enterVo() : FMRoomVo
      {
         var _loc4_:FMRoomVo = new FMRoomVo();
         var _loc1_:int = 11000;
         var _loc3_:int = 402;
         var _loc2_:int = 404;
         _loc4_.door[_loc1_] = {
            "id":_loc1_,
            "x":_loc3_,
            "y":_loc2_
         };
         _loc1_ = 21000;
         _loc2_ = 590 - 39;
         _loc4_.floor[_loc1_] = {
            "id":_loc1_,
            "x":0,
            "y":_loc2_
         };
         return _loc4_;
      }
      
      public static function getCanCreateItem(param1:String, param2:int) : Boolean
      {
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(Unify.vo(param2,"FreeMazeItem").limitCount);
         for each(var _loc7_:MapItem in maps)
         {
            _loc8_ = _loc7_.roomVo;
            if(FMConst.editRoomId == _loc8_.roomId)
            {
               _loc9_ = _loc8_[param1];
               _loc6_ = 0;
               for each(var _loc4_:Object in _loc9_)
               {
                  _loc5_ = FMUnify.getConfigId(_loc4_.id);
                  if(_loc5_ == param2)
                  {
                     _loc6_++;
                  }
               }
               if(_loc6_ >= _loc3_)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public static function checkItemLimit() : void
      {
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:FreeMazeItemVo = null;
         var _loc1_:int = 0;
         var _loc10_:Array = null;
         var _loc13_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc12_:Array = Unify.vos("FreeMazeItem");
         var _loc6_:int = int(_loc12_.length);
         for each(var _loc11_:MapItem in maps)
         {
            _loc5_ = _loc11_.roomVo;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = _loc12_[_loc7_];
               _loc1_ = _loc8_.limitCount;
               _loc10_ = ["snare","moveFloor","floor"];
               for each(var _loc4_:String in _loc10_)
               {
                  _loc13_ = _loc5_[_loc4_];
                  _loc2_ = 0;
                  for each(var _loc9_:Object in _loc13_)
                  {
                     _loc3_ = FMUnify.getConfigId(_loc9_.id);
                     if(_loc3_ == _loc8_.id)
                     {
                        if(++_loc2_ > _loc1_)
                        {
                           delete _loc13_[_loc9_.id];
                        }
                     }
                  }
               }
               _loc7_++;
            }
         }
      }
      
      public static function setMapData(param1:Array) : void
      {
         maps = param1;
         MazeDataManager.getIns().setMapData(maps);
      }
      
      public static function initTest1() : void
      {
         doorCurr = 0;
         doorTotal = -1;
         doorData = {};
         for each(var _loc1_:MapItem in maps)
         {
            doorTotal += Unify.objLength(_loc1_.roomVo.door);
         }
      }
      
      public static function pushTest1(param1:int, param2:int) : void
      {
         if(FMUnify.isTestState1)
         {
            doorData[Unify.getIdValue(param1,param2)] = 2;
            doorCurr = Unify.objLength(doorData) * 2;
         }
      }
      
      public static function checkDoorIsPass(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         for(var _loc3_:String in doorData)
         {
            _loc2_ = _loc3_.split("_");
            if(param1 == _loc2_[0] || param1 == _loc2_[1])
            {
               return true;
            }
         }
         return false;
      }
      
      public static function get dataTest1() : Object
      {
         doorCurr = doorCurr > doorTotal ? doorTotal : doorCurr;
         return {
            "value":doorCurr == doorTotal,
            "show":doorCurr + "/" + doorTotal
         };
      }
      
      public static function updateMazes() : void
      {
         var _loc9_:FMDataVo = null;
         var _loc8_:int = 0;
         var _loc2_:String = null;
         var _loc1_:Object = null;
         var _loc6_:Object = LocalFreeMazeUI.drafts();
         var _loc4_:Object = {};
         for(var _loc5_:String in _loc6_)
         {
            _loc4_[_loc5_] = _loc6_[_loc5_];
         }
         var _loc7_:int = MazeDataManager.getIns().mazeCount;
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = MazeDataManager.getIns().getMazeData(_loc8_);
            if(_loc4_[_loc9_.name])
            {
               _loc9_.data = _loc4_[_loc9_.name];
               delete _loc4_[_loc9_.name];
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = MazeDataManager.getIns().getMazeData(_loc8_);
            if(_loc9_.data == null)
            {
               for(var _loc3_:String in _loc4_)
               {
                  _loc2_ = _loc4_[_loc3_];
                  _loc1_ = JSON.parse(_loc2_);
                  if(!_loc1_.hasOwnProperty("pos"))
                  {
                     _loc1_["pos"] = 0;
                  }
                  if(_loc1_.pos == _loc8_)
                  {
                     _loc9_.data = _loc4_[_loc3_];
                     _loc9_.name = _loc3_;
                     delete _loc4_[_loc3_];
                  }
               }
            }
            _loc8_++;
         }
         LocalFreeMazeUI.cleanMazes();
      }
      
      public function setFightMazeData(param1:FMDataVo) : void
      {
         this.fightMazeData = param1;
      }
      
      public function saveRelease(param1:Object) : void
      {
         param1["pos"] = MazeDataManager.getIns().getCurrMaze().pos;
         sendMessage("scene.userMazeHandler.saveMaze",saveReleaseBack,param1);
      }
      
      private function saveReleaseBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("error"))
         {
            alert(0,param1.error);
            facade.sendNotification("RENAME_CMD");
         }
         else
         {
            MazeDataManager.getIns().getCurrMaze().buildFromObject(param1.data);
            MazeDataManager.getIns().getCurrMaze().isRelease = true;
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            EveryDaySetting.getIns().initData(param1);
            facade.sendNotification("update save recommend");
            alert(0,"上传成功");
         }
      }
      
      public function recommend(param1:Object) : void
      {
         param1["pos"] = MazeDataManager.getIns().getCurrMaze().pos;
         sendMessage("scene.userMazeHandler.recommend",recommendBack,param1);
      }
      
      private function recommendBack(param1:Object) : void
      {
         alert(0,"推荐成功");
         if(param1.recommendTime)
         {
            FMUnify.recommendRemainTime = param1.recommendTime;
         }
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("update save recommend");
      }
      
      public function getMyData() : void
      {
         sendMessage("scene.userMazeHandler.getMyUserMaze",getMyDataBack);
      }
      
      private function getMyDataBack(param1:Object) : void
      {
         myInfoVo = new FMMyInfoVo();
         myInfoVo.buildFromObject(param1.setting);
         myInfoVo.data = param1.data;
         myInfoVo.freeMazeMoney = param1.setting.freeMazeMoney;
         this.updateMazeData();
      }
      
      protected function updateMazeData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:FMDataVo = null;
         MazeDataManager.getIns().clearData();
         var _loc3_:FMMyInfoVo = myInfoVo;
         var _loc1_:int = myInfoVo.pos + 1;
         var _loc2_:int = FreeMazeCommon.mazeCount - 1;
         _loc1_ = _loc1_ < _loc2_ ? _loc1_ : _loc2_;
         _loc5_ = 0;
         while(_loc5_ <= _loc1_)
         {
            _loc4_ = new FMDataVo();
            _loc4_.pos = _loc5_;
            _loc4_.name += "（" + (int(_loc5_ + 4)) + "个房间）";
            if(_loc5_ < myInfoVo.data.length)
            {
               _loc4_.buildFromObject(myInfoVo.data[_loc5_]);
               _loc4_.isRelease = true;
            }
            if(_loc5_ <= myInfoVo.pos)
            {
               _loc4_.isLock = false;
            }
            MazeDataManager.getIns().pushData(_loc4_);
            _loc5_++;
         }
         FMProxy.updateMazes();
         facade.sendNotification("OPEN_HOME");
      }
      
      public function getMazeData(param1:Object) : void
      {
         sendMessage("scene.userMazeHandler.getMazeData",getMazeDataBack,param1);
      }
      
      private function getMazeDataBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("error"))
         {
            alert(0,param1.error);
            return;
         }
         fightMazeData = new FMDataVo();
         fightMazeData.buildFromObject(param1.data);
         FMProxy.checkItemLimit();
         this.startFight();
      }
      
      private function get checkIsPlug() : Boolean
      {
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc10_:String = null;
         var _loc13_:Object = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:MapEditTool = new MapEditTool();
         _loc4_.setData(fightMazeData.data);
         var _loc9_:Array = ["floor","moveFloor","snare"];
         var _loc12_:Object = ItemVoManager.getIns().getConfigData("FreeMazeItem");
         for each(var _loc11_:MapItem in maps)
         {
            _loc5_ = _loc11_.roomVo;
            _loc6_ = 0;
            while(_loc6_ < _loc9_.length)
            {
               _loc10_ = _loc9_[_loc6_];
               _loc13_ = _loc5_[_loc10_];
               _loc2_ = 0;
               for(var _loc7_ in _loc12_)
               {
                  _loc1_ = int(Unify.vo(_loc7_,"FreeMazeItem").limitCount);
                  if(_loc1_ > 0)
                  {
                     for each(var _loc8_:Object in _loc13_)
                     {
                        _loc3_ = FMUnify.getConfigId(_loc8_.id);
                        if(_loc3_ == _loc7_)
                        {
                           _loc2_++;
                        }
                     }
                     if(_loc2_ > _loc1_)
                     {
                        return true;
                     }
                  }
               }
               _loc6_++;
            }
         }
         return false;
      }
      
      public function startFight() : void
      {
         sendMessage("scene.userMazeHandler.beginChallenge",startFightBack,{
            "uid":fightMazeData.uid,
            "pos":fightMazeData.pos
         });
      }
      
      private function startFightBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_GAME",fightMazeData);
      }
      
      public function end(param1:Object) : void
      {
         sendMessage("scene.userMazeHandler.endChallenge",endBack,param1);
      }
      
      private function endBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         this.updateFreeMazeMoney(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("game reward",param1);
      }
      
      public function rank(param1:Object) : void
      {
         if(param1.type == 110)
         {
            getRandom(param1);
         }
         else
         {
            sendMessage("scene.userMazeHandler.getRank",rankBack,param1);
         }
      }
      
      private function rankBack(param1:Object) : void
      {
         facade.sendNotification("RANK_UPDATE",param1);
      }
      
      public function getRandom(param1:Object) : void
      {
         countdown = 60;
         if(getTimerCountDown("FMProxy-getRecommend",countdown).time == countdown)
         {
            sendMessage("scene.userMazeHandler.getRank",getRandomBack,param1);
         }
         else if(recommendData)
         {
            getRandomBack(recommendData);
         }
      }
      
      private function getRandomBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("maxCount") && param1.maxCount > 8)
         {
            param1.maxCount = 8;
         }
         recommendData = param1;
         rankBack(param1);
      }
      
      public function buy(param1:Object) : void
      {
         var ownNum:int;
         var data:Object = param1;
         var count:int = 1;
         var vo:FreeMazeShopVo = data as FreeMazeShopVo;
         var unit:String = ItemType.getMoneyName(vo.consume_subType);
         var tip:String = unit + "不足";
         var needNum:int = int(vo.consume_count) * count;
         if(vo.consume_subType == "yuanbao")
         {
            ownNum = Unify.yuanbao;
         }
         else if(vo.consume_subType == "ticket")
         {
            ownNum = Unify.ticket;
         }
         else if(vo.consume_subType == "freeMazeMoney")
         {
            ownNum = myInfoVo.freeMazeMoney;
         }
         if(ownNum >= needNum)
         {
            tip = TipsManager.buy(needNum,unit,count,vo.name);
            againSure(0,tip,true).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  if(vo.type == 4)
                  {
                     sendMessage("scene.userMazeHandler.buyItem",buyBack,{"id":vo.id});
                  }
                  else
                  {
                     sendMessage("scene.userMazeHandler.unlockSkin",buyBack,{"id":vo.id});
                  }
               };
            })();
         }
         else
         {
            alert(0,tip);
         }
      }
      
      public function buys(param1:Object) : void
      {
         var needNum:int;
         var ownNum:int;
         var vo:FreeMazeShopVo;
         var count:int;
         var unit:String;
         var tip:String;
         var data:Object = param1;
         var type:int = int(data);
         var skinName:String = FreeMazeCommon.skinLabel.split(";")[type - 1];
         var vos:Array = SkinDataManager.getIns().data;
         var buyVos:Array = [];
         var ids:Array = [];
         skinName = skinName + "皮肤";
         var i:int = 0;
         while(i < vos.length)
         {
            vo = vos[i];
            if(vo.type == type)
            {
               if(!myInfoVo.hasSkin(vo.id))
               {
                  buyVos.push(vo);
               }
            }
            i = i + 1;
         }
         i = 0;
         while(i < buyVos.length)
         {
            vo = buyVos[i];
            ids.push(vo.id);
            needNum += int(vo.consume_count);
            i = i + 1;
         }
         count = int(buyVos.length);
         unit = ItemType.getMoneyName(vo.consume_subType);
         tip = unit + "不足";
         if(count == 0)
         {
            alert(0,"你已经拥有全套" + skinName + "无需再购买");
            return;
         }
         if(vo.consume_subType == "yuanbao")
         {
            ownNum = Unify.yuanbao;
         }
         else if(vo.consume_subType == "ticket")
         {
            ownNum = Unify.ticket;
         }
         else if(vo.consume_subType == "freeMazeMoney")
         {
            ownNum = myInfoVo.freeMazeMoney;
         }
         if(ownNum >= needNum)
         {
            tip = TipsManager.buy(needNum,unit,count,skinName);
            againSure(0,tip,true).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  sendMessage("scene.userMazeHandler.batchUnlockSkin",buyBack,{"ids":ids});
               };
            })();
         }
         else
         {
            alert(0,tip);
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         alert(0,"购买成功");
         updateFreeMazeMoney(param1);
         myInfoVo.buildFromObject(param1.setting);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("update shop");
      }
      
      private function updateFreeMazeMoney(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = null;
         if(param1.hasOwnProperty("consume"))
         {
            _loc5_ = param1.consume;
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc4_];
               if(_loc3_.type == "coin")
               {
                  var _loc6_:* = _loc3_.subType;
                  if("freeMazeMoney" === _loc6_)
                  {
                     myInfoVo.freeMazeMoney -= _loc3_.count;
                  }
               }
               _loc4_++;
            }
         }
         if(param1.hasOwnProperty("give"))
         {
            _loc2_ = param1.give;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               if(_loc3_.type == "coin")
               {
                  _loc6_ = _loc3_.subType;
                  if("freeMazeMoney" === _loc6_)
                  {
                     myInfoVo.freeMazeMoney += _loc3_.count;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function openPos(param1:Object) : void
      {
         sendMessage("scene.userMazeHandler.unlockPos",openPosBack,param1);
      }
      
      private function openPosBack(param1:Object) : void
      {
         myInfoVo.buildFromObject(param1.setting);
         this.updateMazeData();
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_HOME");
      }
      
      public function rename(param1:Object) : void
      {
         sendMessage("scene.userMazeHandler.changeName",renameBack,param1);
      }
      
      private function renameBack(param1:Object) : void
      {
         alert(0,"改名成功");
         this.updateFreeMazeMoney(param1);
         facade.sendNotification("UPDATE_RENAME",param1);
      }
   }
}

