package modules.petQualityUp.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetLabelVo;
   import models.vo.pet.PetRecommendVo;
   import modules.basic.BasicView;
   import modules.petQualityUp.controller.SelectPetCmd;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class SystemRecommendView extends BasicView
   {
      
      private var vos:Array;
      
      private var items:Array = [];
      
      private var recommendId:int;
      
      private var sex:int;
      
      private var txtMoney:TextField;
      
      private var tabbar:McTabBar;
      
      private var petLabelVo:PetLabelVo;
      
      public function SystemRecommendView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("systemRecommendPanel");
         super.render();
         txtMoney = this.createTextField(711,483,154,25,"left",18);
         this.createItem();
         this.update();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc1_ = new Item(mainPanel["item" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(SelectPetCmd.checkPos("NO_PET"))
         {
            this.newDispatchEvent(param1.type,param1.data);
         }
         else
         {
            alert(0,"位置已满");
         }
      }
      
      public function createMcTabBar() : void
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:PetHead = null;
         var _loc3_:MovieClip = null;
         var _loc2_:McButton = null;
         if(tabbar)
         {
            _loc1_ = tabbar.buttonmcs;
            while(_loc1_.length > 0)
            {
               this.removeChild(_loc1_[0]);
               _loc1_.splice(0,1);
            }
            tabbar.newRemoveEventListener("change",onTabbarChange);
            tabbar.removeFromParent(true);
            tabbar = null;
         }
         tabbar = new McTabBar();
         var _loc6_:Array = petLabelVo.petLabels;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = new PetHead(this.moduleName);
            _loc4_.setData(_loc6_[_loc5_]);
            _loc3_ = _loc4_.getMainPanel();
            _loc2_ = new McButton();
            _loc2_.buttonmc = _loc3_;
            tabbar.addMcItem(_loc2_);
            this.addChild(_loc3_);
            _loc5_++;
         }
         Unify.displayRank(tabbar.buttonmcs,tabbar.buttonmcs.length,0,0,60,478);
         tabbar.newAddEventListener("change",onTabbarChange);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc7_:int = 0;
         var _loc2_:String = null;
         var _loc6_:PetRecommendVo = null;
         var _loc3_:Item = null;
         var _loc4_:String = petLabelVo["label" + (int(tabbar.tabbarIndex + 1))];
         var _loc5_:String = _loc4_.split(",")[sex - 1];
         var _loc8_:Array = _loc5_.split(";");
         _loc7_ = 0;
         while(_loc7_ < _loc8_.length)
         {
            _loc2_ = _loc8_[_loc7_];
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"PetRecommend") as PetRecommendVo;
            _loc3_ = items[_loc7_];
            _loc3_.setData(_loc6_);
            _loc7_++;
         }
      }
      
      private function update() : void
      {
         if(recommendId)
         {
            petLabelVo = Unify.vo(recommendId,"PetLabel") as PetLabelVo;
            this.createMcTabBar();
         }
         txtMoney.text = ItemVoManager.getIns().getPropName(101705003) + "：" + BagModelManager.getIns().getUseItemNumById(101705003);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Array = String(param1).split("_");
         recommendId = _loc2_[0];
         sex = _loc2_[1];
         this.update();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(isActivity)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.vo.module.ItemVoManager;
import models.vo.pet.PetInfoVo;
import models.vo.pet.PetLibVo;
import models.vo.pet.PetRecommendVo;
import modules.basic.BasicListItem;
import org.moon.TipsManager;
import viewers.component.ManDisplay;

class Item extends BasicListItem
{
   
   protected var level:MovieClip;
   
   protected var star:MovieClip;
   
   protected var container:MovieClip;
   
   protected var sex:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var petInfoVo:PetInfoVo;
   
   private var petTip:MovieClip;
   
   private var roleDisplay:ManDisplay;
   
   private var index:int = 1;
   
   public function Item(param1:MovieClip)
   {
      super(null,0,0,null);
      this.mainPanel = param1;
      this.index = int(param1.name.substr(4,1));
      this.initView();
   }
   
   protected function initView() : void
   {
      txtName = this.createTextField(27,282,154,25,"center",18);
      this.setSave();
   }
   
   protected function setSave() : void
   {
      btn = mainPanel["btn"];
      level = mainPanel["level"];
      star = mainPanel["star"];
      container = mainPanel["container"];
      sex = mainPanel["sex"];
      mainPanel.addChild(txtName);
      level.gotoAndStop(index);
      btn.addEventListener("click",onClick);
      petTip = mainPanel["petTip"];
      petTip.alpha = 0;
      petTip.addEventListener("mouseOver",onOver);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showPetTips(petInfoVo,petTip);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",petInfoVo);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc3_:PetRecommendVo = param1 as PetRecommendVo;
      var _loc4_:PetLibVo = ItemVoManager.getIns().getConfigVoById(_loc3_.petLibId,"PetLib") as PetLibVo;
      var _loc2_:Object = _loc4_.cloneToObject();
      petInfoVo = PetHorseManager.getIns().getPetInfoVoByData(_loc2_);
      sex.gotoAndStop(petInfoVo.petItemVo.sex);
      star.gotoAndStop(petInfoVo.petItemVo.quality);
      petInfoVo.petItemVo.data = {"recommendId":_loc3_.id};
      txtName.text = ItemVoManager.getIns().getPropName(_loc3_.consume_subType) + "x" + _loc3_.consume_count;
      this.createRole();
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         container.removeChild(roleDisplay.gameObject);
         roleDisplay.Destroy();
         roleDisplay = null;
      }
   }
   
   private function createRole() : void
   {
      removeRole();
      roleDisplay = new ManDisplay(petInfoVo.petItemVo.id,petInfoVo.uservo,0,0);
      container.addChild(roleDisplay.gameObject);
   }
   
   override public function dispose() : void
   {
      if(isActivity)
      {
         petTip.removeEventListener("mouseOver",onOver);
         btn.removeEventListener("click",onClick);
         petInfoVo = null;
         this.removeRole();
      }
      super.dispose();
   }
}

class PetHead extends BasicListItem
{
   
   public function PetHead(param1:*)
   {
      super(null,0,0,null);
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("petHead");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc2_:int = int(param1);
      this.getPetHead(mainPanel.container,_loc2_);
   }
}
