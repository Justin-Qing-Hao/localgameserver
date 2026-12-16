package modules.signinReward.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.signinReward.iface.ISignin;
   import org.moon.event.MoonEvent;
   
   public class ChineseNewYear extends SigninBasic implements ISignin
   {
      
      private var items:Array = [];
      
      private var itemTotals:Array = [];
      
      private var txtTime:TextField;
      
      public function ChineseNewYear()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("chineseNewYear");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         this.createItem();
         txtTime = this.createTextField(362,562,215,23,"center",18,16763904);
         txtTime.text = ItemVoManager.getIns().getTipsContentById(330);
         update();
      }
      
      protected function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Item = null;
         var _loc3_:Object = null;
         var _loc2_:ItemTotal = null;
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc1_ = new Item(mainPanel["item_" + _loc4_]);
            _loc3_ = datas[_loc4_];
            _loc1_.setIndex(_loc4_ + 1);
            _loc1_.setData(_loc3_);
            _loc1_.newAddEventListener("event-click",onSignIn);
            this.items.push(_loc1_);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc2_ = new ItemTotal(mainPanel["itemTotal_" + _loc4_]);
            _loc2_.newAddEventListener("event-click",onReward);
            _loc2_.setData(_loc4_);
            this.itemTotals.push(_loc2_);
            _loc4_++;
         }
      }
      
      protected function onSignIn(param1:MoonEvent) : void
      {
         this.callSignIn(param1.data);
      }
      
      protected function onReward(param1:MoonEvent) : void
      {
         this.callGetReward(param1.data);
      }
      
      override public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:ItemTotal = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc1_ = items[_loc3_];
            _loc1_.updateItem();
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < itemTotals.length)
         {
            _loc2_ = itemTotals[_loc3_];
            _loc2_.updateItem();
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:ItemTotal = null;
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
            _loc3_ = 0;
            while(_loc3_ < items.length)
            {
               _loc1_ = items[_loc3_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc3_++;
            }
            _loc3_ = 0;
            while(_loc3_ < itemTotals.length)
            {
               _loc2_ = itemTotals[_loc3_];
               _loc2_.dispose();
               _loc2_ = null;
               _loc3_++;
            }
            items = null;
            itemTotals = null;
         }
         super.dispose();
      }
   }
}

import com.greensock.TweenLite;
import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.SignInRewardManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.geom.Point;
import flash.geom.Rectangle;
import models.GameData;
import models.configs.CommonConfig;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.SignInVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.ResigninView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IUpdate
{
   
   protected var vo:SignInVo;
   
   protected var container:MovieClip;
   
   protected var status:int;
   
   protected var propBody:PropBody;
   
   protected var txtMc:MovieClip;
   
   protected var effect:MovieClip;
   
   protected var resign:ResigninView;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      container = param1["container"];
      txtMc = container["txtMc"];
      effect = param1["effect"];
      mainPanel.hitArea.alpha = 0;
      txtMc.stop();
      setNoMouseEvent(effect);
      mainPanel.buttonMode = true;
      mainPanel.addEventListener("mouseOver",onOver);
      resign = new ResigninView();
      resign.shopType = 12;
      resign.newAddEventListener("event-click",onResign);
   }
   
   public function setIndex(param1:int) : void
   {
      txtMc.gotoAndStop(param1);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:String = txtMc.currentLabel;
      if(_loc2_ == "qiandao")
      {
         send({});
      }
      else if(_loc2_ == "buqian")
      {
         if(vo.reType == 2)
         {
            mainPanel.parent.addChild(resign);
         }
         else if(vo.reType != 1)
         {
            if(vo.reType == 0)
            {
               ticketSend(vo.signinPointTicket,"补签吗？",_loc2_);
            }
         }
      }
      else if(_loc2_ == "tiqianqian")
      {
         ticketSend(vo.aheadTicket,"提前签到吗？",_loc2_);
      }
   }
   
   private function ticketSend(param1:int, param2:String, param3:String) : void
   {
      var num:int = param1;
      var tip:String = param2;
      var label:String = param3;
      var data:Object = {
         "day":vo.id,
         "type":0
      };
      data["label"] = label;
      againSure(0,"你确定花费" + num + "点券" + tip).backFunction = function():void
      {
         send(data);
      };
   }
   
   protected function onResign(param1:Object) : void
   {
      resign.removeFromParent();
      var _loc2_:Object = {
         "day":vo.id,
         "type":param1.data
      };
      send(_loc2_);
   }
   
   protected function send(param1:Object = null) : void
   {
      mainPanel.stage.removeEventListener("mouseMove",onMove);
      newDispatchEvent("event-click",param1);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      status = 0;
      TweenLite.to(container,0.2,{
         "scaleX":0,
         "onComplete":onComplete
      });
      mainPanel.removeEventListener("mouseOver",onOver);
      mainPanel.stage.addEventListener("mouseMove",onMove);
   }
   
   private function onMove(param1:MouseEvent) : void
   {
      var _loc3_:MovieClip = mainPanel.hitArea as MovieClip;
      var _loc2_:Rectangle = _loc3_.getBounds(_loc3_);
      if(!_loc2_.containsPoint(new Point(_loc3_.mouseX,_loc3_.mouseY)))
      {
         this.moveOut();
      }
   }
   
   protected function onComplete() : void
   {
      Unify.hide(txtMc,propBody);
      if(status == 0)
      {
         propBody.visible = true;
      }
      else
      {
         txtMc.visible = true;
      }
      TweenLite.to(container,0.2,{"scaleX":1});
   }
   
   protected function moveOut() : void
   {
      status = 1;
      TweenLite.to(container,0.2,{
         "scaleX":0,
         "onComplete":onComplete
      });
      mainPanel.addEventListener("mouseOver",onOver);
      mainPanel.stage.removeEventListener("mouseMove",onMove);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as SignInVo;
      resign.setData(vo);
      startLoad();
      setSignData();
   }
   
   public function updateItem() : void
   {
      setSignData();
   }
   
   private function setSignData() : void
   {
      var _loc5_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
      var _loc4_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime - DateModelManager.getIns().oneDayMillisecond);
      var _loc1_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime + DateModelManager.getIns().oneDayMillisecond);
      var _loc3_:String = DateModelManager.getIns().getYearMonthDate(vo.data);
      var _loc2_:Object = SignInRewardManager.getIns().day;
      effect.stop();
      effect.visible = false;
      mainPanel.removeEventListener("click",onClick);
      if(_loc2_.hasOwnProperty(_loc3_))
      {
         mainPanel.removeEventListener("mouseOver",onOver);
         txtMc.visible = false;
         propBody.visible = true;
      }
      else if(_loc3_ < _loc5_)
      {
         txtMc.gotoAndStop("buqian");
         mainPanel.addEventListener("click",onClick);
      }
      else if(_loc3_ == _loc5_)
      {
         txtMc.gotoAndStop("qiandao");
         mainPanel.addEventListener("click",onClick);
         effect.visible = true;
         effect.play();
      }
      else if(vo.prevId == 0 || _loc2_.hasOwnProperty(vo.prevId))
      {
         txtMc.gotoAndStop("tiqianqian");
         mainPanel.addEventListener("click",onClick);
      }
   }
   
   private function startLoad() : void
   {
      propMessage = this.createPropBodyMessage();
      propBody = propMessage.propBodys[0];
      propBody.x = propBody.y = -30;
      container.addChild(propBody);
      propBody.visible = false;
      propBody.addPropByItemVo(new ItemVo(int(vo.subType),0));
      propBody.getPropBg().visible = false;
      addPropBodyEvent(propMessage);
   }
   
   override public function dispose() : void
   {
      mainPanel.removeEventListener("mouseOver",onOver);
      mainPanel.stage.removeEventListener("mouseMove",onMove);
      mainPanel.removeEventListener("click",onClick);
      removePropBodyAll(propMessage);
      propMessage = null;
      vo = null;
      resign.removeFromParent(true);
      resign = null;
      super.dispose();
   }
}

class ItemTotal extends BasicView implements IData, IUpdate
{
   
   protected var mcBtn:McButton;
   
   protected var signInTotal:int;
   
   protected var rewardId:int;
   
   protected var index:int;
   
   public function ItemTotal(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      mcBtn = this.createMcButton("mcBtn");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:ItemVo = null;
      index = int(param1);
      rewardId = CommonConfig.signInReward.split(";")[index];
      signInTotal = CommonConfig.signInTotal.split(";")[index];
      var _loc4_:RewardVo = ItemVoManager.getIns().getConfigVoById(rewardId,"Reward") as RewardVo;
      var _loc3_:int = int(_loc4_.itemIds.length);
      propMessage = this.createPropBodyMessage(17,26,_loc3_,3,3,3);
      this.mainPanel.addChild(propMessage);
      _loc5_ = 0;
      while(_loc5_ < _loc3_)
      {
         _loc2_ = new ItemVo(_loc4_.itemIds[_loc5_],_loc4_.itemNums[_loc5_]);
         propMessage.propBodys[_loc5_].addPropByItemVo(_loc2_);
         _loc5_++;
      }
      addPropBodyEvent(propMessage);
      checkMcButton();
   }
   
   protected function checkMcButton() : void
   {
      var _loc4_:int = 0;
      var _loc1_:Object = SignInRewardManager.getIns().day;
      var _loc3_:Object = SignInRewardManager.getIns().reward;
      mcBtn.removeEvent();
      mcBtn.buttonIsEnabled(false);
      if(_loc3_.hasOwnProperty(rewardId))
      {
         mcBtn.buttonmc.filters = null;
         mcBtn.buttonmc.gotoAndStop(mcBtn.buttonmc.totalFrames);
      }
      else
      {
         _loc4_ = 0;
         for(var _loc2_:String in _loc1_)
         {
            _loc4_++;
         }
         if(_loc4_ >= signInTotal)
         {
            mcBtn.addEvent();
            mcBtn.buttonIsEnabled(true);
         }
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"i":index});
   }
   
   public function updateItem() : void
   {
      checkMcButton();
   }
}
