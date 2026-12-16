package modules.campAgainst
{
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.CampAgainstVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class CampAgainstModule extends BasicModule
   {
      
      private var title:MovieClip;
      
      private var startPanel:MovieClip;
      
      private var rewardView:RewardView;
      
      private var progress:McProgressBar;
      
      private var txtTop:TextField;
      
      private var txtNum1:TextField;
      
      private var txtNum2:TextField;
      
      private var txtCenter:TextField;
      
      private var txtGetTip:TextField;
      
      private var txtLevel:TextField;
      
      private var txtExp:TextField;
      
      private var txtTime:TextField;
      
      private var txtPoint:TextField;
      
      private var propMessage2:PropMessage;
      
      public function CampAgainstModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.initView();
         title = this.getMc("title");
         startPanel = this.getMc("startPanel");
         startPanel.btn_who.addEventListener("click",onClick);
         var _loc1_:MovieClip = this.getMc("rewardPanel");
         rewardView = new RewardView(_loc1_);
         rewardView.visible = false;
         rewardView.newAddEventListener("event-click",onClick2);
         this.addChild(startPanel);
         this.addChild(_loc1_);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1043);
         help.tip.addDisplayEvent("tipCon",1057);
      }
      
      private function initView() : void
      {
         txtTop = this.createtTitleTextMultiline(250,95,442,60,"",0,18,16774845,true,7478274);
         txtNum1 = this.createTextField(1,382,142,36,"center",18,16774845);
         txtNum2 = this.createTextField(797,382,142,36,"center",18,16774845);
         txtLevel = this.createTextField(77,472,47,25,"center",16,16758861,true,7478274);
         txtExp = this.createTextField(77,496,47,25,"center",16,16776960,true,7478274);
         txtTime = this.createTextField(394,395,142,25,"center",16,3148032);
         txtPoint = this.createTextField(54,537,142,25,"left",18,16511417,true,5978675);
         txtTop.htmlText = TipsManager.align(Unify.tip(1040));
         progress = this.getMcProgress(this.getMc("progress"));
         propMessage = this.createPropBodyMessage(172,463,3,3,2);
         propMessage2 = this.createPropBodyMessage(672,476,2,2,59);
         var _loc1_:RewardVo = Unify.vo(ActivityManager.getIns().campAgainstHelp.successRewardId,"Reward");
         var _loc2_:RewardVo = Unify.vo(ActivityManager.getIns().campAgainstHelp.failRewardId,"Reward");
         propMessage2.propBodys[0].addPropByItemVo(new ItemVo(_loc1_.itemIds[0],_loc1_.itemNums[0]));
         propMessage2.propBodys[1].addPropByItemVo(new ItemVo(_loc2_.itemIds[0],_loc2_.itemNums[0]));
         this.addPropBodyEvent(propMessage2);
      }
      
      public function update() : void
      {
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:RewardVo = null;
         var _loc11_:int = 0;
         var _loc6_:Object = ActivityManager.getIns().campAgainstMy;
         var _loc2_:CampAgainstVo = ActivityManager.getIns().campAgainstHelp;
         var _loc4_:Array = ActivityManager.getIns().campAgainstHelp.name.split(";");
         if(_loc6_)
         {
            startPanel.visible = _loc6_.camp == -1;
            title.visible = !startPanel.visible;
            _loc8_ = ActivityManager.getIns().campHeats;
            _loc9_ = int(_loc8_[0]);
            _loc7_ = int(_loc8_[1]);
            txtNum1.text = "热度：" + _loc9_;
            txtNum2.text = "热度：" + _loc7_;
            progress.value = _loc9_ / (_loc9_ + _loc7_);
            title.gotoAndStop(_loc6_.camp + 1);
            _loc1_ = ActivityManager.getIns().campExpLev;
            _loc5_ = int(_loc1_.level);
            txtExp.text = String(_loc1_.exp);
            txtLevel.text = "Lv" + _loc5_;
            txtTime.text = Unify.tip(1055);
            txtPoint.text = "活跃度：" + ActivityManager.getIns().campDuelPoint;
            _loc3_ = int(_loc2_.heatReward.split(";")[_loc5_ - 1]);
            _loc10_ = Unify.vo(_loc3_,"Reward");
            this.removePropBodyAll(propMessage);
            Unify.hide(propMessage.array);
            _loc11_ = 0;
            while(_loc11_ < _loc10_.itemIds.length)
            {
               propMessage.propBodys[_loc11_].visible = true;
               propMessage.propBodys[_loc11_].addPropByItemVo(new ItemVo(_loc10_.itemIds[_loc11_],_loc10_.itemNums[_loc11_]));
               _loc11_++;
            }
            this.addPropBodyEvent(propMessage);
            if(!ActivityManager.getIns().campAgainstInfo.isOpen)
            {
               rewardView.visible = true;
               rewardView.update(_loc5_);
               txtTime.text = Unify.tip(1056);
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("change");
      }
      
      private function onClick2(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ActivityManager;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.CampAgainstVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class RewardView extends BasicView
{
   
   private var txtTip:TextField;
   
   private var propMessage2:PropMessage;
   
   private var btnMc:McMoreButton;
   
   public function RewardView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtTip = this.createTextField(676,78,142,22,"center",14,16777215);
      txtTip.text = Unify.tip(1042,ActivityManager.getIns().campAgainstHelp.doubleTicket);
      btnMc = this.createMcMoreButton("btn_gx");
      propMessage = this.createPropBodyMessage(210,18,3,3,7);
      propMessage2 = this.createPropBodyMessage(712,18,1);
      addItem(txtTip);
      addItem(propMessage);
      addItem(propMessage2);
      this.addBtnEventByName("btnGet1");
      this.addBtnEventByName("btnGet2");
   }
   
   public function update(param1:int) : void
   {
      var _loc6_:int = 0;
      var _loc9_:CampAgainstVo = ActivityManager.getIns().campAgainstHelp;
      var _loc3_:Object = ActivityManager.getIns().campAgainstMy;
      var _loc4_:Array = ActivityManager.getIns().campHeats;
      var _loc13_:int = int(_loc4_[0]);
      var _loc12_:int = int(_loc4_[1]);
      var _loc8_:MovieClip = this.getMc("title");
      _loc8_.gotoAndStop(_loc13_ > _loc12_ ? 1 : 2);
      var _loc2_:Boolean = int(_loc3_.camp + 1) == _loc8_.currentFrame;
      btnMc.buttonmc.visible = txtTip.visible = !_loc2_;
      var _loc11_:int = int(_loc9_.heatReward.split(";")[param1 - 1]);
      var _loc5_:RewardVo = Unify.vo(_loc11_,"Reward");
      this.removePropBodyAll(propMessage);
      Unify.hide(propMessage.array);
      _loc6_ = 0;
      while(_loc6_ < _loc5_.itemIds.length)
      {
         propMessage.propBodys[_loc6_].visible = true;
         propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc5_.itemIds[_loc6_],_loc5_.itemNums[_loc6_]));
         _loc6_++;
      }
      propMessage.setCenterRank(_loc5_.itemIds.length);
      this.addPropBodyEvent(propMessage);
      var _loc7_:RewardVo = Unify.vo(_loc9_.successRewardId,"Reward");
      var _loc10_:RewardVo = Unify.vo(_loc9_.failRewardId,"Reward");
      if(_loc2_)
      {
         propMessage2.propBodys[0].addPropByItemVo(new ItemVo(_loc7_.itemIds[0],_loc7_.itemNums[0]));
      }
      else
      {
         propMessage2.propBodys[0].addPropByItemVo(new ItemVo(_loc10_.itemIds[0],_loc10_.itemNums[0]));
      }
      this.addPropBodyEvent(propMessage2);
      this.hides(["btnGet1","getIcon1","btnGet2","getIcon2"]);
      if(_loc3_.reward > 0)
      {
         this.show("getIcon1");
      }
      else
      {
         this.show("btnGet1");
      }
      if(_loc3_.rewardCamp > 0)
      {
         this.show("getIcon2");
      }
      else
      {
         this.show("btnGet2");
      }
      if(_loc3_.rewardCamp > 0)
      {
         btnMc.buttonmc.visible = txtTip.visible = false;
      }
   }
   
   private function addItem(param1:DisplayObject) : void
   {
      mainPanel.addChild(param1);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      btnMc.currentPage = 1 - btnMc.currentPage;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget.name == "btnGet1")
      {
         this.newDispatchEvent("event-click",null,1);
      }
      else
      {
         this.newDispatchEvent("event-click",{"double":btnMc.currentPage},2);
      }
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
}
