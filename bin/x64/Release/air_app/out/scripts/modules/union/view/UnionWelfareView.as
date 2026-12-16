package modules.union.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionWelfareNewVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class UnionWelfareView extends BasicView
   {
      
      private var items:Array = [];
      
      private var txtSelf:TextField;
      
      private var txtMoney:TextField;
      
      private var itemTotal:int = 6;
      
      private var btnHelp:SimpleButton;
      
      public function UnionWelfareView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:String = null;
         var _loc5_:UnionWelfareNewVo = null;
         var _loc3_:Item = null;
         mainPanel = addMovieClip("unionWelfare");
         super.render();
         txtSelf = createTextField(427,520,160,23,"left");
         txtMoney = createTextField(612,520,160,23,"left");
         _loc6_ = 0;
         while(_loc6_ < itemTotal)
         {
            _loc4_ = _loc6_ + 1;
            _loc2_ = UnionManager.getIns().unionLevel;
            _loc1_ = _loc2_ + "_" + _loc4_;
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"UnionWelfareNew") as UnionWelfareNewVo;
            _loc3_ = new Item(mainPanel["item" + _loc4_]);
            _loc3_.newAddEventListener("event-click",onClick);
            _loc3_.setData(_loc5_,_loc4_);
            items.push(_loc3_);
            _loc6_++;
         }
         btnHelp = mainPanel["btn_help"];
         btnHelp.addEventListener("mouseOver",onOver);
         updateMoney();
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(ItemVoManager.getIns().getTipsContentById(385),btnHelp);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function updateMoney() : void
      {
         if(txtSelf)
         {
            txtSelf.text = "个人贡献：" + Unify.unionMoney;
            txtMoney.text = "点券：" + Unify.ticket;
         }
         this.updateItem();
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.updateText();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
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
         if(btnHelp)
         {
            btnHelp.removeEventListener("mouseOver",onOver);
            btnHelp = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.UnionManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.BuffSceneConfigVo;
import models.vo.module.ItemVoManager;
import models.vo.module.UnionWelfareNewVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var title:MovieClip;
   
   private var btn:SimpleButton;
   
   private var vo:UnionWelfareNewVo;
   
   private var buffVo:BuffSceneConfigVo;
   
   private var txtName:TextField;
   
   private var txtOpen:TextField;
   
   private var txtAttr:TextField;
   
   private var txtMoney:TextField;
   
   private var txtTime:TextField;
   
   private var timeBg:MovieClip;
   
   public var buffId:int = -1;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      title = mainPanel["title"];
      btn = mainPanel["btn"];
      btn.addEventListener("click",onClick);
      txtName = this.createTextField(57,0,78,25,"center",18,0);
      txtAttr = this.createTextField(2,112,186,25,"center",18,15553536);
      txtMoney = this.createTextField(2,138,186,25,"center",16);
      txtOpen = this.createTextField(2,173,186,25,"center",18,0);
      txtTime = this.createTextField(162,34,19,19,"center",12,16777215);
      mainPanel.addChild(txtName);
      mainPanel.addChild(txtAttr);
      mainPanel.addChild(txtMoney);
      mainPanel.addChild(txtOpen);
      mainPanel.addChild(txtTime);
      timeBg = mainPanel["timeBg"];
      timeBg.addEventListener("mouseOver",onOver);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      sendMessage();
   }
   
   private function onOver(param1:MouseEvent) : void
   {
      var _loc3_:String = ItemVoManager.getIns().getTipsContentById(384);
      var _loc2_:int = UnionManager.getIns().myJob;
      if(_loc2_ == 4 || _loc2_ == 5)
      {
         return;
      }
      var _loc4_:Array = [buffVo.continueTime,UnionManager.getIns().getMyJobName(_loc2_),buffVo.unionJobAdd[_loc2_]];
      var _loc5_:String = Unify.getReplaces(_loc3_,_loc4_);
      TipsManager.getIns().showSimple(_loc5_,timeBg);
   }
   
   private function sendMessage() : void
   {
      var tips:String;
      var send:* = function():void
      {
         newDispatchEvent("event-click",param);
      };
      var unionMoney:int = UnionManager.getIns().unionMoney;
      var param:Object = {
         "rewardId":vo.id,
         "type":0
      };
      if(unionMoney >= vo.consume_count)
      {
         send();
      }
      else
      {
         param.type = 1;
         tips = ItemVoManager.getIns().getTipIdAndReplaces(383,"num",[vo.ticket,vo.name]);
         againSure(0,tips).backFunction = send;
      }
   }
   
   public function setData(param1:Object, param2:int) : void
   {
      vo = param1 as UnionWelfareNewVo;
      buffId = vo.buffSceneId;
      title.gotoAndStop(param2);
      updateText();
   }
   
   public function updateText() : void
   {
      var _loc3_:int = UnionManager.getIns().unionLevel;
      var _loc1_:int = UnionManager.getIns().myJob;
      btn.visible = true;
      txtName.text = vo.name;
      buffVo = ItemVoManager.getIns().getConfigVoById(buffId,"BuffScene") as BuffSceneConfigVo;
      var _loc2_:String = vo.buffEffect.replace("num",int(buffVo.buffEffect * 100) + "%");
      txtAttr.text = _loc2_;
      if(Unify.unionMoney >= vo.consume_count)
      {
         txtMoney.text = "消耗贡献" + vo.consume_count + "点";
      }
      else
      {
         txtMoney.text = "消耗" + vo.ticket + "点券";
      }
      txtTime.text = String(buffVo.continueTime + buffVo.unionJobAdd[_loc1_]);
      if(vo.openUnionLev > _loc3_)
      {
         btn.visible = false;
         txtOpen.text = vo.openUnionLev + "级联盟开放";
      }
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         timeBg.removeEventListener("mouseOver",onOver);
         txtTime = null;
      }
   }
}
