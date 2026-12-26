package modules.refineEquip.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.RefineEquipManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicViewNumPageArrow;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;

   public class REAttrBagView extends BasicViewNumPageArrow implements IUpdate
   {

      private var tabbar:McTabBar;

      private var tabbarButtonX:Array = [];

      private var clickPropBody:PropBody;

      private var dragProp:Prop;

      private var bm:BagModelManager = BagModelManager.getIns();

      private var txtLevel:TextField;

      private var targetItemVo:ItemVo;

      private var targetType:int = 0;

      protected var propSubType:int;

      private var types:Array;

      private var txtManager:TextAttrManager;

      private var type:String;

      private var allAttr:ItemVo;

      protected var fightPower:NumberCom;

      public var pNum:int = 0;

      public function REAttrBagView(param1:String)
      {
         super();
         this.moduleName = param1;
         onePageNum = 8;
         types = ["item common","equipment","equipment","item common"];
      }

      override protected function render() : void
      {
         var _loc1_:int = 0;
         mainPanel = addMovieClip("attrBagPanel");
         super.render();
         bm.type = "item common";
         createMcNumberBar(600,470);
         fightPower = CreateComponent.getFightNumber(657,265,this.mainPanel);
         fightPower.name = "fightPower";
         txtLevel = createTextField(557,77,90,22,"left",16,6233605,false);
         txtManager = new TextAttrManager(this);
         txtManager.commonSix(560,101,697);
         updateSpirit();
         createBag();
         tabbar = getMcTabBar(["btn1","btn2","btn3"],mainPanel);
         _loc1_ = 0;
         while(_loc1_ < tabbar.totalPage)
         {
            tabbarButtonX.push(tabbar.getMcButtonByIndex(_loc1_).buttonmc.x);
            _loc1_++;
         }
         if(this.type == "REInlayView")
         {
            hideTabbar([1,2]);
            tabbar.tabbarIndex = 0;
         }
         else if(this.type == "REGemStrongView")
         {
            hideTabbar([1,2]);
            tabbar.tabbarIndex = 0;
         }
      }

      public function setType(param1:String) : void
      {
         this.type = param1;
      }

      public function hideTabbar(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:McButton = null;
         if(!tabbar)
         {
            return;
         }
         param1 ||= [];
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < tabbar.totalPage)
         {
            _loc2_ = tabbar.getMcButtonByIndex(_loc4_);
            _loc2_.visible = param1.indexOf(_loc4_) == -1;
            if(_loc2_.visible)
            {
               _loc2_.buttonmc.x = tabbarButtonX[_loc3_++];
            }
            _loc4_++;
         }
      }

      private function createBag() : void
      {
         propMessage = createPropBodyMessage(0,0,onePageNum,4,5,5);
         Unify.displayRank(propMessage.array,4,5,5,563,334);
      }

      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         resetMcNumberBar();
         if(mcNumberBar)
         {
            mcNumberBar.visible = propMessage.visible;
         }
      }

      override protected function onChangePage(param1:MoonEvent) : void
      {
         super.onChangePage(param1);
         updateViewer(recordPage);
      }

      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         bm.type = types[tabbar.tabbarIndex];
         removePropBodyAll(propMessage);
         var _loc5_:int = 0;
         var _loc3_:Array = [];
         bm.iterator.reset();
         if(tabbar.tabbarIndex == 0)
         {
            _loc5_ = 0;
            propSubType = 3;
            while(bm.iterator.hasNext())
            {
               bm.iterator.next();
               _loc4_ = bm.getItemVoByIndexPropSubType(_loc5_++,propSubType);
               if(_loc4_)
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         else
         {
            _loc5_ = 0;
            while(bm.iterator.hasNext())
            {
               bm.iterator.next();
               _loc4_ = bm.getItemVoIndex(_loc5_++);
               if(_loc4_.part == "core")
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         _loc5_ = 0;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc4_ = _loc3_[_loc6_ + onePageNum * param1];
            if(_loc4_)
            {
               _loc2_ = propMessage.propBodys[_loc5_++];
               _loc2_.addPropByItemVo(_loc4_);
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }

      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = null;
         super.onMousePropHandler(param1);
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "click")
         {
            TipsManager.getIns().removeTips();
            _loc2_ = clickPropBody.prop.itemVo;
            this.newDispatchEvent("event-click",_loc2_);
         }
      }

      private function updateSpirit() : void
      {
         txtLevel.text = Unify.tip(1296,[RefineEquipManager.getIns().getOrvAvgLevel(pNum)]);
      }

      private function updateAttribute() : void
      {
         allAttr = new ItemVo();
         allAttr.buildFromObject(RefineEquipManager.getIns().getAllAttribute(pNum));
         txtManager.updateCommon(allAttr);
         fightPower.number = power;
      }

      public function get power() : int
      {
         var _loc1_:int = 0;
         return FightPowerManager.getIns().getFightPowerByItemVo(allAttr);
      }

      public function updateItem() : void
      {
         updateSpirit();
         updateAttribute();
         if(propMessage.visible)
         {
            updateViewer(recordPage);
         }
      }

      public function tellBag(param1:Object) : void
      {
         targetItemVo = param1 as ItemVo;
      }

      public function updateBag(param1:int) : void
      {
         targetItemVo = null;
         this.targetType = param1;
         this.visible = true;
         if(mainPanel)
         {
            if(propMessage.visible)
            {
               resetMcNumberBar();
               recordPage = 0;
            }
         }
      }

      private function resetMcNumberBar() : void
      {
         var _loc1_:int = onePageNum * onePageNum;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         mcNumberBar.totalPage = _loc1_ == 0 ? 1 : _loc1_;
         mcNumberBar.reset();
      }

      public function setCanDrag() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:Array = propMessage.array;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            _loc1_.addEventListener("mouseDown",onMouseDown);
            _loc3_++;
         }
      }

      protected function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(!_loc2_ || !_loc2_.hasProp || dragProp)
         {
            return;
         }
         var _loc4_:ItemVo = _loc2_.prop.itemVo;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:ItemVo = _loc4_.clone;
         dragProp = new Prop(_loc3_.id);
         dragProp.itemVo = _loc3_;
         dragProp.hideRenew();
         dragProp.x = this.mouseX - dragProp.width / 2;
         dragProp.y = this.mouseY - dragProp.height / 2;
         this.parent.parent.addChild(dragProp);
         dragProp.startDrag();
         if(stage)
         {
            stage.addEventListener("mouseUp",onMouseUp);
         }
         TipsManager.getIns().removeTips();
      }

      private function onMouseUp(param1:MouseEvent) : void
      {
         if(stage)
         {
            stage.removeEventListener("mouseUp",onMouseUp);
         }
         if(dragProp)
         {
            this.newDispatchEvent("event-click",dragProp);
            dragProp.stopDrag();
            dragProp.removeFromParent(true);
            dragProp = null;
         }
      }

      public function setDragText() : void
      {
         this.createTitleText(690,502,1,"拖动物品到栏位上可镶嵌",1298,"center",16);
      }

      override public function dispose() : void
      {
         if(stage)
         {
            stage.removeEventListener("mouseUp",onMouseUp);
         }
         if(dragProp)
         {
            dragProp.stopDrag();
            dragProp.removeFromParent(true);
            dragProp = null;
         }
         super.dispose();
      }
   }
}
