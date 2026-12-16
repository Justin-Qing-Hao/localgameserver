package modules.pvp2Match.view
{
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import models.vo.module.PvpRewardVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.petTower.model.PTProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class Pvp2SeasonRewardView extends BasicViewNumPageArrowNoText
   {
      
      public function Pvp2SeasonRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("season_reward");
         super.render();
         this.initData();
         this.createTitleText(276,457,381,"",558);
         this.createItem();
         this.setData({});
      }
      
      private function initData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:PvpRewardVo = null;
         this.setVosData(PTProxy.getPvpReward(10));
         var _loc1_:PvpSeasonVo = PvpMatchManager.getIns().myPvpVo;
         _loc3_ = 0;
         while(_loc3_ < vos.length)
         {
            _loc2_ = vos[_loc3_];
            _loc2_.order = 3;
            if(_loc1_.reward[_loc2_.id] == null)
            {
               _loc2_.order = _loc1_.score >= _loc2_.integral ? 1 : 2;
            }
            _loc3_++;
         }
         Unify.arraySortByParams(vos,["order","id"]);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 2;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(mainPanel["item_" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide([Item(items[0]).getMainPanel(),Item(items[1]).getMainPanel()]);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.getMainPanel().visible = true;
               _loc2_.setData(vos[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(vos[_loc3_]);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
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
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PvpMatchManager;
import com.ywxgame.models.vo.PvpSeasonVo;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.PvpRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var mcbtn:McButton;
   
   private var rewardVo:PvpRewardVo;
   
   private var myPvpVo:PvpSeasonVo;
   
   private var txtLevel:TextField;
   
   private var txtWin:TextField;
   
   private var paiwei:IconLoad;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mcbtn = this.createMcButton("btn");
      txtLevel = this.createTextField(11,142,190,25,"left",16,15553536);
      txtWin = this.createTextField(11,169,190,25,"left",16,15553536);
      mainPanel.addChild(txtLevel);
      mainPanel.addChild(txtWin);
      myPvpVo = PvpMatchManager.getIns().myPvpVo;
      paiwei = new IconLoad();
      paiwei.x = 15;
      paiwei.y = 14;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:ItemVo = null;
      mainPanel["unopen"].visible = param1 == null;
      if(param1)
      {
         Unify.show(txtLevel,mcbtn.buttonmc);
         rewardVo = param1 as PvpRewardVo;
         _loc2_ = new ItemVo(rewardVo.subType,rewardVo.count);
         this.update();
         this.addPaiweiIcon();
      }
      else
      {
         Unify.hide(txtLevel,mcbtn.buttonmc);
      }
   }
   
   public function update() : void
   {
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:String = null;
      var _loc2_:String = null;
      if(rewardVo == null)
      {
         return;
      }
      var _loc3_:Boolean = Boolean(myPvpVo.reward[rewardVo.id]);
      if(_loc3_)
      {
         mcbtn.buttonmc.visible = _loc3_;
         this.removeMcBtnEvent(mcbtn);
         mcbtn.buttonmc.gotoAndStop(4);
      }
      else
      {
         this.addMcBtnEvent(mcbtn);
         mcbtn.buttonmc.gotoAndStop(1);
         _loc1_ = int(rewardVo.winNum);
         _loc5_ = int(myPvpVo.win > _loc1_ ? _loc1_ : myPvpVo.win);
         _loc4_ = myPvpVo.score >= rewardVo.integral ? "#009900" : "#FF0000";
         _loc2_ = myPvpVo.score >= rewardVo.integral ? "（已完成）" : "（未完成）";
         this.txtLevel.htmlText = TipsManager.selectColors([rewardVo.name,"以上"],["#ED5400","#5F1E05"]) + TipsManager.selectColor(_loc2_,_loc4_);
         _loc4_ = _loc5_ >= _loc1_ ? "#009900" : "#FF0000";
         this.txtWin.htmlText = "胜利 " + _loc1_ + " 场 " + TipsManager.selectColor("（" + _loc5_ + "/" + _loc1_ + "）",_loc4_);
      }
      this.txtLevel.visible = !_loc3_;
      this.txtWin.visible = !_loc3_;
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-up",onMoonHandler);
   }
   
   private function addPaiweiIcon() : void
   {
      paiwei.removeChildren();
      paiwei.load(paiwei.getIconUrlByType("pvpMatch",rewardVo.icon));
      mainPanel.addChild(paiwei);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"pvpRewardId":rewardVo.id});
   }
}
