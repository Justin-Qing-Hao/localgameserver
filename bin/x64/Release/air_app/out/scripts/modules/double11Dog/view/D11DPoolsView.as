package modules.double11Dog.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.double11Dog.model.D11DProxy;
   import modules.utils.NumberCom;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class D11DPoolsView extends BasicView
   {
      
      protected var number:NumberCom;
      
      protected var items:Array = [];
      
      protected var txtMoney:TextField;
      
      protected var txtRemain:TextField;
      
      protected var txtTips:TextField;
      
      protected var txtTips2:TextField;
      
      protected var txtActivityNum:TextField;
      
      protected var txtTime:TextField;
      
      protected var tipEvent:TipEvent;
      
      protected var activityDog:int = 0;
      
      protected var btn_getMoney:SimpleButton;
      
      public function D11DPoolsView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("poolsPanel");
         this.btn_getMoney = this.getBtn("btn_getMoney");
         this.createItem();
         this.createNumber();
         this.createText();
         super.render();
         this.update();
      }
      
      private function createText() : void
      {
         this.txtTips = this.createTitleText(542,554,120,"",530,"left",14,16777215);
         this.txtTips2 = this.createTitleText(640,294,76,"",532,"left",14,16777215);
         this.txtTime = this.createTitleText(545,70,255,"",523,"right",18,16764006);
         this.txtActivityNum = this.createTitleText(84,352,370,"",525,"left",18,16777215);
         this.txtMoney = this.createTextField(116,289,575,25,"left",18,16777011);
         this.txtRemain = this.createTextField(351,548,188,25,"left",18,16763955);
         tipEvent = new TipEvent(this);
         tipEvent.addRectEvent("1",TipEvent.getRect(this.txtTips),529);
         tipEvent.addRectEvent("2",TipEvent.getRect(this.txtTips2),533);
         tipEvent.addRectEvent("3",new Rectangle(122,146,690,120),534);
      }
      
      protected function createNumber() : void
      {
         number = new NumberCom();
         number.x = 436;
         number.y = 146;
         number.setTextures(this.getClass("number"));
         number.intervel = 13;
         this.addChild(number);
         this.updateNumber();
      }
      
      protected function updateNumber() : void
      {
         number.number = D11DProxy.doubleDogVo.yuanbao;
         number.x = (940 - number.width) / 2;
      }
      
      protected function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:int = 11;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("Double11Dog");
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.setData(_loc3_[_loc4_]);
            this.addChild(_loc1_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc4_++;
         }
         Unify.displayRank(items,_loc2_,10,0,76,401);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:Item = null;
         var _loc8_:MovieClip = null;
         if(this.txtMoney)
         {
            activityDog = 0;
            _loc3_ = 11;
            for(var _loc5_:Object in D11DProxy.doubleDogVo.dogPos)
            {
               activityDog = activityDog + 1;
            }
            _loc7_ = D11DProxy.doubleDogVo.cnt;
            _loc1_ = activityDog;
            if(activityDog == _loc3_)
            {
               _loc1_ *= 2;
            }
            _loc6_ = Math.ceil(_loc1_ * D11DProxy.doubleDogVo.yuanbao / _loc7_);
            _loc2_ = D11DProxy.commonVo.dailyDrawNum + EveryDaySetting.getIns().addDouble11LotteryCnt - EveryDaySetting.getIns().double11LotteryCnt;
            this.txtMoney.text = ItemVoManager.getIns().getTipReplaces(524,[_loc7_,_loc6_]);
            this.txtRemain.text = ItemVoManager.getIns().getTipReplace(526,_loc2_);
            this.txtActivityNum.htmlText = ItemVoManager.getIns().getTipReplace(525,activityDog);
            this.updateNumber();
            _loc9_ = 0;
            while(_loc9_ < items.length)
            {
               _loc4_ = items[_loc9_];
               _loc4_.update();
               _loc9_++;
            }
            this.buttonIsGray(this.getBtn("btn_getDog"),_loc2_ <= 0);
            _loc8_ = mainPanel.mcLight;
            this.setNoMouseEvent(_loc8_);
            if(this.getBtn("btn_getDog").visible)
            {
               _loc8_.visible = _loc2_ > 0;
            }
            else
            {
               _loc8_.x = btn_getMoney.x - 15;
               _loc8_.y = btn_getMoney.y - 20;
            }
            this.checkGetReward();
         }
      }
      
      public function setRewardTime(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         this.btnIsMouseEnabled(btn_getMoney,param1);
         if(param1 == true)
         {
            this.txtTime.text = ItemVoManager.getIns().getTipsContentById(531);
            this.getBtn("btn_getDog").visible = false;
            this.getBtn("btn_useCode").visible = false;
            this.getBtn("btn_myCode").visible = false;
            this.mainPanel["iconBg"].visible = false;
            _loc3_ = 0;
            while(_loc3_ < items.length)
            {
               _loc2_ = items[_loc3_];
               _loc2_.hideBtn();
               _loc3_++;
            }
            txtTips.visible = txtTips2.visible = txtRemain.visible = false;
            tipEvent.dispose();
            if(activityDog == 0)
            {
               this.btnIsMouseEnabled(btn_getMoney,true);
            }
         }
         this.checkGetReward();
      }
      
      private function checkGetReward() : void
      {
         var _loc1_:Boolean = D11DProxy.doubleDogVo.getPoolRewardTime > 0;
         mainPanel["getIcon"].visible = _loc1_;
         btn_getMoney.visible = !_loc1_;
         if(_loc1_)
         {
            mainPanel.mcLight.visible = false;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.DoubleDogVo;
import flash.display.MovieClip;
import models.vo.module.Double11DogVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.double11Dog.model.D11DProxy;
import modules.utils.TipEvent;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var vo:Double11DogVo;
   
   private var propBody:PropBody;
   
   private var mcBtn:McMoreButton;
   
   private var tipEvent:TipEvent;
   
   private var bg:MovieClip;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("dogItem");
      this.bg = mainPanel["bg"];
      propMessage = this.createPropBodyMessage(0,0,1);
      propBody = propMessage.propBodys[0];
      propBody.getPropBg().visible = false;
      propBody.x = -1;
      propBody.y = -4;
      mcBtn = this.createMcMoreButton("btn");
      tipEvent = new TipEvent(this);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var e:MoonEvent = param1;
      var send:* = function():void
      {
         newDispatchEvent("event-click",{
            "id":vo.id,
            "type":mcBtn.currentPage
         });
      };
      if(mcBtn.currentPage == 1)
      {
         againSure(0,ItemVoManager.getIns().getTipReplace(521,vo.name)).backFunction = send;
      }
      else
      {
         send();
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.vo = param1 as Double11DogVo;
      var _loc2_:ItemVo = new ItemVo(vo.propId,0);
      propBody.addPropByItemVo(_loc2_);
      this.update();
      tipEvent.removeEvent("1");
      tipEvent.addRectEvent("1",TipEvent.getRect(propBody),0,propBody.prop.Name);
   }
   
   public function update() : void
   {
      var _loc3_:DoubleDogVo = D11DProxy.doubleDogVo;
      var _loc2_:int = int(D11DProxy.doubleDogVo.cloneToObject()[vo.consume_subType]);
      propBody.addFenShu(_loc2_.toString());
      var _loc1_:Boolean = Boolean(_loc3_.dogPos[vo.id]);
      mcBtn.buttonIsEnabled(_loc2_ > 0);
      imageIsGray(propBody.prop,!_loc1_);
      if(_loc1_)
      {
         mcBtn.currentPage = 1;
      }
      this.bg.gotoAndStop(_loc1_ ? 2 : 1);
   }
   
   public function hideBtn() : void
   {
      mcBtn.buttonmc.visible = false;
   }
   
   override public function dispose() : void
   {
      mcBtn.dispose();
      mcBtn = null;
      tipEvent.dispose();
      tipEvent = null;
      super.dispose();
   }
}
