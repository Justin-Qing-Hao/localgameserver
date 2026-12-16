package modules.petHorse.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.text.TextField;
   import models.vo.pet.PetFacadeVo;
   import modules.abc.TextAttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.PetDisplay;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class PHFacadeView extends PHAbagView
   {
      
      protected var listView:ListView;
      
      protected var fightHorseTabBar:McTabBar;
      
      protected var facadeVos:Array;
      
      protected var btnUse:McButton;
      
      protected var activePanel:ActivePanel;
      
      protected var petDisplay:PetDisplay;
      
      protected var vo:PetFacadeVo;
      
      protected var txtName:TextField;
      
      protected var tm:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      protected var btnSz:McMoreButton;
      
      public function PHFacadeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("petFacade");
         super.render();
         createText();
         fightPower = CreateComponent.getFightNumber(722,467,this);
         btnUse = this.createMcButton("btnUse");
         activePanel = new ActivePanel(this.getMc("activePanel"));
         activePanel.newAddEventListener("event-click",onActive);
         petDisplay = new PetDisplay();
         this.getMc("container").addChild(petDisplay);
         createListView();
         fightHorseTabBar = getMcTabBar(["change1","change2"]);
         fightHorseTabBar.tabbarIndex = 0;
         btnSz = createMcMoreButton("btn_sz",mainPanel);
      }
      
      private function createText() : void
      {
         txtName = this.createTextField(357,333,132,24,"center",18);
         tm = new TextAttrManager(this);
         tm.isAddEvent = true;
         tm.petFcade();
      }
      
      private function createListView() : void
      {
         listView = new ListView(this.mainPanel);
         listView.newAddEventListener("event-click",onClick);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.currentTarget == btnSz)
         {
            _loc2_ = param;
            _loc2_["show"] = btnSz.currentPage == 1 ? 2 : 1;
            this.alert(1036 + btnSz.currentPage);
            this.newDispatchEvent("event-click",_loc2_,"show");
         }
         else
         {
            this.newDispatchEvent("event-click",param,"use");
         }
      }
      
      protected function onActive(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param,"active");
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.vo = param1.data as PetFacadeVo;
         this.txtName.text = this.vo.name;
         this.updateItem();
         this.updateFight();
      }
      
      private function updateFight() : void
      {
         var _loc1_:Number = FightPowerManager.getIns().getFightPowerPet(this.vo.cloneToObject());
         fightPower.number = _loc1_;
         tm.hpMax.text = "" + vo.hpMax;
         tm.atk.text = "" + vo.atk;
         tm.hit.text = "" + vo.hit;
         tm.critical.text = "" + vo.critical;
         tm.lucky.text = "" + vo.lucky;
         tm.reHP.text = "" + vo.reHP;
         tm.phyDef.text = "" + vo.phyDef;
         tm.dodge.text = "" + vo.dodge;
         tm.toughness.text = "" + vo.toughness;
         tm.guardian.text = "" + vo.guardian;
         if(mainPanel["activePanel"].visible)
         {
            btnSz.buttonmc.visible = false;
         }
         else
         {
            btnSz.buttonmc.visible = !!_loc1_;
         }
      }
      
      protected function createPet() : void
      {
         if(petDisplay && petInfoVo)
         {
            petDisplay.changeFacade(this.vo);
            petDisplay.create(petInfoVo);
            this.setNoMouseEvent(petDisplay);
            btnSz.currentPage = petInfoVo.petItemVo.showFace == 1 ? 1 : 0;
         }
      }
      
      protected function updatePet() : void
      {
         petInfoVo = PetHorseManager.getIns().getPetInfoVoClone(data.entityId);
         this.listView.updateUse(petInfoVo);
         this.createPet();
      }
      
      override public function updateItem() : void
      {
         this.updatePet();
         var _loc1_:Number = this.vo.id;
         this.hide("activePanel");
         this.hide("btnUse");
         if(fightHorseTabBar)
         {
            fightHorseTabBar.tabbarIndex = petInfoVo.isPet ? 0 : 1;
         }
         if(_loc1_ == petInfoVo.petItemVo.facadeId)
         {
            this.show("btnUse");
            btnUse.isButtonModel = false;
            btnUse.removeEvent();
            btnUse.gotoStop(4);
            return;
         }
         var _loc2_:Boolean = false;
         for(var _loc3_:String in petInfoVo.petItemVo.facades)
         {
            if(_loc1_ == Number(_loc3_))
            {
               _loc2_ = true;
            }
         }
         if(_loc2_)
         {
            this.show("btnUse");
            btnUse.isButtonModel = true;
            btnUse.addEvent();
            btnUse.gotoStop(1);
         }
         else
         {
            this.show("activePanel");
            this.activePanel.setData(this.vo);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(petInfoVo)
         {
            if(this.fightHorseTabBar.tabbarIndex == 0)
            {
               petInfoVo.petItemVo.id = petInfoVo.petUserVo.configVo.id;
            }
            else
            {
               petInfoVo.petItemVo.id = petInfoVo.horseUserVo.configVo.id;
            }
            createPet();
         }
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:PetFacadeVo = null;
         var _loc7_:int = 0;
         var _loc6_:PetFacadeVo = null;
         var _loc5_:int = 0;
         petInfoVo = PetHorseManager.getIns().getPetInfoVoClone(param1.entityId);
         checkPetHorse();
         facadeVos = [];
         var _loc2_:Array = petInfoVo.configVo.facadeId;
         var _loc4_:Array = Unify.vos("PetFacade");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               if(_loc6_.id == _loc2_[_loc5_])
               {
                  if(_loc6_.id == petInfoVo.petItemVo.facadeId)
                  {
                     _loc3_ = _loc6_;
                  }
                  else
                  {
                     facadeVos.push(_loc6_);
                  }
               }
               _loc5_++;
            }
            _loc7_++;
         }
         if(_loc3_)
         {
            facadeVos.unshift(_loc3_);
         }
         listView.setData(facadeVos,petInfoVo.petItemVo.sex);
         listView.sendEvent();
      }
      
      private function checkPetHorse() : void
      {
         if(petInfoVo.isSwitch)
         {
            Unify.show(fightHorseTabBar.buttonmcs);
            if(petInfoVo.isPet)
            {
               fightHorseTabBar.setTabbarIndexNoEvent(0);
            }
            else
            {
               fightHorseTabBar.setTabbarIndexNoEvent(1);
            }
         }
         else
         {
            Unify.hide(fightHorseTabBar.buttonmcs);
            fightHorseTabBar.setTabbarIndexNoEvent(0);
         }
      }
      
      public function get param() : Object
      {
         return {
            "entityId":petInfoVo.petItemVo.entityId,
            "facadeId":this.vo.id
         };
      }
      
      public function get data() : Object
      {
         return {
            "entityId":petInfoVo.petItemVo.entityId,
            "petId":petInfoVo.petItemVo.id,
            "petLevel":petInfoVo.petUserVo.level
         };
      }
      
      override public function dispose() : void
      {
         if(petDisplay)
         {
            petDisplay.dispose();
            petDisplay = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.pet.PetFacadeVo;
import models.vo.pet.PetInfoVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPageArrowNoText;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class ListView extends BasicViewNumPageArrowNoText
{
   
   protected var tabbar:McTabBar;
   
   public function ListView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.createItem();
   }
   
   private function createItem() : void
   {
      var _loc3_:int = 0;
      var _loc2_:Item = null;
      onePageNum = 4;
      var _loc1_:Array = [];
      _loc3_ = 0;
      while(_loc3_ < onePageNum)
      {
         _loc2_ = new Item();
         mainPanel.addChild(_loc2_);
         items.push(_loc2_);
         _loc1_.push(_loc2_.getMainPanel());
         _loc3_++;
      }
      Unify.displayRank(items,1,0,11,142,140);
      tabbar = this.getMcTabBar(_loc1_);
      tabbar.tabbarIndex = 0;
   }
   
   public function setData(param1:Array, param2:int) : void
   {
      var _loc4_:int = 0;
      var _loc3_:Item = null;
      _loc4_ = 0;
      while(_loc4_ < items.length)
      {
         _loc3_ = items[_loc4_];
         _loc3_.sex = param2;
         _loc4_++;
      }
      this.setVosData(param1);
      this.createMcNumberBar();
      tabbar.tabbarIndex = 0;
   }
   
   public function updateUse(param1:PetInfoVo) : void
   {
      var _loc3_:int = 0;
      var _loc2_:Item = null;
      _loc3_ = 0;
      while(_loc3_ < items.length)
      {
         _loc2_ = items[_loc3_];
         _loc2_.useIcon.visible = false;
         if(_loc2_.vo)
         {
            if(_loc2_.vo.id == param1.petItemVo.facadeId)
            {
               _loc2_.useIcon.visible = true;
            }
         }
         _loc3_++;
      }
   }
   
   override protected function updateViewer(param1:int) : void
   {
      super.updateViewer(param1);
      if(tabbar)
      {
         tabbar.setAllCanSelect();
      }
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.sendEvent();
   }
   
   public function sendEvent() : void
   {
      var _loc1_:Item = items[tabbar.tabbarIndex];
      this.newDispatchEvent("event-click",_loc1_.vo);
   }
}

class Item extends BasicView implements IData
{
   
   private var load:IconLoad = new IconLoad();
   
   public var vo:PetFacadeVo;
   
   public var sex:int;
   
   public var useIcon:MovieClip;
   
   public function Item()
   {
      super();
      this.moduleName = "petHorse";
      this.mainPanel = this.addMovieClip("petFaceHead");
      this.useIcon = this.getMc("useIcon");
      this.getMc("container").addChild(load);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as PetFacadeVo;
      var _loc2_:String = sex == 1 ? vo.iconHead_male : vo.iconHead_female;
      load.clearData();
      if(_loc2_ != null)
      {
         load.load(load.getIconUrl(_loc2_));
      }
   }
}

class ActivePanel extends BasicView
{
   
   public function ActivePanel(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.propMessage = this.createPropBodyMessage(38,38);
      this.addItem(this.propMessage);
      this.addBtnEventByName("btn");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:PetFacadeVo = param1 as PetFacadeVo;
      this.removePropBodyAll(propMessage);
      var _loc2_:Number = Number(_loc5_.consume_subType);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_,0));
      var _loc3_:int = int(_loc5_.consume_count);
      var _loc4_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc2_,_loc3_);
      propMessage.propBodys[0].addFenShu(_loc4_.numFormat,_loc4_.colorItem);
      this.addPropBodyEvent(propMessage);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
