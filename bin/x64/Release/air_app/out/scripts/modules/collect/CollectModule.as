package modules.collect
{
   import com.ywxgame.models.manager.CollectManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.collect.model.CollectProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CollectModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var total:int = 3;
      
      private var tabbar:McTabBar;
      
      public function CollectModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(604);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.index = _loc2_;
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,-2,0,118,114);
         this.update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            Unify.show(this.items);
         }
         else
         {
            Unify.hide(this.items);
         }
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         CollectProxy.selectPos = _loc2_.index;
         CollectProxy.must = _loc2_.must;
         this.newDispatchEvent(param1.type,param1.data,_loc2_.index);
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Item = null;
         var _loc3_:Object = null;
         var _loc2_:Object = CollectManager.getIns().collectData;
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc1_ = items[_loc4_];
            _loc3_ = _loc2_[_loc1_.index];
            _loc1_.setData(_loc3_);
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         super.dispose();
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].dispose();
            _loc1_++;
         }
      }
   }
}

import com.ywxgame.models.manager.CollectManager;
import com.ywxgame.models.manager.PetHorseManager;
import com.ywxgame.models.vo.CollectServerVo;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.vo.module.CollectVo;
import models.vo.pet.PetInfoVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.PetDisplay;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.time.ITime;
import modules.utils.time.TimeFactory;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var btn_add:SimpleButton;
   
   private var btn_get:SimpleButton;
   
   private var btn_return:SimpleButton;
   
   private var btn_double:SimpleButton;
   
   private var btn_reGo:SimpleButton;
   
   private var btn_removeCd:SimpleButton;
   
   private var propBg:MovieClip;
   
   private var txtName:TextField;
   
   private var txtLevel:TextField;
   
   private var txtTime:TextField;
   
   private var txtTitle:TextField;
   
   private var txtTicket:TextField;
   
   private var vo:CollectServerVo;
   
   private var petDisplay:PetDisplay;
   
   private var container:MovieClip;
   
   private var petVo:PetInfoVo;
   
   private var propBody:PropBody;
   
   private var timeName:String;
   
   private var mcBtn:McMoreButton;
   
   public var must:int = 0;
   
   public var index:int = 0;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("homeItem");
      this.mainPanel.mouseEnabled = false;
      this.mouseEnabled = false;
      btn_add = this.addBtnEventByName("btn_add");
      btn_get = this.addBtnEventByName("btn_get");
      btn_return = this.addBtnEventByName("btn_return");
      btn_double = this.addBtnEventByName("btn_double");
      btn_reGo = this.addBtnEventByName("btn_reGo");
      btn_removeCd = this.addBtnEventByName("btn_removeCd");
      btn_reGo.y = btn_get.y;
      if(GameData.isRelease)
      {
         btn_removeCd.y = -1000;
      }
      propBg = this.getMc("propBg");
      container = this.getMc("container");
      container.mouseEnabled = container.mouseChildren = false;
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
      txtName = this.createTextField(77,1,90,25,"center",18);
      txtLevel = this.createTextField(91,30,58,27,"center",20,16776960,true,6233605);
      txtTime = this.createTextField(79,236,82,27,"center",18,16777215,true,6233605);
      txtTitle = this.createTextField(50,260,135,25,"center",18);
      txtTicket = this.createTextField(32,226,201,23,"left",14);
      this.propMessage = this.createPropBodyMessage(89,301);
      propBody = this.propMessage.propBodys[0];
      vo = new CollectServerVo();
      mcBtn = this.createMcMoreButton("b4");
      mcBtn.buttonmc.visible = false;
      this.removeData();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",param1.currentTarget.name);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      mcBtn.currentPage = 1 - mcBtn.currentPage;
      must = mcBtn.currentPage;
   }
   
   protected function initMust() : void
   {
      mcBtn.currentPage = 0;
      must = 0;
   }
   
   protected function removeData() : void
   {
      TimeFactory.getIns().removeTime(timeName);
      Unify.hide(btn_get,btn_return,btn_double,btn_reGo,propBg,propBody,btn_removeCd);
      txtName.text = txtLevel.text = txtTime.text = "";
      txtTitle.text = Unify.tip(608);
      petDisplay.removePet();
      Unify.show(btn_add);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:Number = NaN;
      var _loc2_:ITime = null;
      var _loc4_:CollectVo = null;
      var _loc6_:Array = null;
      var _loc7_:int = 0;
      var _loc8_:int = 0;
      var _loc3_:Object = null;
      if(param1 == null)
      {
         this.removeData();
         return;
      }
      vo.buildFromObject(param1);
      petVo = new PetInfoVo();
      petVo.updateItem(param1.pet);
      PetHorseManager.getIns().addUseVo(petVo,param1.pet);
      initMust();
      Unify.hide(btn_get,btn_return,btn_double,btn_add,btn_reGo,btn_removeCd);
      Unify.show(propBody,propBg);
      this.removePropBodyAll(propMessage);
      propBody.addPropByItemVo(new ItemVo(vo.collectId,0));
      propBody.addFenShu("" + vo.outputCount);
      this.addPropBodyEvent(propMessage);
      this.txtName.text = petVo.petItemVo.petName;
      this.txtLevel.text = Unify.getLevelFormat(petVo.petItemVo.level);
      TimeFactory.getIns().removeTime(timeName);
      this.txtTime.text = "";
      this.createRole();
      Unify.hide(mcBtn.buttonmc,txtTicket);
      if(vo.reward == 0)
      {
         this.txtTitle.text = "采集结束可领取";
         _loc5_ = Number(vo.remainTime);
         if(_loc5_ > 0)
         {
            Unify.show(btn_return,btn_removeCd);
            timeName = "Collect" + index;
            _loc2_ = TimeFactory.getIns().createTime(timeName);
            _loc2_.showNum = 3;
            _loc2_.setBackFunction(onTime);
            _loc2_.setTimeStart(_loc5_ / 1000);
         }
         else
         {
            Unify.show(btn_get,btn_double);
            Unify.show(mcBtn.buttonmc,txtTicket);
         }
      }
      else
      {
         this.txtTitle.text = "材料已领取";
         this.txtTime.text = "";
         Unify.show(btn_reGo);
      }
      if(btn_get.visible)
      {
         _loc4_ = Unify.vo(vo.collectId,"Collect") as CollectVo;
         txtTicket.text = Unify.tip(1031,_loc4_.mustTicket);
         _loc6_ = _loc4_.photoId.split(";");
         _loc7_ = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc3_ = CollectManager.getIns().getPhotoData(_loc6_[_loc8_]);
            if(_loc3_)
            {
               _loc7_++;
            }
            if(_loc4_.photoId == "-1" || _loc7_ == _loc6_.length)
            {
               Unify.hide(mcBtn.buttonmc,txtTicket);
            }
            _loc8_++;
         }
      }
   }
   
   private function onTime(param1:Object) : void
   {
      txtTime.text = param1.show;
      if(param1.value == 0)
      {
         this.txtTime.text = "";
         Unify.hide(btn_removeCd,btn_return);
         Unify.show(btn_get,btn_double);
         Unify.show(mcBtn.buttonmc,txtTicket);
      }
   }
   
   private function createRole() : void
   {
      petDisplay.create(petVo,true);
   }
   
   override public function dispose() : void
   {
      super.dispose();
      this.removeData();
   }
}
