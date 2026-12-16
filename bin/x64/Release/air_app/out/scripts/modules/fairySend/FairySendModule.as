package modules.fairySend
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.FairySendVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.fairySend.model.FSendManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class FairySendModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var txtSend:TextField;
      
      private var txtRefresh:TextField;
      
      private var currVo:FairySendVo;
      
      public var numSend:int = 0;
      
      public var numRefresh:int = 0;
      
      public var numTicketRefresh:int = 0;
      
      public function FairySendModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.pos = _loc2_;
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,10,0,111,74);
         txtSend = this.createTextField(114,506,172,23,"right");
         txtRefresh = this.createTextField(542,506,192,23,"right");
         DateModelManager.getIns().addTimeFun(this.moduleName,updateTime);
         this.update();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1255);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         currVo = param1.data as FairySendVo;
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         numRefresh = FSendManager.getIns().refreshDayNum;
         if(numRefresh > 0)
         {
            txtRefresh.htmlText = TipsManager.common("今日剩余免费刷新次数：") + TipsManager.selectColor(String(numRefresh),"#CE550C");
         }
         else
         {
            numTicketRefresh = FSendManager.getIns().refreshTicketDayNum;
            txtRefresh.htmlText = TipsManager.common("今日剩余点券刷新次数：") + TipsManager.selectColor(String(numTicketRefresh),"#CE550C");
            Unify.temporary(mainPanel.btn_refresh);
            Unify.temporary(txtRefresh);
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = items[_loc2_];
            _loc1_.setData(_loc2_);
            _loc2_++;
         }
         this.updateNum();
      }
      
      public function updateNum() : void
      {
         numSend = FSendManager.getIns().sendDayNum;
         txtSend.htmlText = TipsManager.common("今日剩余派遣次数：") + TipsManager.selectColor(String(numSend),"#CE550C");
         this.getBtn("btn_add").visible = numSend == 0;
      }
      
      public function select(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.vo == currVo)
            {
               _loc2_.select(param1);
            }
            _loc3_++;
         }
      }
      
      private function updateTime() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = items[_loc2_];
            _loc1_.updateTime();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         DateModelManager.getIns().removeTimeFun(this.moduleName);
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.FairyManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.FairySendVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.fairySend.model.FSendManager;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var propFairy:PropMessage;
   
   private var txtTime:TextField;
   
   private var txtName:TextField;
   
   private var txtTip1:TextField;
   
   private var txtTip2:TextField;
   
   private var scoreIcon:MovieClip;
   
   private var iconLoad:IconLoad;
   
   private var btnAdd:SimpleButton;
   
   private var btnReward:SimpleButton;
   
   private var btnGo:SimpleButton;
   
   private var btnComplete:SimpleButton;
   
   private var btnReturn:SimpleButton;
   
   public var vo:FairySendVo;
   
   public var pos:int = 0;
   
   private var so:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("itemPanel");
      propMessage = this.createPropBodyMessage(64,175,2,2,20);
      propFairy = this.createPropBodyMessage(48,316,2,2,20);
      scoreIcon = this.getMc("scoreIcon");
      this.createTitleText(16,249,54,"耗时：",0,"left",16,13522188);
      this.createTitleText(16,270,54,"需要：",0,"left",16,13522188);
      txtName = this.createTextField(68,7,94,27,"center",20);
      txtTime = this.createTextField(64,249,100,27,"left",16);
      txtTip1 = this.createTextField(64,270,160,27,"left",16);
      txtTip2 = this.createTextField(64,292,160,27,"left",16);
      iconLoad = new IconLoad();
      this.getMc("container").addChild(iconLoad);
      btnAdd = this.getBtn("btn_add");
      this.addChild(btnAdd);
      btnAdd.x = 145;
      btnAdd.y = 334;
      btnReward = this.getBtn("btn_reward");
      btnGo = this.getBtn("btn_go");
      btnComplete = this.getBtn("btn_complete");
      btnReturn = this.getBtn("btn_return");
      btnReward.x = btnGo.x;
      btnComplete.y = btnReturn.y = btnGo.y;
      Unify.hide(btnReward,btnComplete,btnReturn);
      this.addBtnEventByName("btn_add");
      this.addBtnEventByName("btn_go");
      this.addBtnEventByName("btn_reward");
      this.addBtnEventByName("btn_complete");
      this.addBtnEventByName("btn_return");
   }
   
   public function setData(param1:int) : void
   {
      var _loc8_:int = 0;
      var _loc7_:Object = null;
      var _loc4_:ItemVo = null;
      so = FSendManager.getIns().getSData(param1);
      if(!so)
      {
         return;
      }
      vo = Unify.vo(so.id,"FairySend");
      txtName.text = vo.name;
      scoreIcon.gotoAndStop(vo.level);
      iconLoad.load(iconLoad.getIconUrlByType("fairy",vo.icon));
      this.removePropBodyAll(propMessage);
      this.removePropBodyAll(propFairy);
      _loc8_ = 0;
      while(_loc8_ < so.reward.length)
      {
         _loc7_ = so.reward[_loc8_];
         if(_loc8_ < propMessage.propBodys.length)
         {
            propMessage.propBodys[_loc8_].addPropByItemVo(new ItemVo(_loc7_.subType,_loc7_.count));
         }
         _loc8_++;
      }
      this.addPropBodyEvent(propMessage);
      var _loc6_:Boolean = so.fairy && so.fairy.length > 0;
      btnAdd.visible = !_loc6_;
      btnGo.visible = !_loc6_;
      btnReward.visible = _loc6_;
      if(_loc6_)
      {
         _loc8_ = 0;
         while(_loc8_ < 2)
         {
            _loc4_ = FairyManager.getIns().getActiveFairy(so.fairy[_loc8_]);
            propFairy.propBodys[_loc8_].addPropByItemVo(_loc4_);
            _loc8_++;
         }
      }
      else
      {
         _loc4_ = FSendManager.getIns().select1(vo);
         if(_loc4_)
         {
            this.imageIsGray(propFairy.propBodys[0],false);
            propFairy.propBodys[0].addPropByItemVo(_loc4_);
         }
      }
      this.addPropBodyEvent(propFairy);
      var _loc2_:Boolean = !!_loc4_;
      this.buttonIsGray(this.getBtn("btn_add"),!_loc2_);
      this.buttonIsGray(this.getBtn("btn_go"),!_loc2_);
      var _loc3_:String = _loc2_ ? "#009900" : "#ff0000";
      var _loc5_:Array = vo.describe.split("\n");
      if(_loc6_)
      {
         txtTip1.htmlText = TipsManager.selectColor(_loc5_[0],_loc3_);
         txtTip2.htmlText = TipsManager.selectColor(_loc5_[1],_loc3_);
      }
      else
      {
         txtTip1.htmlText = TipsManager.selectColor(_loc5_[0],_loc3_);
         txtTip2.name = _loc5_[1];
         this.setRedText();
      }
      if(!_loc2_)
      {
         _loc4_ = FSendManager.getIns().getNoFairy(vo);
         propFairy.propBodys[0].addPropByItemVo(_loc4_);
         this.imageIsGray(propFairy.propBodys[0],true);
      }
      this.updateTime();
   }
   
   public function select(param1:Object) : void
   {
      var _loc3_:ItemVo = param1 as ItemVo;
      propFairy.propBodys[1].addPropByItemVo(_loc3_);
      this.addPropBodyEvent(propFairy);
      this.btnAdd.visible = false;
      var _loc2_:String = _loc3_.step >= vo.condition_2 ? "#009900" : "#ff0000";
      txtTip2.htmlText = TipsManager.selectColor(txtTip2.name,_loc2_);
   }
   
   private function setRedText() : void
   {
      txtTip2.htmlText = TipsManager.selectColor(txtTip2.name,"#ff0000");
   }
   
   public function updateTime() : void
   {
      if(so)
      {
         if(so.expiredTime > 0)
         {
            txtTime.text = DateModelManager.getIns().getReTime(so.expiredTime);
            if(txtTime.text == "00:00:00")
            {
               Unify.hide(btnReturn,btnComplete);
               Unify.show(btnReward);
            }
            else
            {
               Unify.show(btnReturn,btnComplete);
               Unify.hide(btnReward);
            }
         }
         else
         {
            txtTime.text = vo.cd / 60 + "小时";
            Unify.hide(btnReturn,btnComplete,btnReward);
            Unify.show(btnGo);
         }
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc3_:Object = null;
      var _loc2_:String = param1.target.name;
      if(_loc2_ == "btn_add")
      {
         _loc3_ = vo;
         if(!so)
         {
            this.alert(0,"当前无任务");
            return;
         }
      }
      else if(_loc2_ == "btn_go")
      {
         if(!propFairy.propBodys[1].prop)
         {
            this.alert(0,"请先选择幻兽");
            return;
         }
         _loc3_ = {
            "pos":pos,
            "ids":[propFairy.propBodys[0].prop.itemVo.entityId,propFairy.propBodys[1].prop.itemVo.entityId]
         };
      }
      else
      {
         _loc3_ = {"pos":pos};
      }
      this.newDispatchEvent("event-click",_loc3_,_loc2_);
   }
   
   override protected function onClickPropHandler(param1:PropBody) : void
   {
      if(param1.parent == propFairy)
      {
         if(param1.prop && param1 == propFairy.propBodys[1])
         {
            if(so.expiredTime == 0)
            {
               param1.removeProp();
               this.setRedText();
               this.btnAdd.visible = true;
            }
         }
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_add");
      this.removeBtnEventByName("btn_go");
      super.dispose();
   }
}
