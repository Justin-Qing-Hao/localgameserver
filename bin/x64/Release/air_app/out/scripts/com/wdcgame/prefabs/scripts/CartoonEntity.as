package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.net.SharedObject;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.DateModelManager;
   
   public class CartoonEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var linkArr:Array;
      
      private var _nowMc:MovieClip;
      
      private var onPlayerCompleteExit:Object;
      
      private var objmouseEnabled:Boolean;
      
      private var assetUrl:String;
      
      private var isActive:Boolean;
      
      private var onPlayerCompleteDestroy:Boolean;
      
      private var so:SharedObject;
      
      public function CartoonEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         var _loc1_:Object = null;
         super.Awake();
         linkArr = objectVo.properties.assetLinks.split("|");
         _loc3_ = 0;
         while(_loc3_ < linkArr.length)
         {
            linkArr[_loc3_] = linkArr[_loc3_].split(".");
            _loc3_++;
         }
         onPlayerCompleteExit = false;
         if(this.objectVo.properties.hasOwnProperty("onPlayerCompleteExit"))
         {
            onPlayerCompleteExit = this.objectVo.properties.onPlayerCompleteExit;
         }
         onPlayerCompleteDestroy = false;
         if(this.objectVo.properties.hasOwnProperty("onPlayerCompleteDestroy"))
         {
            onPlayerCompleteDestroy = this.objectVo.properties.onPlayerCompleteDestroy;
         }
         this.isActive = false;
         if(this.objectVo.properties.hasOwnProperty("active"))
         {
            this.isActive = this.objectVo.properties.active;
         }
         if(objectVo.properties.assetUrl)
         {
            this.assetUrl = objectVo.properties.assetUrl;
            _loc2_ = true;
            if(this.objectVo.properties.checkShow)
            {
               this.so = SharedObject.getLocal(this.assetUrl);
               _loc1_ = this.so.data;
               if(_loc1_.date == DateModelManager.getIns().getFullDate())
               {
                  _loc2_ = false;
                  this.onComplete();
               }
            }
            if(_loc2_)
            {
               AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl(this.assetUrl),"swf",onLoadComplete);
            }
         }
      }
      
      private function onLoadComplete(... rest) : void
      {
         if(this.isActive)
         {
            this.showCartoon();
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         removeCartoon();
         if(linkArr.length > 0)
         {
            showCartoon();
         }
         else
         {
            GameFrame.stage.removeEventListener("click",onClick);
            this.gameObject.SendMessage("onPlayerComplete",null);
         }
      }
      
      private function removeCartoon() : void
      {
         if(_nowMc && _nowMc.parent && _nowMc.parent.contains(_nowMc))
         {
            _nowMc.parent.removeChild(_nowMc);
            _nowMc = null;
         }
      }
      
      private function showCartoon() : void
      {
         var c:Class;
         var link:String;
         var mapurl:String;
         var mapassetitem:AssetItem;
         var assb:Array = linkArr.shift();
         if(assb[0] == "map")
         {
            if(this.objectVo.properties.pauseGame)
            {
               GameFrame.current.Pause();
            }
            mapurl = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            mapurl = AssetsURL.getMapURL(mapurl) + ".swf";
            mapassetitem = AssetManager.getIns().getAsset(mapurl);
            c = mapassetitem.getClass(assb[1]) as Class;
            _nowMc = new c();
            _nowMc.useHandCursor = true;
            if(objmouseEnabled)
            {
               this._nowMc.buttonMode = true;
            }
            _nowMc.x = 940 / 2;
            _nowMc.y = 590 / 2;
            GameFrame.stage.addChild(_nowMc);
            if(_nowMc.btn_skip)
            {
               _nowMc.btn_skip.addEventListener("click",this.onBtnSkip);
            }
            if(onPlayerCompleteExit)
            {
               _nowMc.addFrameScript(_nowMc.totalFrames - 1,function():void
               {
                  onClick(null);
               });
            }
         }
         else
         {
            this.playComic(assb);
         }
      }
      
      private function playComic(param1:Array) : void
      {
         var c:Class;
         var link:String;
         var mapurl:String;
         var mapassetitem:AssetItem;
         var save:Object;
         var assb:Array = param1;
         if(this.objectVo.properties.noAdvance)
         {
            GameFrame.current.NoAdvance();
         }
         mapurl = AssetsURL.getAssetsUrl(this.assetUrl);
         mapassetitem = AssetManager.getIns().getAsset(mapurl);
         if(!mapassetitem)
         {
            return;
         }
         c = mapassetitem.getClass(assb[0]) as Class;
         _nowMc = new c();
         _nowMc.useHandCursor = true;
         if(objmouseEnabled)
         {
            this._nowMc.buttonMode = true;
         }
         _nowMc.x = 0;
         _nowMc.y = 0;
         GameFrame.stage.addChild(_nowMc);
         if(_nowMc.btn_skip)
         {
            _nowMc.btn_skip.addEventListener("click",this.onBtnSkip);
         }
         if(onPlayerCompleteExit)
         {
            _nowMc.addFrameScript(_nowMc.totalFrames - 1,function():void
            {
               onClick(null);
            });
         }
         if(onPlayerCompleteDestroy)
         {
            _nowMc.addFrameScript(_nowMc.totalFrames - 1,function():void
            {
               onComplete();
            });
         }
         mapassetitem.destory();
         setTimeout(this.send1,1000);
         if(_nowMc.btn_show)
         {
            this.so = SharedObject.getLocal(this.assetUrl);
            save = this.so.data;
            if(save.date == DateModelManager.getIns().getFullDate())
            {
               this.onComplete();
            }
            else
            {
               new MovieButton(_nowMc.btn_show,onBtnShow);
               new MovieButton(_nowMc.btn_noshow,onBtnNoShow);
            }
         }
      }
      
      protected function onBtnShow(param1:MouseEvent) : void
      {
         _nowMc.btn_show.visible = false;
         _nowMc.btn_noshow.visible = true;
         try
         {
            delete this.so.data["date"];
            this.so.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      protected function onBtnNoShow(param1:MouseEvent) : void
      {
         _nowMc.btn_show.visible = true;
         _nowMc.btn_noshow.visible = false;
         try
         {
            this.so.data["date"] = DateModelManager.getIns().getFullDate();
            this.so.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      private function onComplete() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         GameData.stage.focus = null;
         var _loc2_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(!(!_loc2_[_loc3_] || _loc2_[_loc3_].isNotJoinBattle))
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_[_loc3_]);
               if(_loc1_)
               {
                  _loc1_.canOperate = true;
               }
            }
            _loc3_++;
         }
         removeCartoon();
         this.gameObject.Destroy();
      }
      
      private function send1() : void
      {
         this.gameObject.SendMessage("onPlay",null);
      }
      
      override public function Destroy() : void
      {
         GameFrame.stage.removeEventListener("click",onClick);
         super.Destroy();
      }
      
      private function onBtnSkip(param1:MouseEvent) : void
      {
         this.onClick(null);
         if(onPlayerCompleteDestroy)
         {
            this.onComplete();
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            objmouseEnabled = false;
            if(this.objectVo.properties.hasOwnProperty("mouseEnabled"))
            {
               objmouseEnabled = this.objectVo.properties.mouseEnabled;
            }
            if(objmouseEnabled)
            {
               GameFrame.stage.addEventListener("click",onClick);
            }
            this.isActive = true;
            this.gameObject.active = true;
            showCartoon();
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.objectVo.properties.pauseGame)
         {
            GameFrame.current.Resume();
         }
         if(GameFrame.current && GameFrame.current.noAdvance)
         {
            GameFrame.current.NoAdvance(false);
         }
      }
   }
}

