package modules.union.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class UnionDevoteView extends BasicView
   {
      
      private var items:Array = [];
      
      private var txtAll:TextField;
      
      private var txtSelf:TextField;
      
      private var redPoint:Sprite;
      
      public function UnionDevoteView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("unionDevote");
         super.render();
         txtAll = createTextField(229,453,160,23,"left");
         txtSelf = createTextField(414,453,160,23,"left");
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("UnionDevote");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(mainPanel["item" + (int(_loc3_ + 1))]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            items.push(_loc1_);
            _loc3_++;
         }
         updateMoney();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function updateMoney() : void
      {
         if(txtAll)
         {
            txtAll.text = "联盟资金：" + UnionManager.getIns().myUnionInfo.exp;
            txtSelf.text = "个人贡献：" + UnionManager.getIns().unionMoney;
         }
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
      
      public function updateRed() : void
      {
         var _loc2_:int = 0;
         if(redPoint)
         {
            this.removeChild(redPoint);
            redPoint = null;
         }
         if(UnionManager.getIns().myUnionInfo.unionMemberSelfVo.joinDay < 7)
         {
            return;
         }
         var _loc1_:Object = EveryWeekSetting.getIns().devote;
         var _loc3_:int = DateModelManager.getIns().getServeDate().day;
         _loc3_ = _loc3_ == 0 ? 7 : _loc3_;
         _loc2_ = 1;
         while(_loc2_ < _loc3_)
         {
            if(!_loc1_.hasOwnProperty(_loc2_))
            {
               redPoint = Unify.redSprite;
               this.addChild(redPoint);
               redPoint.x = this.getBtn("btn_redevote").x + 3;
               redPoint.y = this.getBtn("btn_redevote").y + 3;
               break;
            }
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.UnionManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.PlayerInfoVO;
import models.vo.module.UnionDevoteVo;
import modules.basic.BasicView;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var title:MovieClip;
   
   private var btn:SimpleButton;
   
   private var vo:UnionDevoteVo;
   
   private var txt:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      title = mainPanel["title"];
      btn = mainPanel["btn"];
      btn.addEventListener("click",onClick);
      txt = TextManager.createTextMultiline(57,113,250,110,18);
      mainPanel.addChild(txt);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
      if(vo.consume_subType == "ticket")
      {
         if(vo.consume_count <= _loc2_.pointTicket)
         {
            againSure(0,"是否花费" + vo.consume_count + "点券贡献").backFunction = sendMessage;
         }
         else
         {
            alert(49);
         }
      }
      else if(vo.consume_count <= _loc2_.spirit)
      {
         sendMessage();
      }
      else
      {
         alert(37);
      }
   }
   
   private function sendMessage() : void
   {
      this.newDispatchEvent("event-click",{"devoteId":vo.id});
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as UnionDevoteVo;
      title.gotoAndStop(vo.id);
      updateText();
   }
   
   public function updateText() : void
   {
      var _loc1_:String = vo.consume_subType == "spirit" ? UnionManager.getIns().vipNum : "";
      txt.htmlText = TipsManager.selectColor("联盟资金+" + vo.unionExpAdd,"#ED5401") + "</br>";
      txt.htmlText += TipsManager.common("个人贡献+" + vo.roleDevoteAdd + _loc1_) + "</br>";
      if(vo.consume_type == "coin")
      {
         if(vo.consume_subType == "spirit")
         {
            txt.htmlText += TipsManager.common("消耗灵魂: " + vo.consume_count) + "</br>";
         }
         else if(vo.consume_subType == "ticket")
         {
            txt.htmlText += TipsManager.common("消耗点券：" + vo.consume_count) + "</br>";
         }
      }
      var _loc2_:int = int(vo.devoteDayNum);
      if(UnionManager.getIns().leagueDevote.hasOwnProperty(vo.id))
      {
         _loc2_ -= int(UnionManager.getIns().leagueDevote[vo.id]);
      }
      txt.htmlText += TipsManager.common("剩余次数" + _loc2_ + "次");
      if(_loc2_ == 0)
      {
         btn.removeEventListener("click",onClick);
         btn.mouseEnabled = false;
         imageIsGray(btn,true);
      }
   }
}
