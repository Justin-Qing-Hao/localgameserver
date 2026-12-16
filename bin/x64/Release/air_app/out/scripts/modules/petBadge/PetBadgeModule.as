package modules.petBadge
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.EquipmentParam;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PetBadgeVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PetBadgeModule extends BasicModule
   {
      
      private var tabbar:McTabbarView;
      
      private var btnMore:McMoreButton;
      
      private var txtName:TextField;
      
      private var txtTip1:TextField;
      
      private var txtTip2:TextField;
      
      private var txtTime:TextField;
      
      private var txtCost:TextField;
      
      private var txtMoney:TextField;
      
      private var vo:PetBadgeVo;
      
      private var container:MovieClip;
      
      private var proxy:RequestProxy;
      
      public function PetBadgeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         container = this.getMc("container");
         super.render();
         txtName = this.createTextField(478,96,92,30,"center",22,0);
         txtTip1 = this.createtTitleTextMultiline(357,295,327,80,"",0,17,12926216);
         txtTip2 = this.createtTitleTextMultiline(357,370,327,60,"",0,17,9714971);
         txtTime = this.createTextField(440,416,162,23);
         txtCost = this.createTextField(452,460,155,23,"center",15,9458224);
         txtMoney = this.createTextField(616,524,127,23,"left");
         this.createTitleText(310,525,212,"",899,"left",16);
         btnMore = this.createMcMoreButton("btn_more");
         tabbar = new McTabbarView(mainPanel);
         tabbar.newAddEventListener("event-click",onClick);
         if(tabbar.firstVo)
         {
            this.setData(tabbar.firstVo);
            this.updateMoney();
            this.update();
            proxy = new RequestProxy();
            help = new BasicHelp(mainPanel);
            help.setHelpTipId(898);
         }
         else
         {
            this.alert(0,"勋章时间过期");
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         vo = param1.data as PetBadgeVo;
         this.setData(vo);
         this.update();
      }
      
      protected function setData(param1:PetBadgeVo) : void
      {
         this.vo = param1;
         txtName.text = param1.name;
         txtTip1.htmlText = TipsManager.align(param1.describe1);
         txtTip2.htmlText = TipsManager.align(param1.describe2 || "");
         txtCost.text = param1.wayDescribe;
         var _loc2_:String = DateModelManager.getIns().getDateFormat(param1.openTime,0,2);
         var _loc4_:String = DateModelManager.getIns().getDateFormat(param1.underTime,0,2);
         txtTime.text = Unify.tip(897,[_loc2_,_loc4_]);
         var _loc5_:ResourceVO = ItemVoManager.getIns().getResourceVo(param1.resourceId);
         var _loc3_:IconLoad = new IconLoad();
         _loc3_.load(_loc3_.getIconUrlByType("petBadge",_loc5_.icon1));
         container.removeChildren();
         container.addChild(_loc3_);
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = ItemType.getMoneyName("petLeitaiPoint") + "：" + Unify.petLeitaiPoint;
      }
      
      public function update() : void
      {
         btnMore.currentPage = 0;
         var _loc1_:Object = PwcManager.getIns().getBadgeById(vo.id);
         if(_loc1_)
         {
            if(_loc1_.id == PwcManager.getIns().curBadge)
            {
               btnMore.currentPage = 2;
            }
            else
            {
               btnMore.currentPage = 1;
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:Object = {"id":vo.id};
         if(btnMore.currentPage == 0)
         {
            proxy.sendMessage("scene.petHandler.activeBadge",callBack,_loc2_);
         }
         else
         {
            _loc3_ = String(vo.id);
            if(_loc3_ == PwcManager.getIns().curBadge)
            {
               proxy.sendMessage("scene.petHandler.replaceBadge",callBack,{});
            }
            else
            {
               proxy.sendMessage("scene.petHandler.replaceBadge",callBack,_loc2_);
            }
         }
      }
      
      protected function callBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = ["激活成功","装备成功","卸下成功"];
         alert(0,_loc2_[btnMore.currentPage]);
         var _loc3_:EquipmentParam = new EquipmentParam();
         if(parseInt(PwcManager.getIns().curBadge) > 0 && param1 && param1.petBadge && param1.petBadge.curBadge > 0)
         {
            _loc3_.ChangePetBadge(UserModelManager.getIns().playerUserVo1.userId,1,0);
            Unify.sendNotification("CMD_CHANGE_EQUIP",_loc3_);
         }
         proxy.updateSaveData(param1);
         this.updateMoney();
         PwcManager.getIns().updateData(param1);
         this.update();
         if(btnMore.currentPage > 0)
         {
            Unify.sendNotification("UPDATE_PET_BADGE");
            _loc4_ = int(param1.petBadge.curBadge || 0);
            if(_loc4_ <= 0)
            {
               if(_loc4_ == 0)
               {
               }
            }
            _loc3_.ChangePetBadge(UserModelManager.getIns().playerUserVo1.userId,1,param1.petBadge.curBadge);
            Unify.sendNotification("CMD_CHANGE_EQUIP",_loc3_);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.ResourceVO;
import com.ywxgame.models.manager.PwcManager;
import flash.display.MovieClip;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.PetBadgeVo;
import modules.basic.BasicViewNumPageArrowNoText;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class McTabbarView extends BasicViewNumPageArrowNoText
{
   
   private var tabbar:McTabBar;
   
   public function McTabbarView(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Object = null;
      vos = Unify.vos("PetBadge");
      Unify.arraySortByParam(vos,"order");
      onePageNum = 5;
      _loc2_ = 0;
      while(_loc2_ < vos.length)
      {
         _loc1_ = vos[_loc2_];
         if(_loc1_.id == PwcManager.getIns().curBadge)
         {
            vos.splice(_loc2_,1)[0];
            vos.unshift(_loc1_);
         }
         if(DateModelManager.getIns().isTimeWithin(_loc1_.openTime,_loc1_.underTime) == false)
         {
            vos.splice(_loc2_--,1);
         }
         _loc2_++;
      }
      this.setVosData(vos);
      this.createMcNumberBar();
      tabbar = this.getMcTabBar(["b1","b2","b3","b4","b5"]);
      tabbar.tabbarIndex = 0;
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:int = int(getArrayIndex(tabbar.tabbarIndex));
      var _loc3_:PetBadgeVo = vos[_loc2_];
      this.newDispatchEvent("event-click",_loc3_);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc7_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc6_:PetBadgeVo = null;
      var _loc5_:ResourceVO = null;
      var _loc2_:IconLoad = null;
      onePageNum = 5;
      _loc7_ = 0;
      while(_loc7_ < onePageNum)
      {
         _loc4_ = int(getArrayIndex(_loc7_));
         _loc3_ = mainPanel["b" + (int(_loc7_ + 1))].container;
         _loc3_.scaleX = _loc3_.scaleY = 0.63;
         _loc3_.removeChildren();
         if(tabbar)
         {
            tabbar.setTabbarHasNoEvent(_loc7_,false);
         }
         if(_loc4_ < total)
         {
            _loc6_ = vos[_loc4_];
            _loc5_ = ItemVoManager.getIns().getResourceVo(_loc6_.resourceId);
            _loc2_ = new IconLoad();
            _loc2_.load(_loc2_.getIconUrlByType("petBadge",_loc5_.icon1));
            _loc3_.addChild(_loc2_);
            if(tabbar)
            {
               tabbar.setTabbarHasNoEvent(_loc7_,true);
            }
         }
         _loc7_++;
      }
   }
   
   public function get firstVo() : PetBadgeVo
   {
      return vos[0];
   }
}
