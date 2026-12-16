package modules.newPlayerTask.view
{
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.text.TextField;
   import models.vo.module.GrowthNewPlayerTaskVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.NewPlayerTaskVo;
   import models.vo.module.RewardVo;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class NPRewardView extends BasicView
   {
      
      private var btnGet:McButton;
      
      private var vo:NewPlayerTaskVo;
      
      private var txtNewPrice:TextField;
      
      private var txtOldPrice:TextField;
      
      private var txtLimit:TextField;
      
      private var txtZK:TextField;
      
      private var txtDay:TextField;
      
      private var day:int;
      
      public function NPRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         txtNewPrice = this.createTextField(678,426,160,23,"center",16,15553536);
         txtOldPrice = this.createTextField(678,452,160,23,"center",16);
         txtLimit = this.createTextField(678,476,160,23,"center",16);
         txtZK = this.createTextField(710,366,12,21,"center",14,16777215);
         txtDay = this.createTextField(728,197,14,25,"center",18,16777215,true,9197894);
         btnGet = this.createMcButton("btnGet");
         this.propMessage = this.createPropBodyMessage(728,226,2,1,0,78);
         this.update();
      }
      
      override protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnGet.isButtonModel = false;
         this.newDispatchEvent("event-click");
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1.reward as NewPlayerTaskVo;
         day = param1.day;
         update();
      }
      
      public function update() : void
      {
         var _loc4_:RewardVo = null;
         var _loc3_:ShopVo = null;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:int = 0;
         var _loc5_:TaskDataVo = null;
         if(vo && isActivity)
         {
            this.removePropBodyAll(propMessage);
            _loc4_ = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
            _loc3_ = ItemVoManager.getIns().getConfigVoById(vo.shopId,"Shop") as ShopVo;
            _loc7_ = [[_loc4_.itemIds[0],_loc4_.itemNums[0]],[_loc3_.sell_subType,0]];
            _loc6_ = 0;
            while(_loc6_ < 2)
            {
               _loc2_ = this.propMessage.propBodys[_loc6_];
               _loc2_.addPropByItemVo(new ItemVo(_loc7_[_loc6_][0],_loc7_[_loc6_][1]));
               _loc6_++;
            }
            this.addPropBodyEvent(propMessage);
            _loc1_ = ShopMallManager.getIns().getLimitCount(_loc3_);
            txtNewPrice.text = _loc3_.name;
            txtOldPrice.text = "点券：" + _loc3_.consume_count + "    " + _loc3_.originalPrice;
            txtLimit.text = "还可以购买 " + _loc1_ + " 次";
            txtZK.text = "" + _loc3_.discount;
            buttonIsGray(getBtn("btnBuy"),_loc1_ == 0);
            txtDay.text = "" + day;
            _loc5_ = TaskManager.getIns().getNewPlayerData(vo.id);
            if(vo is GrowthNewPlayerTaskVo)
            {
               _loc5_ = TaskManager.getIns().getGrowthCollectTask(vo.id);
            }
            if(_loc5_ == null || _loc5_.status == 3)
            {
               btnGet.isButtonModel = false;
               btnGet.buttonmc.gotoAndStop(btnGet.buttonmc.totalFrames);
            }
            else
            {
               btnGet.buttonmc.gotoAndStop(1);
               if(_loc5_.status == 2)
               {
                  btnGet.buttonIsEnabled(true);
               }
               else
               {
                  btnGet.buttonIsEnabled(false);
               }
            }
         }
      }
      
      public function get paramGet() : Object
      {
         return {"qId":vo.id};
      }
      
      public function get paramBuy() : Object
      {
         var _loc1_:MallVo = new MallVo();
         var _loc2_:ShopVo = ItemVoManager.getIns().getConfigVoById(vo.shopId,"Shop") as ShopVo;
         _loc1_.buildFromObject(_loc2_.cloneToObject());
         return {
            "vo":_loc1_,
            "count":1
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

