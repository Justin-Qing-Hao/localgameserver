package modules.jieQiActivity.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ActivityVo;
   import models.vo.module.RewardVo;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ChuShuView extends BasicView
   {
      
      protected var vo:ActivityVo;
      
      protected var shopId:int;
      
      protected var money:int;
      
      protected var btnGet:McButton;
      
      protected var btnBuy:McButton;
      
      protected var txt1:TextField;
      
      protected var txt2:TextField;
      
      public function ChuShuView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("chuShuPanel");
         this.initView(327,239,327,370);
      }
      
      protected function initView(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc9_:int = 0;
         btnGet = this.createMcButton("btnGet");
         btnBuy = this.createMcButton("btnBuy");
         this.addBtnEventByName("btn_close");
         vo = Unify.vo(CommonConfig.jieQiActivityId,"Activity");
         var _loc8_:RewardVo = Unify.vo(vo.rewardId,"Reward");
         var _loc10_:Array = _loc8_.itemIds;
         var _loc12_:Array = _loc8_.itemNums;
         var _loc6_:ShopVo = Unify.vo(vo.childId,"Shop");
         var _loc7_:Array = _loc6_.sell_subType.split(",");
         var _loc11_:Array = _loc6_.sell_count.split(",");
         shopId = _loc6_.id;
         money = int(_loc6_.consume_count);
         var _loc5_:int = _loc10_.length + _loc7_.length;
         this.propMessage = this.createPropBodyMessage(0,0,_loc5_);
         var _loc13_:Array = this.propMessage.getArrayByNum(0,_loc10_.length);
         Unify.displayRank(_loc13_,_loc13_.length,10,10,param1,param2);
         _loc13_ = this.propMessage.getArrayByNum(_loc10_.length,_loc5_ - 1);
         Unify.displayRank(_loc13_,_loc13_.length,10,10,param3,param4);
         _loc10_ = _loc10_.concat(_loc7_);
         _loc12_ = _loc12_.concat(_loc11_);
         _loc9_ = 0;
         while(_loc9_ < _loc5_)
         {
            this.propMessage.propBodys[_loc9_].addPropByItemVo(new ItemVo(_loc10_[_loc9_],_loc12_[_loc9_]));
            _loc9_++;
         }
         this.addPropBodyEvent(this.propMessage);
         this.createText();
         this.update();
      }
      
      protected function createText() : void
      {
         this.createtTitleTextMultiline(200,146,540,60,TipsManager.align(Unify.tip(1220)),0,20,16773843,true,9191168);
         this.createTextField(274,468,364,25,"center",18,16773843,true,9191168).text = Unify.getEndTime(vo);
         txt1 = this.createTextField(635,234,90,23,"center",16,11096091);
         txt2 = this.createTextField(635,368,90,23,"center",16,11096091);
         txt1.text = Unify.tip(1221);
      }
      
      public function update() : void
      {
         if(ActivityManager.getIns().getActReward(vo.id))
         {
            btnGet.gotoStop(4,true);
         }
         var _loc1_:int = 1;
         if(ShopMallManager.getIns().getShopLimitNumById(shopId))
         {
            _loc1_ = 0;
            btnBuy.buttonIsEnabled(false);
         }
         txt2.text = Unify.tip(1222,[money,_loc1_]);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.currentTarget == btnGet)
         {
            this.newDispatchEvent("event-click",vo.id);
         }
         else if(e.currentTarget == btnBuy)
         {
            this.againSure(0,Unify.tip(1219,money)).backFunction = function():void
            {
               newDispatchEvent("add",shopId);
            };
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("remove");
      }
      
      override public function dispose() : void
      {
         btnGet.dispose();
         btnBuy.dispose();
         this.removeBtnEventByName("btn_close");
         super.dispose();
      }
   }
}

