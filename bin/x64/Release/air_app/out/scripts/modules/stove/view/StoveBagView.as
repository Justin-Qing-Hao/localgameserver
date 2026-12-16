package modules.stove.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McTabBar;
   
   public class StoveBagView extends BasicViewNumPage implements IUpdate
   {
      
      private var tabbar:McTabBar;
      
      private var clickPropBody:PropBody;
      
      private var bm:BagModelManager = BagModelManager.getIns();
      
      private var txtSpirit:TextField;
      
      private var types:Array;
      
      protected var numberBar:McNextPrevNumBar;
      
      public function StoveBagView()
      {
         super();
         onePageNum = 25;
         setPosition(595,115);
         types = ["equipment","item common","item use","fashion"];
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("bagPanel");
         txtSpirit = createTextField(60,408,147,22,"left",16,6233605,false);
         updateSpirit();
         createBag();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"],mainPanel);
         tabbar.tabbarIndex = 0;
         Unify.hide(mainPanel["btn4"]);
      }
      
      private function createBag() : void
      {
         propMessage = createPropBodyMessage(4,40,onePageNum,5,5,5);
      }
      
      private function onClickBody(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         bm.type = types[tabbar.tabbarIndex];
         createNumPageBarNew(bm.itemMax,190,365);
         if(numberBar)
         {
            numberBar.visible = propMessage.visible;
         }
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         numberBar.setPageNum(8);
         numberBar.setData(Math.floor(param1 / 25));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         bm.type = types[tabbar.tabbarIndex];
         removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = bm.getItemVoIndex(_loc5_ + onePageNum * param1);
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc2_.removeIcon();
            if(_loc3_)
            {
               propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            }
            _loc4_ = _loc5_ + onePageNum * param1;
            if(_loc4_ >= bm.itemMax)
            {
               _loc2_.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
            }
            _loc5_++;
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
            _loc2_ = clickPropBody.prop.itemVo.clone;
            _loc2_.count = 1;
            if(tabbar.tabbarIndex == 0)
            {
               _loc2_.tempType = "equipment";
            }
            else if(tabbar.tabbarIndex == 1)
            {
               _loc2_.tempType = "item common";
            }
            else if(tabbar.tabbarIndex == 2)
            {
               _loc2_.tempType = "item use";
            }
            else if(tabbar.tabbarIndex == 3)
            {
               _loc2_.tempType = "fashion";
            }
            this.newDispatchEvent("event-click",_loc2_);
         }
      }
      
      private function updateSpirit() : void
      {
         txtSpirit.text = UserModelManager.getIns().getCurretPlayerInfo().spirit + "";
      }
      
      public function updateItem() : void
      {
         updateSpirit();
         updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         tabbar = null;
         clickPropBody = null;
         bm = null;
         txtSpirit = null;
         types = null;
      }
   }
}

