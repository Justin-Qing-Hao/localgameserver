package modules.garden.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.TipsStageMove;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.GardenLandVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.garden.model.GardenOwnVo;
   import modules.garden.model.GardenProxy;
   import modules.garden.model.SoilVo;
   import modules.garden.view.item.GardenTipsView;
   import modules.garden.view.item.OpenPanelView;
   import modules.garden.view.item.Soil;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class GardenSoilView extends BasicView
   {
      
      private var soils:Array;
      
      private var total:int = 4;
      
      private var ownVo:GardenOwnVo;
      
      private var txtWater:TextField;
      
      private var txtFertilizer:TextField;
      
      private var currSoil:Soil;
      
      private var menumc:MovieClip;
      
      private var tipView:GardenTipsView;
      
      private var openPanel:OpenPanelView;
      
      private var clearSeed:Boolean = false;
      
      public function GardenSoilView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Soil = null;
         mainPanel = addMovieClipAt("soilPanel");
         super.render();
         txtWater = createTextField(652,30,80,27,"left",20,16777215);
         txtFertilizer = createTextField(782,30,80,27,"left",20,16777215);
         TipsStageMove.getIns().initStageMoveEvent(this,this.stage);
         this.stage.addEventListener("clear",clearTips);
         this.stage.addEventListener("close",closeTips);
         tipView = new GardenTipsView();
         openPanel = new OpenPanelView(this.moduleName);
         openPanel.newAddEventListener("event-click",onOpen);
         soils = [];
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = new Soil(mainPanel["s" + _loc2_]);
            _loc1_.getMainPanel().addEventListener("click",onClick);
            _loc1_.getMainPanel().addEventListener("mouseOver",onMouseOver);
            _loc1_.getMainPanel().buttonMode = true;
            soils.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function clearTips(param1:Event) : void
      {
         TipsStageMove.getIns().removeAllEvent();
      }
      
      private function closeTips(param1:Event = null) : void
      {
         TipsStageMove.getIns().removeAllEvent();
         menumc = null;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Soil = null;
         var _loc2_:SoilVo = null;
         ownVo = param1 as GardenOwnVo;
         _loc5_ = 0;
         while(_loc5_ < total)
         {
            _loc4_ = soils[_loc5_];
            _loc4_.removeData();
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < ownVo.soilCnt)
         {
            _loc4_ = soils[_loc5_];
            _loc4_.status = 1;
            _loc4_.open(2);
            _loc5_++;
         }
         for(var _loc3_:String in ownVo.soil)
         {
            _loc4_ = soils[int(_loc3_)];
            _loc4_.status = 2;
            _loc2_ = ownVo.soil[_loc3_];
            _loc4_.setData(_loc2_);
         }
         updateMoney();
         this.buttonIsGray(mainPanel["btn_clear"],allParams.length == 0);
         this.buttonIsGray(mainPanel["btn_pick"],allPicks.length == 0);
         this.buttonIsGray(mainPanel["btn_fertiTotal"],allFertiTotals.length == 0);
         mainPanel["btn_clear"].visible = isMyGarden;
         mainPanel["btn_pick"].visible = isMyGarden;
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc6_:GardenLandVo = null;
         var _loc5_:MovieClip = param1.currentTarget as MovieClip;
         var _loc4_:int = int(_loc5_.name.substr(1,1));
         var _loc3_:Soil = soils[_loc4_];
         if(_loc3_.svo && menumc == null)
         {
            tipView.remainTime = _loc3_.currRemainTime;
            tipView.setData(_loc3_.svo);
            TipsManager.getIns().showSimpleCustom(tipView,_loc5_);
         }
         else
         {
            TipsManager.getIns().removeTips();
         }
         if(isMyGarden)
         {
            if(_loc3_.svo == null)
            {
               if(_loc5_.currentFrame != 1)
               {
                  TipsManager.getIns().showSimple("点击土地后可选择种子种植",_loc5_);
               }
               else
               {
                  _loc2_ = _loc4_ + 1;
                  _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"GardenLand") as GardenLandVo;
                  TipsManager.getIns().showSimple(_loc6_.describe,_loc5_);
               }
            }
         }
      }
      
      private function get isMyGarden() : Boolean
      {
         return ownVo.isMyGarden;
      }
      
      protected function onOpen(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc6_:Point = null;
         var _loc4_:MovieClip = param1.currentTarget as MovieClip;
         var _loc3_:int = int(_loc4_.name.substr(1,1));
         var _loc2_:int = _loc3_ + 1;
         var _loc5_:GardenLandVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"GardenLand") as GardenLandVo;
         currSoil = soils[_loc3_];
         MenuManager.getIns().removeMenu();
         TipsManager.getIns().removeTips();
         if(!isMyGarden && currSoil.status != 2)
         {
            return;
         }
         if(_loc4_.hitTestPoint(_loc4_.parent.mouseX,_loc4_.parent.mouseY,true))
         {
            if(param1.target.name == "btn_removeCd")
            {
               this.removeCd({"time":0});
            }
            else if(currSoil.status == 3)
            {
               alert(344,"土地未开放");
            }
            else if(currSoil.status == 0)
            {
               if(_loc3_ + 1 - ownVo.soilCnt > 1)
               {
                  alert(0,Unify.tip(606,ownVo.soilCnt + 1));
                  return;
               }
               this.addChild(this.openPanel);
               this.openPanel.setData(_loc5_);
               this.openPanel.soilIndex = _loc3_;
            }
            else if(currSoil.status == 1)
            {
               this.newDispatchEvent("event-click",{
                  "type":"bag",
                  "soilIndex":_loc3_
               });
            }
            else if(currSoil.status == 2)
            {
               _loc6_ = new Point(_loc4_.x - 130,_loc4_.y - 150);
               menumc = getMovieClip("btnPanel");
               setMenuBtn();
               MenuManager.getIns().customMenu(_loc4_,menumc,_loc6_);
               MenuManager.getIns().backFunction = menuBackFunction;
               addMenuMcEvent();
            }
         }
      }
      
      private function setMenuBtn() : void
      {
         var _loc2_:Array = [menumc["btn_pick"],menumc["btn_fertilization"],menumc["btn_uproot"],menumc["btn_water"]];
         Unify.hide(_loc2_);
         var _loc1_:Array = [];
         if(isMyGarden)
         {
            _loc1_ = _loc2_.splice(0,3);
         }
         else
         {
            _loc1_.push(_loc2_[1],_loc2_[3]);
         }
         Unify.show(_loc1_);
         Unify.displayRank(_loc1_,1,2,0,186,25);
      }
      
      private function addMenuMcEvent() : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         var _loc4_:String = null;
         var _loc3_:Point = null;
         if(menumc)
         {
            _loc5_ = 0;
            while(_loc5_ < menumc.numChildren)
            {
               _loc2_ = menumc.getChildAt(_loc5_) as MovieClip;
               if(_loc2_ && _loc2_.name.substr(0,3) == "btn")
               {
                  _loc4_ = _loc2_.name.split("_")[1];
                  if(_loc4_ == "pick")
                  {
                     _loc1_ = 338;
                  }
                  else if(_loc4_ == "fertilization")
                  {
                     _loc1_ = 340;
                  }
                  else if(_loc4_ == "uproot")
                  {
                     _loc1_ = 341;
                  }
                  else if(_loc4_ == "water")
                  {
                     _loc1_ = 349;
                  }
                  _loc3_ = menumc.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y));
                  TipsStageMove.getIns().addEvent(new Rectangle(_loc3_.x,_loc3_.y,_loc2_.width,_loc2_.height),_loc1_,_loc1_);
               }
               _loc5_++;
            }
         }
      }
      
      private function removeCd(param1:Object) : void
      {
         var ticket:int;
         var data:Object = param1;
         if(data.time == 0)
         {
            ticket = currSoil.removeCdTicket;
            againSure(0,"确定花费" + ticket + "点券让植物立即成熟吗？").backFunction = (function():*
            {
               var backFun:Function;
               return backFun = function():void
               {
                  newDispatchEvent("event-click",{
                     "type":"ripe",
                     "param":currSoil.removeCdParam
                  });
               };
            })();
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         TipsManager.getIns().removeTips();
         closeTips();
         var _loc2_:Object = currSoil.removeCdParam;
         _loc2_["targetId"] = GardenProxy.gardenSeverVo.uid;
         this.newDispatchEvent("event-click",{
            "type":param1.split("_")[1],
            "param":_loc2_
         });
      }
      
      public function updateMoney() : void
      {
         txtWater.text = "" + (GardenProxy.gardenConfigVo.wateringFreeNum - EveryDaySetting.getIns().wateringFreeNum);
         txtFertilizer.text = "" + BagModelManager.getIns().getUseItemNumById(101026003);
      }
      
      public function playAction() : void
      {
         currSoil.playAction();
      }
      
      public function removeData() : void
      {
         currSoil && currSoil.removeData();
      }
      
      public function playEffect() : void
      {
         currSoil.playEffect();
      }
      
      public function get currentSoil() : Soil
      {
         return currSoil;
      }
      
      public function selectSoil(param1:Object) : void
      {
         if(param1)
         {
            this.setSoil(param1);
         }
      }
      
      public function setSoil(param1:Object) : void
      {
         currSoil = soils[param1.soilIndex];
      }
      
      public function get water() : int
      {
         return int(txtWater.text);
      }
      
      public function get allParams() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Soil = null;
         var _loc1_:Object = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc3_ = soils[_loc4_];
            if(_loc3_.status == 2 && _loc3_.isRemove)
            {
               _loc1_ = _loc3_.removeCdParam;
               _loc1_["targetId"] = GardenProxy.gardenSeverVo.uid;
               _loc2_.push(_loc1_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get clearDatas() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Soil = null;
         var _loc1_:Object = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc3_ = soils[_loc4_];
            if(_loc3_.status == 2 && _loc3_.isRemove)
            {
               _loc1_ = _loc3_.removeCdParam;
               _loc1_["targetId"] = GardenProxy.gardenSeverVo.uid;
               if(!_loc3_.isSeed || _loc3_.isSeed && clearSeed)
               {
                  _loc2_.push(_loc1_);
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get allPicks() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Soil = null;
         var _loc1_:Object = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc3_ = soils[_loc4_];
            if(_loc3_.status == 2 && _loc3_.isPick)
            {
               _loc1_ = _loc3_.removeCdParam;
               _loc1_["targetId"] = GardenProxy.gardenSeverVo.uid;
               _loc2_.push(_loc1_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get allFertiTotals() : Array
      {
         var _loc6_:int = 0;
         var _loc5_:Soil = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < total)
         {
            _loc5_ = soils[_loc6_];
            if(_loc5_.status == 2 && _loc5_.currRemainTime == 0)
            {
               _loc1_ = _loc5_.noRipeNum;
               _loc4_ = 0;
               while(_loc4_ < _loc1_)
               {
                  _loc2_ = _loc5_.removeCdParam;
                  _loc2_["targetId"] = GardenProxy.gardenSeverVo.uid;
                  _loc3_.push(_loc2_);
                  _loc4_++;
               }
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getWarnBar() : WarnBar
      {
         clearSeed = false;
         var _loc2_:WarnBar = this.againSure(1121);
         var _loc1_:McMoreButton = this.createMcMoreButton(null,null,"btn_gx");
         _loc1_.name = "btnGx";
         _loc1_.buttonmc.x = 380;
         _loc1_.buttonmc.y = 280;
         _loc2_.addChild(_loc1_.buttonmc);
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         var _loc3_:String = _loc2_.name;
         if(_loc3_ == "btnGx")
         {
            _loc2_.currentPage = 1 - _loc2_.currentPage;
            clearSeed = _loc2_.currentPage == 1;
         }
         trace(_loc3_,clearSeed);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Soil = null;
         if(soils != null)
         {
            _loc2_ = 0;
            while(_loc2_ < total)
            {
               _loc1_ = soils[_loc2_];
               _loc1_.getMainPanel().removeEventListener("click",onClick);
               _loc1_.getMainPanel().removeEventListener("mouseOver",onMouseOver);
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            soils = null;
            TipsStageMove.getIns().dispose();
         }
         super.dispose();
      }
   }
}

