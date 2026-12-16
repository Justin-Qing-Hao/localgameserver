package viewers.container.uis
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.MediatorBase;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.LoadTeamBattleAssetCmd;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.createTeam.model.CreateTeamProxy;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.MultiplayerTip;
   
   public class LoadingBattleProgressMediator extends MediatorBase
   {
      
      public static const NAME:String = "LoadingBattleProgressMediator";
      
      private var data:Object;
      
      private var _allok:Boolean;
      
      private var _teamLoadingViews:Array = [];
      
      private var _lastTime:int;
      
      private var _time:TextField;
      
      private var _deleted:Boolean;
      
      private var _timeOut:Boolean;
      
      private var _stopListener:Boolean;
      
      private var roomId:String;
      
      private var _onCreateOnlineCopy:Boolean;
      
      private var mt:MultiplayerTip;
      
      private var levo:LevelConfigVO;
      
      private var loadteam:*;
      
      public function LoadingBattleProgressMediator(param1:Object, param2:Object, param3:*)
      {
         this.loadteam = param3;
         this.data = param2;
         super("LoadingBattleProgressMediator",param1);
      }
      
      public function get timeOut() : Boolean
      {
         return _timeOut;
      }
      
      override public function onRegister() : void
      {
         var _loc4_:Object = null;
         var _loc15_:Class = null;
         var _loc11_:MovieClip = null;
         var _loc7_:int = 0;
         var _loc6_:Boolean = false;
         var _loc1_:TeamRoleLoadingViewer = null;
         super.onRegister();
         var _loc9_:Number = 940 / 2 - (data.players.length - 1) * 150 / 2;
         var _loc14_:Number = 400;
         var _loc3_:Class = AssetManager.getIns().getClass("ui","loadingteam");
         var _loc13_:Boolean = false;
         var _loc8_:int = int(data.data.dungeonId);
         var _loc10_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc8_);
         if(_loc10_.isPvP2() || _loc10_.isQc2())
         {
            _loc13_ = true;
            _loc15_ = AssetManager.getIns().getClass("ui","loadingvs");
            _loc11_ = new _loc15_();
            getViewComponent().addChild(_loc11_);
            _loc11_.x = 940 / 2;
            _loc11_.y = 470;
         }
         this.levo = _loc10_;
         var _loc2_:Number = 220;
         var _loc5_:Number = 570;
         _loc7_ = 0;
         while(_loc7_ < data.players.length)
         {
            _loc4_ = data.players[_loc7_];
            if(_loc4_ && (_loc4_.playerId != UserModelManager.getIns().playerUserVo1.userId || _loc13_))
            {
               if(_loc13_)
               {
                  if(_loc7_ < data.players.length / 2)
                  {
                     _loc9_ = _loc2_;
                     _loc2_ -= 150;
                  }
                  else
                  {
                     _loc9_ = _loc5_;
                     _loc5_ += 150;
                  }
               }
               _loc6_ = true;
               if(_loc10_.isPvP2() && _loc4_.playerId != UserModelManager.getIns().playerUserVo1.userId)
               {
                  _loc6_ = false;
               }
               if(this.data.isVideo)
               {
                  _loc6_ = true;
               }
               _loc1_ = new TeamRoleLoadingViewer(getViewComponent() as Sprite,_loc9_,_loc14_,new _loc3_(),_loc6_);
               _loc1_.SetUserVo(_loc4_);
               _loc9_ += 160;
               _teamLoadingViews.push(_loc1_);
            }
            _loc7_++;
         }
         _loc3_ = AssetManager.getIns().getClass("ui","loadingteamCountdown");
         var _loc12_:MovieClip = new _loc3_();
         getViewComponent().addChild(_loc12_);
         _loc12_.x = 837;
         _loc12_.y = 125;
         _time = _loc12_.txt_num;
         _time.text = "90";
         _lastTime = getTimer();
         setTimeout(onTimer,1000);
      }
      
      private function onTimer() : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:MultiplayerTip = null;
         if(_deleted)
         {
            return;
         }
         var _loc1_:int = getTimer();
         _loc1_ = 91 - (_loc1_ - _lastTime) / 1000;
         _time.text = String(_loc1_);
         if(_loc1_ > 0)
         {
            setTimeout(onTimer,1000);
         }
         else
         {
            try
            {
               this.loadteam.stop();
            }
            catch(error:Error)
            {
               SimpleTextLog.getIns().log("---error",error);
            }
            _timeOut = true;
            _loc4_ = GameData.STAGE_WIDTH / 2;
            _loc3_ = GameData.STAGE_HEIGHT / 2;
            _loc2_ = new MultiplayerTip(getViewComponent() as Sprite,_loc4_,_loc3_,onClickBack);
            _loc2_.text = ItemVoManager.getIns().getTipsContentById(234);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc4_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:MultiplayerTip = null;
         if(_timeOut)
         {
            return;
         }
         switch(param1.getName())
         {
            case "onLoadingProgress":
               _loc5_ = true;
               _loc8_ = 0;
               while(_loc8_ < data.players.length)
               {
                  _loc4_ = data.players[_loc8_];
                  if(_loc4_)
                  {
                     if(_loc4_.playerId == param1.getBody().playerId)
                     {
                        _loc4_.percent = param1.getBody().percent;
                     }
                     if(_loc4_.percent != 100)
                     {
                        _loc5_ = false;
                     }
                  }
                  _loc8_++;
               }
               for each(var _loc2_:TeamRoleLoadingViewer in _teamLoadingViews)
               {
                  _loc2_.update();
               }
               if(_loc5_ && _allok)
               {
                  _allok = true;
                  if(data.players[0].playerId == UserModelManager.getIns().playerUserVo1.userId)
                  {
                     facade.sendNotification("NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE");
                  }
               }
               break;
            case "onPlayerLeaveWaitingRoom":
               if(_stopListener == false)
               {
                  _loc9_ = 0;
                  for(; _loc9_ < data.players.length; _loc9_++)
                  {
                     if(data.players[_loc9_] && data.players[_loc9_].playerId == param1.getType())
                     {
                        if(_allok == false)
                        {
                           if(roomId == null)
                           {
                              roomId = param1.getBody().roomId;
                              if(!this._onCreateOnlineCopy)
                              {
                                 _loc7_ = GameData.STAGE_WIDTH / 2;
                                 _loc6_ = GameData.STAGE_HEIGHT / 2;
                                 _loc3_ = new MultiplayerTip(getViewComponent() as Sprite,_loc7_,_loc6_,onClickBack);
                                 _loc3_.text = ItemVoManager.getIns().getTipsContentById(235);
                                 this.mt = _loc3_;
                                 try
                                 {
                                    this.loadteam.stop();
                                 }
                                 catch(error:Error)
                                 {
                                    SimpleTextLog.getIns().log("---error",error);
                                 }
                                 continue;
                              }
                           }
                        }
                     }
                  }
               }
               break;
            case "onCreateOnlineCopy":
               this._onCreateOnlineCopy = true;
               if(this.mt)
               {
                  this.mt.Destroy();
                  this.mt = null;
               }
         }
      }
      
      private function onClickBack(param1:MouseEvent) : void
      {
         SimpleTextLog.getIns().log("onClickBack");
         LoadTeamBattleAssetCmd.readyData = null;
         if(this.levo && (this.levo.isQc() || this.levo.isXzQc()))
         {
            if(GameFrame.current.isPaused)
            {
               GameFrame.current.Resume();
            }
         }
         this.onClose();
      }
      
      public function onClose() : void
      {
         var _loc1_:CreateTeamProxy = null;
         facade.removeMediator("LoadingBattleProgressMediator");
         facade.sendNotification("nfLoadingAssetscomplete");
         facade.sendNotification("NF_EXIT_PREPARE_onBack");
         if(roomId != null)
         {
            _loc1_ = new CreateTeamProxy();
            _loc1_.exitRoom({"roomId":roomId});
            roomId = null;
         }
         facade.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
         CommandModelManager.exitBattle();
         CommandModelManager.gtoToLastTown();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["onLoadingProgress","onPlayerLeaveWaitingRoom","onCreateOnlineCopy"];
      }
      
      override public function onRemove() : void
      {
         var _loc1_:TeamRoleLoadingViewer = null;
         _deleted = true;
         if(_teamLoadingViews)
         {
            while(_teamLoadingViews.length > 0)
            {
               _loc1_ = _teamLoadingViews.shift();
               _loc1_.Destroy();
            }
         }
         var _loc2_:Sprite = getViewComponent() as Sprite;
         if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
         {
            _loc2_.parent.removeChild(_loc2_);
         }
      }
      
      public function stopListenExitRoom() : void
      {
         _stopListener = true;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "left";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

