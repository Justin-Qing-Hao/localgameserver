package modules.refine.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPageArrow;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BagView extends BasicViewNumPageArrow implements IUpdate
   {
      
      private var tabbar:McTabBar;
      
      private var clickPropBody:PropBody;
      
      private var bm:BagModelManager = BagModelManager.getIns();
      
      private var txtSpirit:TextField;
      
      private var txtTicket:TextField;
      
      private var types:Array;
      
      private var p1:Node;
      
      private var p2:Node;
      
      private var currentBody:Node;
      
      private var propSubType:int = -1;
      
      public function BagView()
      {
         super();
         onePageNum = 20;
         types = ["role","item common","equipment"];
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("bagPanel");
         super.render();
         txtSpirit = createTextField(600,497,90,22,"left",16,6233605,false);
         txtTicket = createTextField(730,497,90,22,"left",16,6233605,false);
         updateSpirit();
         createBody();
         createBag();
         tabbar = getMcTabBar(["btn1","btn2","btn3"],mainPanel);
         tabbar.tabbarIndex = 0;
         tabbar.getMcButtonByIndex(0).buttonmc.stop();
         tabbar.getMcButtonByIndex(1).buttonmc.stop();
         tabbar.getMcButtonByIndex(2).buttonmc.stop();
      }
      
      private function createBag() : void
      {
         propMessage = createPropBodyMessage(562,127,onePageNum,4,5,5);
      }
      
      private function createBody() : void
      {
         p1 = new Node(mainPanel["p1"]);
         p2 = new Node(mainPanel["p2"]);
         p1.newAddEventListener("event-click",onClickBody);
         p2.newAddEventListener("event-click",onClickBody);
      }
      
      private function onClickBody(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            p1.visible = true;
            p2.visible = false;
            propMessage.visible = false;
         }
         else
         {
            p1.visible = false;
            p2.visible = false;
            propMessage.visible = true;
            bm.type = types[tabbar.tabbarIndex];
            if(mcNumberBar == null)
            {
               createMcNumberBar(600,455);
            }
            resetMcNumberBar();
         }
         if(mcNumberBar)
         {
            mcNumberBar.visible = propMessage.visible;
         }
         tabbar.getMcButtonByIndex(0).buttonmc.stop();
         tabbar.getMcButtonByIndex(1).buttonmc.stop();
         tabbar.getMcButtonByIndex(2).buttonmc.stop();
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
         if(bm.type == "equipment")
         {
            while(bm.iterator.hasNext())
            {
               bm.iterator.next();
               _loc4_ = bm.getItemVoIndex(_loc5_++);
               if(_loc4_ && ItemPart.isRoleEquipByPart(_loc4_.part))
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         else
         {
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
            if(tabbar.tabbarIndex == 1)
            {
               _loc2_.tempPos = 101;
            }
            else if(tabbar.tabbarIndex == 2)
            {
               _loc2_.tempPos = 102;
            }
            this.newDispatchEvent("event-click",_loc2_);
         }
      }
      
      private function updateSpirit() : void
      {
         txtSpirit.text = Unify.spirit + "";
         txtTicket.text = Unify.ticket + "";
      }
      
      public function updateItem() : void
      {
         updateSpirit();
         if(propMessage.visible)
         {
            updateViewer(recordPage);
         }
         if(p1.visible)
         {
            p1.updateItem();
         }
         if(p2.visible)
         {
            p2.updateItem();
         }
      }
      
      public function updateBag(param1:int) : void
      {
         if(mainPanel)
         {
            if(param1 == 3)
            {
               propSubType = 1;
            }
            else
            {
               propSubType = -1;
            }
            if(propMessage.visible)
            {
               resetMcNumberBar();
               recordPage = 0;
            }
         }
      }
      
      private function resetMcNumberBar() : void
      {
         var _loc1_:int = Math.ceil(bm.itemMax / onePageNum);
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         mcNumberBar.totalPage = _loc1_ == 0 ? 1 : _loc1_;
         mcNumberBar.reset();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.JudgmentManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.players.Equipment;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Node extends BasicView implements IUpdate
{
   
   private var txt:TextField;
   
   private var pNum:int;
   
   private var onePageNum:int = 4;
   
   private var hasP2:Boolean;
   
   private var icons:Object = {};
   
   public function Node(param1:MovieClip)
   {
      this.mainPanel = param1;
      if(param1.name == "p1")
      {
         pNum = 1;
      }
      else
      {
         pNum = 2;
      }
      txt = createTextField(57,7,94,24,"center",18,6233605,false);
      txt.text = pNum + "P装备";
      this.mainPanel.addChild(txt);
      if(pNum == 2 && UserModelManager.getIns().playerUserVo2)
      {
         hasP2 = true;
      }
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc4_:int = 0;
      var _loc2_:PropBody = null;
      var _loc3_:String = null;
      var _loc1_:MovieClip = null;
      propMessage = createPropBodyMessage(43,42,onePageNum,2,5,5);
      this.mainPanel.addChild(propMessage);
      _loc4_ = 0;
      while(_loc4_ < onePageNum)
      {
         _loc2_ = propMessage.propBodys[_loc4_];
         switch(_loc4_)
         {
            case 0:
               _loc2_.data = "weapon";
               _loc2_.addEquipName("武器");
               break;
            case 1:
               _loc2_.data = "helmet";
               _loc2_.addEquipName("头盔");
               break;
            case 2:
               _loc2_.data = "armor";
               _loc2_.addEquipName("防具");
               break;
            case 3:
               _loc2_.data = "ornament";
               _loc2_.addEquipName("饰品");
         }
         _loc3_ = "icon" + _loc4_;
         _loc1_ = mainPanel[_loc3_];
         _loc1_.visible = false;
         icons[_loc2_.data] = _loc1_;
         this.mainPanel.addChild(_loc1_);
         _loc4_++;
      }
      updateItem();
   }
   
   override public function set visible(param1:Boolean) : void
   {
      if(pNum == 1)
      {
         this.mainPanel.visible = param1;
         return;
      }
      this.mainPanel.visible = false;
   }
   
   public function updateItem() : void
   {
      var _loc3_:Equipment = null;
      var _loc6_:int = 0;
      var _loc1_:PropBody = null;
      var _loc4_:int = 0;
      var _loc2_:ItemVo = null;
      removePropBodyAll(propMessage);
      if(pNum == 1)
      {
         _loc3_ = UserModelManager.getIns().playerUserVo1.equipments;
      }
      else if(hasP2)
      {
         _loc3_ = UserModelManager.getIns().playerUserVo2.equipments;
      }
      else
      {
         this.mainPanel.visible = false;
      }
      for(var _loc5_:String in icons)
      {
         icons[_loc5_].visible = false;
      }
      if(_loc3_)
      {
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc6_];
            _loc1_.icon.visible = true;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.itemVos.length)
            {
               _loc2_ = _loc3_.itemVos[_loc4_];
               if(_loc1_.data == _loc2_.part)
               {
                  _loc1_.addPropByItemVo(_loc2_);
                  _loc1_.icon.visible = false;
                  setIconShow(_loc1_);
               }
               _loc4_++;
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }
   }
   
   private function setIconShow(param1:PropBody) : void
   {
      var _loc2_:MovieClip = icons[param1.data];
      var _loc3_:ItemVo = param1.prop.itemVo;
      if(JudgmentManager.getIns().equipIsStrong(_loc3_))
      {
         _loc2_.visible = true;
         _loc2_.gotoAndStop(1);
         return;
      }
      if(JudgmentManager.getIns().equipIsAdvance(_loc3_))
      {
         _loc2_.visible = true;
         _loc2_.gotoAndStop(2);
         return;
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc3_:ItemVo = null;
      super.onMousePropHandler(param1);
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "click")
      {
         _loc3_ = _loc2_.prop.itemVo;
         TipsManager.getIns().removeTips();
         _loc3_.tempPos = pNum;
         this.newDispatchEvent("event-click",_loc3_);
      }
   }
}
