package modules.recharge.view
{
   import com.ywxgame.face.IUpdate;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import modules.recharge.iface.IRecharge;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class RechargeAlone extends RechargeBasic implements IRecharge
   {
      
      private var items:Array = [];
      
      public function RechargeAlone()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("alone");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         btnClose = mainPanel["btn_close"];
         btnRecharge = mainPanel["btn_recharge"];
         btnClose.addEventListener("click",onClick);
         btnRecharge.addEventListener("click",onClick);
         setNoMouseEvent(mainPanel["mcLight"]);
         txtTips = TextManager.createTextMultiline(160,275,260,150,18,16764006,true,10027008);
         txtTime = createTextField(158,394,222,25,"left",18,16777062,true,10027008);
         this.addChild(txtTips);
         txtTips.text = ItemVoManager.getIns().getTipsContentById(300);
         txtTime.text = ItemVoManager.getIns().getTipsContentById(301);
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc1_ = new Item(mainPanel["mc" + _loc2_]);
            items.push(_loc1_);
            _loc2_++;
         }
         setConfigVo();
      }
      
      override protected function setConfigVo() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = CommonConfig.singleRecharge.split(";");
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("change",onItemClick);
            _loc2_.newAddEventListener("event-click",onItemClick);
            _loc3_++;
         }
      }
      
      private function onItemClick(param1:MoonEvent) : void
      {
         _data = param1.data;
         _data["tipId"] = 302;
         callGetReward();
      }
      
      override public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            IUpdate(items[_loc1_]).updateItem();
            _loc1_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.RechargeManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.RechargeActivityVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IUpdate
{
   
   private var vo:RechargeActivityVo;
   
   protected var icon:MovieClip;
   
   protected var mcBtn:McButton;
   
   private var txtNum:TextField;
   
   private var id:String;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      var _loc2_:int = int(mainPanel.name.split("mc")[1]);
      icon = mainPanel["icon"];
      icon.gotoAndStop(_loc2_);
      mcBtn = createMcButton("btnmc");
      propMessage = createPropBodyMessage(118,9,1,2,5);
      mainPanel.addChild(propMessage);
      txtNum = createTextField(238,53,91,21,"center",14,0);
      mainPanel.addChild(txtNum);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      var _loc4_:ItemVo = null;
      vo = ItemVoManager.getIns().getConfigVoById(int(param1),"RechargeActivity") as RechargeActivityVo;
      var _loc3_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      _loc5_ = 0;
      while(_loc5_ < _loc3_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_.itemIds[_loc5_],_loc3_.itemNums[_loc5_]);
         _loc2_.addPropByItemVo(_loc4_);
         _loc5_++;
      }
      addPropBodyEvent(propMessage);
      updateItem();
   }
   
   public function updateItem() : void
   {
      var _loc3_:Object = null;
      var _loc2_:Object = RechargeManager.getIns().getData();
      var _loc1_:int = 0;
      for(var _loc4_:String in _loc2_)
      {
         _loc3_ = _loc2_[_loc4_];
         if(_loc3_.activityId == vo.id)
         {
            if(_loc3_.status == 1)
            {
               id = _loc3_.id;
               _loc1_++;
            }
         }
      }
      if(_loc1_ > 0)
      {
         mcBtn.buttonIsEnabled(true);
         txtNum.text = "可领取：" + _loc1_ + "次";
      }
      else
      {
         mcBtn.buttonIsEnabled(false);
         txtNum.text = "";
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"activeId":id},2);
   }
}
