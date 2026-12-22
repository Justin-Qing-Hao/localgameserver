package viewers.container
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import localfix.StageDetails;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.TownParam;
   import modules.ModulesBase;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import viewers.component.Drag;
   import viewers.component.LevelTip;
   import viewers.component.MovieClipButton;
   
   public class TownMap extends ModulesBase
   {
      
      private var _townParam:TownParam;
      
      private var _mc:MovieClip;
      
      private var _btns:Vector.<MovieClipButton>;
      
      private var _lastTown:TownParam;
      
      private var _lastBid:int = 0;
      
      private var _drag:Drag;
      
      public function TownMap(param1:TownParam, param2:Vector.<AssetVO>, param3:DisplayObjectContainer = null, param4:Number = 0, param5:Number = 0)
      {
         _townParam = param1;
         super(param2,param3,param4,param5);
      }
      
      public function get drag() : Drag
      {
         return _drag;
      }
      
      override protected function loadAsset(param1:Vector.<AssetVO>) : void
      {
         this.addLoadingBar();
         super.loadAsset(param1);
      }
      
      public function get townParam() : TownParam
      {
         return _townParam;
      }
      
      public function get btns() : Vector.<MovieClipButton>
      {
         return _btns;
      }
      
      public function get road() : MovieClip
      {
         return _mc.road;
      }
      
      override protected function drawUI() : void
      {
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:Boolean = false;
         var _loc1_:MovieClipButton = null;
         super.drawUI();
         var _loc3_:Class = _ass.getClass("assets_SelectPLace") as Class;
         _mc = new _loc3_();
         addChild(_mc);
         if(_mc.width > 940 && _mc["levels_container"])
         {
            _drag = new Drag(_mc,_mc["levels_container"].width,_mc["levels_container"].height);
            EventManager.on("onDragEnd",this.onDragEnd);
            _loc6_ = UserModelManager.getIns().getTownMapPos(_townParam.Id);
            _mc.x = _loc6_[0];
            _mc.y = _loc6_[1];
         }
         _btns = new Vector.<MovieClipButton>();
         if(_mc.btn_back)
         {
            _mc.btn_back.addEventListener("click",onBtnBackClick);
         }
         _loc5_ = 0;
         while(_loc5_ < _mc.numChildren)
         {
            _loc4_ = _mc.getChildAt(_loc5_) as MovieClip;
            _loc2_ = false;
            if(_loc4_ && _loc4_.name.indexOf("s") == 0)
            {
               _loc2_ = true;
            }
            if(_loc4_ && _loc2_)
            {
               _loc1_ = new MovieClipButton(_loc4_);
               if(_townParam.IsWorld() == false)
               {
                  _loc1_.addEventListener("click",onBtnClick);
                  _loc1_.addEventListener("mouseOver",onBtnOverClick);
               }
               else
               {
                  _loc1_.addEventListener("click",onBtnWClick);
                  _loc1_.addEventListener("mouseOver",onBtnOverClick2);
               }
               _loc1_.isBestHeight = false;
               _btns.push(_loc1_);
            }
            else if(_loc4_)
            {
               _loc4_.mouseEnabled = false;
            }
            _loc5_++;
         }
         dispatchEvent(new Event("complete"));
      }
      
      protected function onBtnClick(param1:Event) : void
      {
         var _loc2_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc3_:int = _loc2_.getBattleID();
         TipsManager.getIns().removeTips();
         StageDetails.show(this,_loc3_,UserModelManager.getIns().getCurretPlayerInfo().pMode);
      }
      
      protected function onBtnWClick(param1:Event) : void
      {
         var _loc2_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc3_:int = _loc2_.getBattleID();
         this.gotoS(_loc3_);
      }
      
      private function gotoS(param1:*) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(_loc5_)
         {
            _loc3_ = UserModelManager.getIns().getCanEnterLevel(_loc5_,true);
            if(!_loc3_)
            {
               if(param1 == 13 || param1 == 25 || param1 == 37 || param1 == 49 || param1 == 62 || param1 == 81)
               {
                  _loc4_ = _loc5_.prevId.split(";");
                  _loc5_ = LevelModelManager.getIns().getLevelByID(_loc4_[0]);
               }
               _loc2_ = "通关【" + _loc5_.name + "】后开启";
               CreateComponent.createAutoWarnBar(_loc2_);
               return;
            }
         }
         switch(param1)
         {
            case 3:
               param1 = 5;
               break;
            case 13:
               param1 = 3;
               break;
            case 25:
               param1 = 4;
               break;
            case 37:
               param1 = 12;
               break;
            case 49:
               param1 = 18;
               break;
            case 62:
               param1 = 19;
               break;
            case 81:
               param1 = 20;
         }
         if(param1 == 490)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"teamThree");
            return;
         }
         var scene:SceneConfigVO = LevelModelManager.getIns().getSceneConfigVo(param1);
         if(!scene || scene.type == 1 && !ResourceManager.getIns().getAssetURLByName(scene.assetName))
         {
            CreateComponent.createAutoWarnBar("暂未开放");
            return;
         }
         CommandModelManager.goToTown(param1);
      }
      
      protected function onBtnOverClick(param1:Event) : void
      {
         var _loc2_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc3_:int = _loc2_.getBattleID();
         LevelTip.ShowTip(_loc3_,_loc2_.display);
         if(_mc.bird && _loc3_ < 49)
         {
            _mc.setChildIndex(_mc.bird,_mc.numChildren - 1);
         }
      }
      
      protected function onBtnOverClick2(param1:Event) : void
      {
         if(_mc.btn_back)
         {
            _mc.setChildIndex(_mc.btn_back,_mc.numChildren - 1);
         }
      }
      
      public function getBtnByIndex(param1:int) : MovieClip
      {
         return null;
      }
      
      private function onBtnBackClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TownParam = UserModelManager.getIns().getLastEnterTown();
         if(!_lastTown)
         {
            gotoS(this._lastBid);
         }
         else
         {
            _loc2_ = this._lastTown.Id;
            if(_loc2_ == 2)
            {
               _loc2_ = 5;
            }
            CommandModelManager.goToTown(_loc2_);
         }
      }
      
      public function SetLasTown(param1:TownParam) : void
      {
         this._lastTown = param1;
         this.mouseEnabled = this.mouseChildren = false;
         setTimeout(setEnable,500);
      }
      
      private function setEnable() : void
      {
         this.mouseEnabled = this.mouseChildren = true;
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(_drag)
         {
            _drag.destroy();
            EventManager.off("onDragEnd",this.onDragEnd);
         }
      }
      
      private function onDragEnd(param1:Array) : void
      {
         UserModelManager.getIns().setTownMapPos(_townParam.Id,param1[0],param1[1]);
      }
      
      public function refresh() : void
      {
         var _loc8_:int = 0;
         var _loc2_:MovieClipButton = null;
         var _loc6_:int = 0;
         var _loc7_:LevelConfigVO = null;
         var _loc4_:Boolean = false;
         var _loc5_:Array = null;
         var _loc1_:MovieClip = null;
         var _loc3_:String = null;
         _lastBid = 0;
         if(_mc.getChildByName("cback"))
         {
            _mc.getChildByName("cback").visible = true;
         }
         _loc8_ = 0;
         while(_loc8_ < btns.length)
         {
            _loc2_ = btns[_loc8_];
            _loc6_ = _loc2_.getBattleID();
            _loc7_ = LevelModelManager.getIns().getLevelByID(_loc6_);
            if(_loc7_)
            {
               _loc4_ = UserModelManager.getIns().getCanEnterLevel(_loc7_,true);
               _loc1_ = _mc.getChildByName("c" + _loc6_) as MovieClip;
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(!_loc4_)
               {
                  _loc2_.enabled(false);
                  if(_loc6_ == 13 || _loc6_ == 25 || _loc6_ == 37 || _loc6_ == 49 || _loc6_ == 62 || _loc6_ == 81)
                  {
                     _loc5_ = _loc7_.prevId.split(";");
                     _loc7_ = LevelModelManager.getIns().getLevelByID(_loc5_[0]);
                  }
                  _loc3_ = "通关【" + _loc7_.name + "】后开启";
                  Unify.log(_loc3_);
               }
               else
               {
                  _loc2_.enabled(true);
                  if(_loc6_ != 490 && (_loc6_ != 81 || LevelModelManager.getIns().getSceneConfigVo(20) != null) && _lastBid < _loc6_)
                  {
                     _lastBid = _loc6_;
                  }
                  if(_loc1_)
                  {
                     _loc1_.visible = false;
                  }
                  if(_loc6_ == 37)
                  {
                     if(_mc.getChildByName("cback"))
                     {
                        _mc.getChildByName("cback").visible = false;
                     }
                  }
               }
            }
            _loc8_++;
         }
      }
   }
}

