package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.SeverStoreManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.CGModelManager;
   import models.managers.MusicManager;
   import models.vo.UserVO;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.IMediator;
   import xingdou.MazeDungeonManager;
   
   public class BossDialogueEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _text:TextField;
      
      private var _dialogArr:Array;
      
      private var _over:Boolean;
      
      private var _contentAnimation:MovieClip;
      
      private var _frame:int = 1;
      
      private var _currDialog:Object;
      
      private var mySound:Sound;
      
      private var myChannel:SoundChannel;
      
      private var _hasEnter:Boolean;
      
      private var _pausePos:Number = 0;
      
      public function BossDialogueEntity(param1:ObjectVO)
      {
         this._objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         var _loc1_:String = this._objectVo.properties.background;
         if(_loc1_.indexOf("map.") <= -1)
         {
            AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl(_loc1_),"pic");
         }
         EventManager.on("evt_deactive_tip",this.onDeactive);
      }
      
      protected function onSoundLoaded(param1:Event) : void
      {
         myChannel = mySound.play(_pausePos);
         myChannel.addEventListener("soundComplete",this.onSOundPlayComplete);
         MusicManager.getIns().setVom(myChannel,MusicManager.getIns().curEffectVom);
      }
      
      protected function onSOundPlayComplete(param1:Event) : void
      {
         if(myChannel)
         {
            myChannel.removeEventListener("soundComplete",this.onSOundPlayComplete);
         }
         if(this._currDialog.autoNext)
         {
            onKeyUp(null);
         }
      }
      
      private function show() : void
      {
         var _loc15_:String = null;
         var _loc6_:String = null;
         var _loc16_:AssetItem = null;
         var _loc1_:Class = null;
         var _loc17_:Array = null;
         var _loc3_:UserVO = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:Object = null;
         var _loc18_:int = 0;
         var _loc5_:String = null;
         var _loc14_:String = this._objectVo.properties.background;
         if(_loc14_.indexOf("map.") <= -1)
         {
            AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl(_loc14_),"pic",this.onBgPicLoadComplete);
         }
         if(this._objectVo.properties.pauseGame)
         {
            GameFrame.current.Pause();
            GameFrame.current.AddPause();
         }
         GameData.stage.addEventListener("keyDown",this.onKeyDown);
         GameData.stage.addEventListener("keyUp",this.onKeyUp);
         var _loc13_:String = this._objectVo.properties.contentAnimation;
         if(_loc13_)
         {
            if(_loc13_.indexOf("map.") > -1)
            {
               _loc15_ = _loc13_.slice(4);
               _loc6_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               if(GameFrame.battleModelManager.levelInfo.Config.swfURL)
               {
                  _loc6_ = GameFrame.battleModelManager.levelInfo.Config.swfURL;
               }
               _loc6_ = AssetsURL.getMapURL(_loc6_) + ".swf";
               _loc16_ = AssetManager.getIns().getAsset(_loc6_);
               _loc1_ = _loc16_.getClass(_loc15_) as Class;
               this._contentAnimation = new _loc1_();
               this._contentAnimation.gotoAndStop(1);
               this._contentAnimation.mouseEnabled = this._contentAnimation.mouseChildren = false;
               this.gameObject.addChild(this._contentAnimation);
            }
         }
         var _loc19_:Object = CGModelManager.getIns().getTableByName("Talk");
         var _loc7_:String = this._objectVo.properties.dialogIds;
         var _loc2_:RegExp = /\[(\d+(?:,\d+)*)\]/;
         var _loc11_:Boolean = _loc2_.test(_loc7_);
         if(_loc11_)
         {
            _loc17_ = _loc7_.match(_loc2_)[1].split(",");
            if(GameFrame.battleModelManager.levelInfo)
            {
               _loc10_ = 0;
               while(_loc10_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc3_ = GameFrame.battleModelManager.levelInfo.users[_loc10_] as UserVO;
                  if(_loc3_ && _loc3_.isDie == false && _loc3_.isNotJoinBattle == false)
                  {
                     _loc9_ = MazeDungeonManager.getIns().GetCareer(_loc3_.charId);
                     break;
                  }
                  _loc10_++;
               }
            }
            _loc8_ = 0;
            while(_loc8_ < _loc17_.length)
            {
               _loc12_ = _loc19_[_loc17_[_loc8_]];
               if(_loc12_.roleType == _loc9_)
               {
                  _loc7_ = _loc7_.replace(_loc2_,_loc17_[_loc8_]);
                  break;
               }
               _loc8_++;
            }
         }
         _dialogArr = _loc7_.split(";");
         _loc18_ = 0;
         while(_loc18_ < _dialogArr.length)
         {
            _loc5_ = _dialogArr[_loc18_];
            _dialogArr[_loc18_] = _loc19_[_loc5_];
            _loc18_++;
         }
         var _loc4_:Object = JSON.parse(this._objectVo.properties.textFieldParam);
         _text = createTextField(_loc4_.x,_loc4_.y,_loc4_.width,"center",_loc4_.size,_loc4_.color);
         this.gameObject.addChild(_text);
         nextDialog();
      }
      
      private function onDeactive(param1:Object) : void
      {
         var _loc2_:Boolean = Boolean(param1.v);
         if(_loc2_)
         {
            if(myChannel)
            {
               _pausePos = myChannel.position;
               myChannel.removeEventListener("soundComplete",this.onSOundPlayComplete);
               myChannel.stop();
               myChannel = null;
            }
         }
         else if(_pausePos > 0)
         {
            onSoundLoaded(null);
            _pausePos = -1;
         }
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1 && param1.keyCode != 74)
         {
            return;
         }
         if(_over)
         {
            saveHasTalked(true);
            removeSound();
            finish();
            return;
         }
         nextDialog();
      }
      
      private function finish() : void
      {
         var _loc2_:Array = null;
         var _loc3_:GameObject = null;
         this.gameObject.Destroy();
         if(this._objectVo.properties.onTalkCompleteTriggerNames)
         {
            _loc2_ = String(this._objectVo.properties.onTalkCompleteTriggerNames).split(";");
            for each(var _loc1_:String in _loc2_)
            {
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc3_)
               {
                  _loc3_.TriggerInPlay(this.gameObject);
                  _loc3_.TriggerIn(this.gameObject);
               }
            }
         }
      }
      
      private function nextDialog() : void
      {
         var _loc1_:Object = _dialogArr.shift();
         this._currDialog = _loc1_;
         var _loc2_:String = _loc1_.content;
         this._text.htmlText = _loc2_;
         if(_dialogArr.length == 0)
         {
            _over = true;
         }
         if(_contentAnimation)
         {
            _contentAnimation.gotoAndStop(_frame + "");
         }
         _pausePos = 0;
         removeSound();
         mySound = new Sound();
         mySound.addEventListener("complete",onSoundLoaded);
         var _loc3_:URLRequest = new URLRequest(AssetsURL.getAssetsUrl(_loc1_.voiceURL));
         mySound.load(_loc3_);
         SimpleTextLog.getIns().log2("soundFile=" + _loc3_);
         _frame = _frame + 1;
      }
      
      private function removeSound() : void
      {
         if(mySound)
         {
            mySound.removeEventListener("complete",this.onSoundLoaded);
            mySound = null;
         }
         if(myChannel)
         {
            myChannel.removeEventListener("soundComplete",this.onSOundPlayComplete);
            myChannel.stop();
            myChannel = null;
         }
      }
      
      private function onBgPicLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         this.gameObject.addChild(_loc2_.bitmap);
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc9_:TextField = new TextField();
         _loc9_.selectable = false;
         _loc9_.mouseEnabled = false;
         _loc9_.autoSize = "center";
         _loc9_.x = param1;
         _loc9_.y = param2;
         _loc9_.width = param3;
         var _loc8_:TextFormat = new TextFormat();
         _loc9_.embedFonts = true;
         _loc8_.leading = param7;
         _loc8_.font = TextManager.fonts[TextManager.fontName];
         _loc8_.size = param5;
         _loc8_.align = param4;
         _loc8_.color = param6;
         _loc9_.defaultTextFormat = _loc8_;
         return _loc9_;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
            {
               onEnter();
            }
         }
      }
      
      private function onEnter() : void
      {
         if(this._hasEnter)
         {
            return;
         }
         if(this.getHasTalked())
         {
            this.finish();
            return;
         }
         this._hasEnter = true;
         var _loc1_:IMediator = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer");
         _loc1_.getViewComponent().addChild(this.gameObject);
         this.gameObject.setPositionXY(0,0);
         this.show();
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(this._contentAnimation)
         {
            this._contentAnimation.stop();
            this._contentAnimation = null;
         }
         if(this._objectVo.properties.pauseGame)
         {
            GameFrame.current.RmovePause();
            GameFrame.current.Resume();
         }
         if(GameFrame.current && GameFrame.current.noAdvance)
         {
            GameFrame.current.NoAdvance(false);
         }
         GameData.stage.removeEventListener("keyDown",this.onKeyDown);
         GameData.stage.removeEventListener("keyUp",this.onKeyUp);
         EventManager.off("evt_deactive_tip",this.onDeactive);
      }
      
      private function getHasTalked() : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:Date = null;
         var _loc1_:Date = null;
         if(this._objectVo.properties.pass)
         {
            return true;
         }
         if(GameData.uid == 1636256898)
         {
            return false;
         }
         var _loc6_:Boolean = false;
         var _loc4_:Object = SeverStoreManager.getIns().getBossDialog();
         if(_loc4_)
         {
            _loc3_ = Number(_loc4_[BattleModelManager.getIns().levelInfo.Config.id]);
            if(_loc3_ > 0)
            {
               _loc2_ = GameData.serverTime;
               _loc5_ = new Date(_loc3_);
               _loc1_ = new Date(_loc2_);
               if(_loc5_.getFullYear() == _loc1_.getFullYear() && _loc5_.getMonth() == _loc1_.getMonth() && _loc5_.getDate() == _loc1_.getDate())
               {
                  _loc6_ = true;
               }
            }
         }
         return _loc6_;
      }
      
      private function saveHasTalked(param1:Boolean) : void
      {
         var _loc3_:Object = SeverStoreManager.getIns().getBossDialog();
         var _loc2_:Number = GameData.serverTime;
         _loc3_[BattleModelManager.getIns().levelInfo.Config.id] = param1 ? _loc2_ : 0;
         SeverStoreManager.getIns().saveBossDialog();
      }
   }
}

