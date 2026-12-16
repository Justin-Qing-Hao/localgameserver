package modules.halo
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.HaloManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.HaloVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicHelp;
   import modules.utils.CreateComponent;
   import modules.utils.MarkLabel;
   import modules.utils.MaterialManager;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class HaloModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var mcNumberBar:McNumberBar;
      
      private var data:Array;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var currPropBody:PropBody;
      
      private var tm:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      private var markLabel:MarkLabel;
      
      private var red:Sprite;
      
      public function HaloModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         red = Unify.redSprite;
         red.visible = false;
         this.getMc("btn3").addChild(red);
         tm = new TextAttrManager(mainPanel);
         tm.isAddEvent = true;
         tm.halo();
         fightPower = CreateComponent.getFightNumber(682,80,this);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         lightSelect = MaterialManager.getIns().getMovieClip("selectLight");
         lightSelect.gotoAndStop(2);
         lightMove = MaterialManager.getIns().getMovieClip("selectLight");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         onePageNum = 6;
         propMessage = this.createPropBodyMessage(116,116,onePageNum,1,5,5);
         this.createData();
         this.createMcNumberBar();
         this.update();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(906);
         markLabel = new MarkLabel(this.moduleName);
         markLabel.setPropMessage(propMessage);
         this.addChild(markLabel);
      }
      
      private function createData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         this.data = Unify.vos("Halo");
         Unify.arraySortByParam(this.data,"order");
         _loc2_ = 0;
         while(_loc2_ < this.data.length)
         {
            _loc1_ = this.data[_loc2_];
            if(HaloManager.getIns().getBody() == _loc1_.id)
            {
               this.data.splice(_loc2_,1);
               this.data.unshift(_loc1_);
               break;
            }
            _loc2_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         this.setChidUp();
      }
      
      private function setChidUp() : void
      {
         var _loc1_:int = 0;
         if(tabbar)
         {
            _loc1_ = 0;
            while(_loc1_ < tabbar.buttonmcs.length)
            {
               this.addChild(tabbar.buttonmcs[_loc1_]);
               _loc1_++;
            }
         }
         if(propMessage)
         {
            this.addChild(mainPanel["btn_remove"]);
            this.addChild(mainPanel["btn_add"]);
            this.addChild(propMessage);
         }
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(data.length,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
         this.setChidUp();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:HaloVo = null;
         this.removeLight(lightSelect);
         this.removeLight(lightMove);
         this.removePropBodyAll(propMessage);
         var _loc3_:int = int(param1.data) - 1;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc5_ = _loc6_ + _loc3_ * onePageNum;
            if(_loc5_ < data.length)
            {
               _loc4_ = new ItemVo();
               _loc2_ = data[_loc5_];
               _loc4_.setItemIdNum(_loc2_.id,0);
               propMessage.propBodys[_loc6_].data = _loc2_;
               propMessage.propBodys[_loc6_].addPropByItemVo(_loc4_);
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
         this.selectProp(propMessage.propBodys[0]);
      }
      
      protected function removeLight(param1:MovieClip) : void
      {
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            if(param1.type == "click")
            {
               this.selectProp(_loc2_);
            }
            else if(param1.type == "mouseOver")
            {
               propMessage.addChild(lightMove);
               lightMove.x = _loc2_.x;
               lightMove.y = _loc2_.y;
               _loc2_.addEventListener("mouseOut",onOut);
            }
         }
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         _loc2_.removeEventListener("mouseOut",onOut);
         this.removeLight(lightMove);
      }
      
      protected function selectProp(param1:PropBody) : void
      {
         currPropBody = param1;
         propMessage.addChild(lightSelect);
         lightSelect.x = param1.x;
         lightSelect.y = param1.y;
         this.newDispatchEvent("event-click",param1.data);
         updateMark();
      }
      
      public function selectFirst() : void
      {
         this.selectProp(propMessage.propBodys[0]);
      }
      
      public function updateMark() : void
      {
         markLabel && markLabel.update();
         var _loc2_:HaloVo = Unify.vo(currPropBody.prop.ID,"Halo");
         var _loc1_:Boolean = HaloManager.getIns().checkHaloFacade(_loc2_);
         red.visible = _loc1_;
      }
      
      public function update() : void
      {
         var _loc1_:ItemVo = HaloManager.getIns().getHaloAllAttribute();
         tm.hpMax.text = "" + Unify.round(_loc1_.allhpMax);
         tm.atk.text = "" + Unify.round(_loc1_.allatk);
         tm.reHP.text = "" + Unify.round(_loc1_.allreHP);
         tm.hit.text = "" + Unify.round(_loc1_.allhit);
         tm.critical.text = "" + Unify.round(_loc1_.allcritical);
         tm.lucky.text = "" + Unify.round(_loc1_.alllucky);
         tm.mpMax.text = "" + Unify.round(_loc1_.allmpMax);
         tm.phyDef.text = "" + Unify.round(_loc1_.allphyDef);
         tm.reMP.text = "" + Unify.round(_loc1_.allreMP);
         tm.dodge.text = "" + Unify.round(_loc1_.alldodge);
         tm.toughness.text = "" + Unify.round(_loc1_.alltoughness);
         tm.guardian.text = "" + Unify.round(_loc1_.allguardian);
         fightPower.number = this.getFightPower(_loc1_);
         this.updateMark();
      }
      
      protected function getFightPower(param1:ItemVo) : int
      {
         return FightPowerManager.getIns().getFightPowerByItemVo(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

