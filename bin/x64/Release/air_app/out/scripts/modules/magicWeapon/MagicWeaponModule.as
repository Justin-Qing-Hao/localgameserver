package modules.magicWeapon
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.FunctionOpenManager;
   import com.ywxgame.models.vo.OrderVo;
   import flash.display.MovieClip;
   import models.vo.module.FunctionOpenVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class MagicWeaponModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var total:int = 0;
      
      private var datas:Array;
      
      private var mcbuttons:Array = [];
      
      private var mcBtnTabbar:McTabBar;
      
      private var topTabbar:McTabBar;
      
      public function MagicWeaponModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         onePageNum = 6;
         propMessage = createPropBodyMessage(119,115,onePageNum,1,5,5);
         createMcBtnTabbar();
         tabbar = getMcTabBar(["btnUp","btnDown"]);
         tabbar.tabbarIndex = 0;
         this.createTopTabbar();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1119);
      }
      
      private function createTopTabbar() : void
      {
         topTabbar = getMcTabBar(["btn1","btn2"]);
         topTabbar.tabbarIndex = 0;
         var _loc2_:FunctionOpenVo = Unify.vo(46,"FunctionOpen") as FunctionOpenVo;
         var _loc1_:Boolean = FunctionOpenManager.getIns().isOpenByVo(_loc2_);
         topTabbar.buttonmcs[1].visible = _loc1_;
      }
      
      private function createMcBtnTabbar() : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc1_ = MaterialManager.getIns().getMovieClip("selectLight_FB");
            _loc1_.gotoAndStop(3);
            this.addChild(_loc1_);
            _loc1_.x = propMessage.x + _loc2_.x;
            _loc1_.y = propMessage.y + _loc2_.y;
            mcbuttons.push(_loc1_);
            _loc5_++;
         }
         mcBtnTabbar = new McTabBar();
         _loc5_ = 0;
         while(_loc5_ < mcbuttons.length)
         {
            _loc4_ = mcbuttons[_loc5_];
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            mcBtnTabbar.addMcItem(_loc3_);
            _loc5_++;
         }
         mcBtnTabbar.newAddEventListener("change",onTabbarChange);
         mcBtnTabbar.tabbarIndex = 0;
      }
      
      override public function setInitData(param1:Object) : void
      {
         datas = param1 as Array;
         total = Math.ceil(datas.length / onePageNum);
         if(total == 1)
         {
            tabbar.removeAllEvent();
         }
         recordPage = 0;
         updateViewer(recordPage);
         tabbar.tabbarIndex = 0;
         mcBtnTabbar.tabbarIndex = 0;
         var _loc2_:Object = mcBtnTabbar.getMcButtonByIndex(0).buttonmc.data;
         sendMessage(_loc2_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Object = null;
         var _loc4_:ItemVo = null;
         if(param1.currentTarget == tabbar)
         {
            _loc3_ = tabbar.buttonmcs;
            tabbar.addAllEvent();
            this.imageIsGray(_loc3_[0],false);
            this.imageIsGray(_loc3_[1],false);
            if(tabbar.tabbarIndex == 0)
            {
               recordPage = recordPage - 1;
            }
            else if(tabbar.tabbarIndex == 1)
            {
               recordPage = recordPage + 1;
            }
            if(recordPage <= 0)
            {
               recordPage = 0;
               tabbar.removeBtnEvent(0);
               this.imageIsGray(_loc3_[0],true);
            }
            else if(recordPage >= total - 1)
            {
               recordPage = total - 1;
               tabbar.removeBtnEvent(1);
               this.imageIsGray(_loc3_[1],true);
            }
            updateViewer(recordPage);
            mcBtnTabbar.tabbarIndex = -1;
         }
         else if(param1.currentTarget == mcBtnTabbar)
         {
            _loc2_ = mcBtnTabbar.getMcButtonByIndex(mcBtnTabbar.tabbarIndex).buttonmc.data;
            if(_loc2_ && _loc2_.entityId == null)
            {
               _loc4_ = BagModelManager.getIns().magicweapons.getItemByEntityId(_loc2_.entityId);
               if(_loc4_)
               {
                  _loc2_.entityId = _loc4_.entityId;
               }
               else
               {
                  _loc4_ = BagModelManager.getIns().magicweapons.getItemById(_loc2_.id);
                  if(_loc4_)
                  {
                     _loc2_.entityId = _loc4_.entityId;
                  }
               }
            }
            sendMessage(_loc2_);
         }
         else if(param1.currentTarget == topTabbar)
         {
            this.newDispatchEvent("change",topTabbar.tabbarIndex);
         }
      }
      
      private function sendMessage(param1:Object) : void
      {
         if(param1)
         {
            this.newDispatchEvent("event-click",param1);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:PropBody = null;
         var _loc4_:OrderVo = null;
         var _loc5_:ItemVo = null;
         if(datas)
         {
            Unify.hide(mcbuttons);
            removePropBodyAll(propMessage);
            _loc7_ = 0;
            while(_loc7_ < propMessage.propBodys.length)
            {
               _loc6_ = _loc7_ + param1 * onePageNum;
               _loc2_ = mcbuttons[_loc7_];
               _loc2_.data = null;
               if(_loc6_ < datas.length)
               {
                  _loc3_ = propMessage.propBodys[_loc7_];
                  _loc4_ = datas[_loc6_];
                  _loc5_ = new ItemVo();
                  _loc5_.setItemIdNum(_loc4_.id,0);
                  _loc3_.addPropByItemVo(_loc5_);
                  _loc2_.data = _loc4_;
                  _loc2_.visible = true;
               }
               _loc7_++;
            }
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
      }
      
      public function updateItemVo(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:MovieClip = null;
         var _loc5_:OrderVo = null;
         var _loc4_:ItemVo = null;
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc2_ = mcbuttons[_loc6_];
            _loc5_ = _loc2_.data;
            if(_loc5_ && _loc5_.entityId == param1.entityId)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(param1);
               _loc3_.addPropByItemVo(_loc4_);
            }
            _loc6_++;
         }
      }
      
      public function updateSrValue(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:MovieClip = null;
         var _loc5_:OrderVo = null;
         var _loc4_:ItemVo = null;
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc2_ = mcbuttons[_loc6_];
            _loc5_ = _loc2_.data;
            if(_loc5_ && _loc5_.entityId == param1.entityId)
            {
               _loc4_ = BagModelManager.getIns().magicweapons.getItemByEntityId(param1.entityId,false);
               if(_loc4_ == null)
               {
                  _loc4_ = userVo.equipments.amulet;
               }
               _loc4_.srValue = param1.srValue;
            }
            _loc6_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

