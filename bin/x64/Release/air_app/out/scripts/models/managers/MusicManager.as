package models.managers
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Singleton;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import models.vo.GameDataSystemData;
   import modules.systemSet.model.SystemVo;
   
   public class MusicManager extends Singleton
   {
      
      private var curBg:Sound;
      
      private var curBgChannel:SoundChannel;
      
      private var curBgVom:Number = 0.5;
      
      private var curEffect:Sound;
      
      private var curEffectChannel:SoundChannel;
      
      public var curEffectVom:Number = 1;
      
      private var curSkill:Sound;
      
      private var curSkillChannel:SoundChannel;
      
      private var curHitVom:Number = 1;
      
      private var _isCloseVom:Boolean = false;
      
      private var _soundEffectDict:Dictionary = new Dictionary();
      
      private var systemVo:SystemVo;
      
      private var _currentUrl:String;
      
      private var _lastBgUrl:Array;
      
      public function MusicManager()
      {
         super();
         _lastBgUrl = [];
      }
      
      public static function getIns() : MusicManager
      {
         return Singleton.getIns(MusicManager);
      }
      
      public function loadBgXinshou() : void
      {
         AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl("music/bg/No_2-3.swf"),"sound",onBgComplete);
      }
      
      private function onBgComplete(... rest) : void
      {
         if(curBgChannel)
         {
            curBgChannel.stop();
         }
         var _loc2_:AssetItem = rest[0];
         var _loc3_:String = "music";
         var _loc4_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition(_loc3_) as Class;
         curBg = new _loc4_() as Sound;
         curBgChannel = curBg.play(0,9999);
         this.setBgVom(this.curBgVom);
         _currentUrl = _loc2_.url;
      }
      
      public function loadBgMenu() : void
      {
         var _loc1_:String = AssetsURL.getAssetsUrl("music/bg/menu.swf");
         if(_currentUrl == _loc1_)
         {
            return;
         }
         loadBgByFullUrl(_loc1_);
      }
      
      public function stopBg() : void
      {
         if(curBgChannel)
         {
            curBgChannel.stop();
         }
         _currentUrl = null;
      }
      
      public function loadBgByStageName(param1:String) : void
      {
         loadBgByFullUrl(AssetsURL.getAssetsUrl(param1));
         AssetManager.getIns().addBattleByUrl(AssetsURL.getAssetsUrl(param1));
      }
      
      public function loadBgByFullUrl(param1:String) : void
      {
         AssetManager.getIns().loadAsset(param1,"sound",onBgComplete,null,0,1);
         _lastBgUrl.push(param1);
      }
      
      public function backToPrev() : void
      {
         loadBgByFullUrl(_lastBgUrl[_lastBgUrl.length - 2]);
      }
      
      public function initVom(param1:Number, param2:Number, param3:Number) : void
      {
         this.curBgVom = param1;
         this.curEffectVom = param2;
         this.curHitVom = param3;
         setBgVom(param1);
         setEffectVom(param2);
         setHitVom(param3);
      }
      
      public function setBgVom(param1:Number) : void
      {
         if(_isCloseVom)
         {
            if(param1 > 0)
            {
               this.curBgVom = param1;
               this.setVom(curBgChannel,0);
               return;
            }
         }
         this.curBgVom = param1;
         this.setVom(curBgChannel,param1);
      }
      
      public function setEffectVom(param1:Number) : void
      {
         if(_isCloseVom)
         {
            if(param1 > 0)
            {
               this.curEffectVom = param1;
               this.setVom(curEffectChannel,0);
               return;
            }
         }
         this.curEffectVom = param1;
         this.setVom(curEffectChannel,param1);
      }
      
      public function setHitVom(param1:Number) : void
      {
         if(_isCloseVom)
         {
            if(param1 > 0)
            {
               this.curHitVom = param1;
               this.setVom(curEffectChannel,0);
               return;
            }
         }
         this.curHitVom = param1;
         this.setVom(curEffectChannel,param1);
      }
      
      public function setVom(param1:SoundChannel, param2:Number) : void
      {
         var _loc3_:SoundTransform = null;
         if(param1)
         {
            _loc3_ = param1.soundTransform;
            if(_loc3_)
            {
               _loc3_.volume = param2;
               param1.soundTransform = _loc3_;
            }
         }
      }
      
      public function get isCloseVom() : Boolean
      {
         return _isCloseVom;
      }
      
      public function set isCloseVom(param1:Boolean) : void
      {
         if(_isCloseVom == param1)
         {
            return;
         }
         _isCloseVom = param1;
         systemVo = GameDataSystemData.systemData.readSo();
         if(param1)
         {
            this.setVom(curBgChannel,0);
            this.setVom(curEffectChannel,0);
         }
         else
         {
            this.setVom(curBgChannel,this.curBgVom);
            this.setVom(curEffectChannel,this.curEffectVom);
         }
         GameDataSystemData.systemData.writeSo(systemVo);
      }
      
      public function removeSoud(param1:String) : void
      {
         if(_soundEffectDict[param1])
         {
            _soundEffectDict[param1] = null;
         }
      }
      
      public function playSoundEffect(param1:String, param2:String) : SoundChannel
      {
         var _loc3_:AssetItem = null;
         var _loc4_:Class = null;
         if(param1 == null)
         {
            return null;
         }
         if(!_soundEffectDict[param1])
         {
            _loc3_ = AssetManager.getIns().getAsset(param1);
            if(_loc3_)
            {
               if(!_loc3_.isRemove && _loc3_.isReady)
               {
                  _soundEffectDict[param1] = _loc3_;
               }
               else
               {
                  _loc3_.destory();
               }
            }
         }
         if(_soundEffectDict[param1])
         {
            _loc3_ = _soundEffectDict[param1];
            try
            {
               _loc4_ = _loc3_.loaderInfo.applicationDomain.getDefinition(param2) as Class;
            }
            catch(error:Error)
            {
               return null;
            }
            curEffect = new _loc4_() as Sound;
            curEffectChannel = curEffect.play();
            if(param2 == "hit")
            {
               this.setHitVom(this.curHitVom);
            }
            else
            {
               this.setEffectVom(this.curEffectVom);
            }
            return curEffectChannel;
         }
         AssetManager.getIns().loadAsset(param1,"sound",onEfComplete,null,0,0,{"url":param1});
         return null;
      }
      
      public function playSoundEffectByUrl(param1:String) : SoundChannel
      {
         var mySound:Sound;
         var soundFile:URLRequest;
         var s:MusicManager;
         var url:String = param1;
         var onSoundLoaded:* = function(param1:Event):void
         {
            trace("声音加载完成，可以播放了。");
            var _loc2_:SoundChannel = mySound.play();
            s.setVom(_loc2_,s.curEffectVom);
         };
         if(url == null)
         {
            return null;
         }
         mySound = new Sound();
         soundFile = new URLRequest(url);
         mySound.load(soundFile);
         mySound.addEventListener("complete",onSoundLoaded);
         s = this;
         return null;
      }
      
      public function playLoopSoundEffect(param1:String, param2:String) : SoundChannel
      {
         var _loc3_:AssetItem = null;
         var _loc4_:Class = null;
         if(!_soundEffectDict[param1])
         {
            _loc3_ = AssetManager.getIns().getAsset(param1);
            if(_loc3_ && !_loc3_.isRemove && _loc3_.isReady)
            {
               _soundEffectDict[param1] = _loc3_;
            }
            else if(_loc3_)
            {
               _loc3_.destory();
            }
         }
         _loc3_ = _soundEffectDict[param1];
         try
         {
            _loc4_ = _loc3_.loaderInfo.applicationDomain.getDefinition(param2) as Class;
         }
         catch(error:Error)
         {
            return null;
         }
         curEffect = new _loc4_() as Sound;
         curEffectChannel = curEffect.play(0,99999);
         this.setEffectVom(this.curEffectVom);
         return curEffectChannel;
      }
      
      private function onEfComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _soundEffectDict[_loc2_.param.url] = _loc2_;
      }
      
      public function clearSoundEffect() : void
      {
         for(var _loc1_:String in _soundEffectDict)
         {
            delete _soundEffectDict[_loc1_];
         }
      }
   }
}

