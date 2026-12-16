package com.wdcgame.display.components
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.BitmapMovieClip;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.wui.components.Component;
   import dragonBones.Armature;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.system.ApplicationDomain;
   import localfix.LocalDailyFourUI;
   import localfix.LocalDemonTowerUI;
   import localfix.LocalPetTrialUI;
   import models.managers.DateModelManager;
   import models.managers.DragonBoneManager;
   import models.proxys.DragonBone13Loader;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class BuffEffectEntity extends Component implements IAnimatable
   {
      
      public static const DESTROY:String = "destroy";
      
      private static const _isNew:Boolean = true;
      
      protected var _effBMc:BitmapMovieClip;
      
      protected var _effMc:MovieClipAni;
      
      private var _buffvo:BuffVO;
      
      private var _isIcon:Boolean;
      
      private var _effMcS:Array = [];
      
      private var _delayDelete:Boolean;
      
      private var res:ManResourceVO;
      
      private var _isPlaying:Boolean;
      
      private var loadClass:ApplicationDomain;
      
      private var _armature:Armature;
      
      private var url:String;
      
      private var _index:int = -1;
      
      private var _currAnimationName:String;
      
      private var currInd:int = 1;
      
      public function BuffEffectEntity(param1:BuffVO, param2:Boolean = false)
      {
         super();
         this._isIcon = param2;
         _buffvo = param1;
         if(this._isIcon)
         {
            this.addEventListener("mouseOver",onTips);
         }
         else
         {
            this.mouseChildren = this.mouseEnabled = false;
         }
         _effMcS.push(null);
         _effMcS.push(null);
         _effMcS.push(null);
         loadAsset();
      }
      
      protected function onTips(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:BuffSceneConfigVo = null;
         var _loc7_:Array = null;
         var _loc6_:String = null;
         var _loc5_:Number = NaN;
         var _loc2_:String = null;
         if(this._buffvo.sceneBuffId > 0)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(this._buffvo.sceneBuffId,"BuffScene") as BuffSceneConfigVo;
            if(_loc3_.isParameter)
            {
               _loc7_ = Unify.getArrayByStringAndLabels(_loc3_.describe,["{Effect}","{time}"]);
               if(_loc3_.isPercent == 1)
               {
                  _loc6_ = _loc3_.buffEffect * 100 + "%";
               }
               else
               {
                  _loc6_ = _loc3_.buffEffect + "";
               }
               _loc5_ = this._buffvo.totalTime - this._buffvo.nowTime;
               _loc2_ = DateModelManager.getIns().getTimeStringByNumber(_loc5_);
               _loc4_ = _loc7_[0] + _loc6_ + _loc7_[1] + _loc2_;
            }
            else
            {
               _loc4_ = _loc3_.describe;
            }
         }
         else
         {
            _loc4_ = this._buffvo.config.describe;
         }
         TipsManager.getIns().showSimple(_loc4_,this);
      }
      
      private function loadAsset() : void
      {
         if(LocalDailyFourUI.skipEffect(this._buffvo,this._isIcon))
         {
            return;
         }
         if(LocalDemonTowerUI.skipEffect(this._buffvo,this._isIcon))
         {
            return;
         }
         if(LocalPetTrialUI.skipEffect(this._buffvo,this._isIcon))
         {
            return;
         }
         var _loc4_:String = null;
         var _loc3_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
         var _loc2_:AssetManager = AssetManager.getIns();
         if(this._isIcon)
         {
            _loc4_ = _loc5_.getBuffIcon2Url();
            _loc2_.loadAsset(_loc4_,"pic",onBuffIconLoadComplete);
         }
         else
         {
            _loc4_ = _loc5_.getBuffBattleUrl();
            if(_loc5_.battle == null || _loc5_.battle == "")
            {
               return;
            }
            _loc3_ = _loc5_.resourceType == 41;
            _loc1_ = _loc5_.resourceType == 13;
            if(_loc3_)
            {
               _loc2_.loadAsset(_loc4_,"swf",onBuffEffectSwfLoadComplete);
            }
            else if(_loc1_)
            {
               this.url = _loc4_;
               if(!DragonBoneManager.getIns().hasBuff(this.url))
               {
                  new DragonBone13Loader(_loc4_,this.onBuffDragonLoadComplete);
               }
               else
               {
                  this.onBuffDragonLoadComplete();
               }
            }
            else
            {
               _loc2_.loadAsset(_loc4_,"bytes",onBuffEffectLoadComplete);
            }
         }
      }
      
      private function onBuffDragonLoadComplete() : void
      {
         if(Deleted || !_buffvo)
         {
            return;
         }
         var _loc1_:ResourceVO = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
         this._armature = DragonBoneManager.getIns().getBuff(_loc1_.getBuffBattleUrl());
         if(this._armature.animation.hasAnimation("idle1"))
         {
            this._armature.animation.gotoAndPlay("idle1");
         }
         else
         {
            this._armature.animation.gotoAndPlay("idle");
         }
         this.addChild(this._armature.display as DisplayObject);
         GameFrame.juggler2.add(this);
         if(this._armature.animation.hasAnimation("dead"))
         {
            this._index = 1;
         }
         if(_currAnimationName)
         {
            this._armature.animation.gotoAndPlay(_currAnimationName);
         }
      }
      
      public function get ID() : int
      {
         return _buffvo.id;
      }
      
      protected function onBuffIconLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap;
         AssetManager.getIns().addBattle(_loc2_);
         addChild(new Bitmap(_loc2_.bitmap.bitmapData));
      }
      
      protected function onBuffEffectLoadComplete(... rest) : void
      {
         if(!_buffvo)
         {
            return;
         }
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.url,_loc2_.data,11,onEffectReady);
      }
      
      protected function onBuffEffectSwfLoadComplete(... rest) : void
      {
         var _loc2_:Class = null;
         var _loc3_:MovieClipAni = null;
         if(!_buffvo || Deleted)
         {
            return;
         }
         var _loc6_:ResourceVO = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
         var _loc5_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc5_);
         if(this._buffvo && this._buffvo.Deleted)
         {
            return;
         }
         this.loadClass = _loc5_.loaderInfo.applicationDomain;
         var _loc4_:Boolean = true;
         if(_buffvo.interval == 0 && _buffvo.config.totalTime == 0)
         {
            _loc4_ = false;
         }
         this.res = res;
         try
         {
            _loc2_ = this.loadClass.getDefinition("ef1") as Class;
         }
         catch(error:Error)
         {
         }
         if(_loc2_)
         {
            _loc3_ = new MovieClipAni(_loc2_,false);
            _effMcS[0] = _loc3_;
         }
         _loc2_ = this.loadClass.getDefinition("ef") as Class;
         _loc3_ = new MovieClipAni(_loc2_,_loc4_);
         _effMcS[1] = _loc3_;
         _loc2_ = null;
         try
         {
            _loc2_ = this.loadClass.getDefinition("ef2") as Class;
         }
         catch(error:Error)
         {
         }
         if(_loc2_)
         {
            _loc3_ = new MovieClipAni(_loc2_,false);
            _effMcS[2] = _loc3_;
         }
         if(_effMcS[0] != null)
         {
            playMc(0);
         }
         else
         {
            playMc(1);
         }
         if(false)
         {
            GameFrame.juggler.add(this);
         }
         else
         {
            GameFrame.juggler2.add(this);
         }
      }
      
      private function onEffectReady(param1:ManResourceVO) : void
      {
         var _loc2_:Vector.<Texture> = undefined;
         var _loc3_:BitmapMovieClip = null;
         _loc3_ = null;
         if(!_buffvo || Deleted)
         {
            return;
         }
         if(this._buffvo && this._buffvo.Deleted)
         {
            return;
         }
         var _loc4_:int = 1;
         if(_buffvo.interval == 0 && _buffvo.config.totalTime == 0)
         {
            _loc4_ = 2;
         }
         this.res = param1;
         _loc2_ = param1.getTexturesByName("ef1");
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc3_ = new BitmapMovieClip(_loc2_,0);
            _effMcS[0] = _loc3_;
         }
         _loc2_ = param1.getTexturesByName("ef");
         _loc3_ = new BitmapMovieClip(_loc2_,_loc4_);
         _effMcS[1] = _loc3_;
         _loc2_ = param1.getTexturesByName("ef2");
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc3_ = new BitmapMovieClip(_loc2_,0);
            _effMcS[2] = _loc3_;
         }
         if(_effMcS[0] != null)
         {
            playMc(0);
         }
         else
         {
            playMc(1);
         }
         if(false)
         {
            GameFrame.juggler.add(this);
         }
         else
         {
            GameFrame.juggler2.add(this);
         }
      }
      
      private function playMc(param1:int) : void
      {
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
         if(this.loadClass)
         {
            _effMc = _effMcS[param1];
            _effMc.Play();
            addChild(_effMc.display);
            if(_loc2_ && _loc2_.scale != 1)
            {
               _effMc.display.scaleX = _effMc.display.scaleY = _loc2_.scale;
            }
         }
         else
         {
            _effBMc = _effMcS[param1];
            if(false)
            {
               _effBMc.Play();
            }
            else
            {
               _effBMc.Play2();
            }
            addChild(_effBMc);
            if(_loc2_ && _loc2_.scale != 1)
            {
               _effBMc.scaleX = _effBMc.scaleY = _loc2_.scale;
            }
         }
      }
      
      override public function Destroy() : void
      {
         if(_effBMc)
         {
            _effBMc.Stop();
            _effBMc = null;
         }
         if(_effMc)
         {
            _effMc.Stop();
            _effMc.destroy();
            _effMc = null;
         }
         this.removeEventListener("mouseOver",onTips);
         if(_effMcS[2] != null)
         {
            _delayDelete = true;
            playMc(2);
         }
         else if(this._index > 0)
         {
            _delayDelete = true;
            this._armature.animation.gotoAndPlay("dead");
         }
         else
         {
            super.Destroy();
            if(false)
            {
               GameFrame.juggler.remove(this);
            }
            else
            {
               GameFrame.juggler2.remove(this);
            }
            if(this._armature)
            {
               DragonBoneManager.getIns().putBuff(this.url,this._armature);
               this._armature = null;
            }
         }
         if(!_delayDelete)
         {
            _buffvo = null;
         }
      }
      
      public function get isFront() : Boolean
      {
         return false;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_effBMc)
         {
            if(_effBMc.isComplete)
            {
               if(_delayDelete)
               {
                  super.Destroy();
                  if(false)
                  {
                     GameFrame.juggler.remove(this);
                  }
                  else
                  {
                     GameFrame.juggler2.remove(this);
                  }
                  _buffvo = null;
               }
               else
               {
                  playMc(1);
               }
            }
         }
         if(_effMc)
         {
            if(_effMc.isComplete)
            {
               if(_delayDelete)
               {
                  super.Destroy();
                  if(false)
                  {
                     GameFrame.juggler.remove(this);
                  }
                  else
                  {
                     GameFrame.juggler2.remove(this);
                  }
                  _buffvo = null;
               }
               else
               {
                  playMc(1);
               }
            }
         }
         if(this._index > 0 && this._delayDelete)
         {
            if(this._armature && this._armature.animation.isComplete)
            {
               super.Destroy();
               if(false)
               {
                  GameFrame.juggler.remove(this);
               }
               else
               {
                  GameFrame.juggler2.remove(this);
               }
               if(this._armature)
               {
                  DragonBoneManager.getIns().putBuff(this.url,this._armature);
                  this._armature = null;
               }
               return;
            }
         }
         if(this._armature)
         {
            try
            {
               this._armature.advanceTime(param1);
            }
            catch(error:Error)
            {
               SimpleTextLog.getIns().log(error);
            }
         }
         if(Deleted || !this._buffvo)
         {
            return;
         }
         if(this._buffvo.type == 125)
         {
            _loc2_ = 1;
            if(this._buffvo.childrens)
            {
               _loc2_ += this._buffvo.childrens.length;
            }
            if(currInd != _loc2_)
            {
               currInd = _loc2_;
               PlayAnimation("idle" + _loc2_);
            }
         }
      }
      
      public function PlayEff(param1:String) : void
      {
         var _loc2_:Vector.<Texture> = undefined;
         var _loc5_:BitmapMovieClip = null;
         var _loc6_:ResourceVO = null;
         var _loc3_:Class = null;
         var _loc4_:MovieClipAni = null;
         _loc6_ = null;
         if(_isPlaying)
         {
            return;
         }
         this._isPlaying = true;
         if(!this.loadClass)
         {
            if(_effBMc)
            {
               _effBMc.Stop();
            }
            _delayDelete = true;
            _loc2_ = new Vector.<Texture>();
            if(res)
            {
               _loc2_ = res.getTexturesByName(param1);
            }
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc5_ = new BitmapMovieClip(_loc2_,0);
               _loc5_.Play();
               addChild(_loc5_);
               this._effBMc = _loc5_;
               _loc6_ = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
               if(_loc6_ && _loc6_.scale != 1)
               {
                  _effBMc.scaleX = _effBMc.scaleY = _loc6_.scale;
               }
            }
         }
         else
         {
            if(_effMc)
            {
               _effMc.Stop();
               if(_effMc.display && _effMc.display.parent && _effMc.display.parent.contains(_effMc.display))
               {
                  _effMc.display.parent.removeChild(_effMc.display);
               }
            }
            _delayDelete = true;
            try
            {
               _loc3_ = this.loadClass.getDefinition(param1) as Class;
            }
            catch(error:Error)
            {
            }
            if(_loc3_)
            {
               _loc4_ = new MovieClipAni(_loc3_,false);
               _loc4_.Play();
               addChild(_loc4_.display);
               this._effMc = _loc4_;
               _loc6_ = ResourceManager.getIns().getResourceByID(_buffvo.config.resourceId);
               if(_loc6_ && _loc6_.scale != 1)
               {
                  _effMc.display.scaleX = _effMc.display.scaleY = _loc6_.scale;
               }
            }
         }
      }
      
      public function PlayAnimation(param1:String) : void
      {
         _currAnimationName = param1;
         if(this._armature)
         {
            this._armature.animation.gotoAndPlay(param1);
         }
      }
   }
}

