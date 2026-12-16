package modules.fashion.view
{
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backpack.view.BagView;
   import modules.fashion.utils.FashionConst;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class FashionBagView extends BagView
   {
      
      protected var panelName:String;
      
      public function FashionBagView()
      {
         super();
         onePageNum = 16;
         hasLock = false;
         types = ["fashion","item common"];
      }
      
      override protected function initialization() : void
      {
         panelName = "bagPanel";
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip(panelName);
         setPosition(552,193);
         createView();
      }
      
      protected function createView() : void
      {
         propMessage = createPropBodyMessage(11,47,onePageNum,4,4,4);
         tabbar = getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         createBarNum();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         bm.type = types[tabbar.tabbarIndex];
         if(numPagebar && numPagebar.tabbarIndex != 0)
         {
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            updateViewer(0);
         }
      }
      
      override public function updateItem() : void
      {
         bm.type = types[tabbar.tabbarIndex];
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc6_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            super.updateViewer(param1);
         }
         else
         {
            removePropBodyAll(propMessage);
            _loc3_ = [];
            _loc7_ = 0;
            while(_loc7_ < bm.itemNum)
            {
               _loc5_ = bm.getItemVoIndex(_loc7_);
               _loc4_ = ItemVoManager.getIns().getPropAttribute(_loc5_.id,"propType") as int;
               if(_loc4_ == 1020 || _loc4_ == 1021)
               {
                  _loc3_.push(_loc5_);
               }
               _loc7_++;
            }
            _loc7_ = 0;
            while(_loc7_ < onePageNum)
            {
               _loc2_ = propMessage.propBodys[_loc7_];
               _loc6_ = _loc7_ + onePageNum * param1;
               if(_loc6_ < _loc3_.length)
               {
                  _loc2_.addPropByItemVo(_loc3_[_loc6_]);
               }
               _loc7_++;
            }
            addPropBodyEvent(propMessage);
         }
      }
      
      override protected function createBarNum() : void
      {
         bm.type = "fashion";
         var _loc1_:int = bm.itemNum;
         createNumPageBar(_loc1_,140,303);
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               removePropEvent(_loc2_.prop);
            }
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               addPropEvent(_loc2_.prop);
            }
            _loc4_++;
         }
      }
      
      protected function removePropEvent(param1:Prop) : void
      {
         param1.buttonMode = true;
         param1.useHandCursor = true;
         param1.removeEventListener("mouseDown",onDown);
         param1.removeEventListener("mouseOver",onOver);
      }
      
      protected function addPropEvent(param1:Prop) : void
      {
         param1.buttonMode = true;
         param1.useHandCursor = true;
         param1.addEventListener("mouseDown",onDown);
         param1.addEventListener("mouseOver",onOver);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:Prop = param1.currentTarget as Prop;
         TipsManager.getIns().ShowPropTips(_loc2_,_loc2_,tipType);
      }
      
      protected function onDown(param1:MouseEvent) : void
      {
         var _loc2_:Prop = param1.currentTarget as Prop;
         FashionConst.panelName = panelName;
         _loc2_.itemVo.tempType = types[tabbar.tabbarIndex];
         this.newDispatchEvent("event-down",_loc2_.itemVo);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

