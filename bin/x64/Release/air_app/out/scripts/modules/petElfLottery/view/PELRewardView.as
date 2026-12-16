package modules.petElfLottery.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.RewardVo;
   import models.vo.pet.PetElfLotteryVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class PELRewardView extends BasicView
   {
      
      private var rewardIds:Array;
      
      private var mcNumberBar:McNumberBar;
      
      private var txtTip:TextField;
      
      private var onePageNum:int = 5;
      
      private var itemIds:Array = [];
      
      private var itemNums:Array = [];
      
      private var light:MovieClip;
      
      private var vo:PetElfLotteryVo;
      
      private var vipOpens:Array = [];
      
      public function PELRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         propMessage = this.createPropBodyMessage(287,245,5,5,16);
         txtTip = this.createTextField(370,362,194,25,"center",18,39372);
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.stop();
         propMessage.addChild(light);
         light.visible = false;
         this.setViewByVo();
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1 as PetElfLotteryVo;
         rewardIds = vo.wishRewardId.split(";");
         this.setViewByVo();
      }
      
      private function setViewByVo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RewardVo = null;
         if(rewardIds && mainPanel)
         {
            txtTip.text = "还未选择心愿";
            light.visible = false;
            light.name = "";
            itemIds.length = itemNums.length = 0;
            vipOpens = vo.vipOpen.split(";");
            _loc2_ = 0;
            while(_loc2_ < rewardIds.length)
            {
               _loc1_ = Unify.vo(rewardIds[_loc2_],"Reward");
               itemIds = itemIds.concat(_loc1_.itemIds);
               itemNums = itemNums.concat(_loc1_.itemNums);
               _loc2_++;
            }
            this.createMcNumberBar();
         }
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         if(!mcNumberBar)
         {
            mcNumberBar = new McNumberBar();
            mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
            mcNumberBar.addTextItem(_loc1_);
            mcNumberBar.newAddEventListener("change",onChange);
         }
         mcNumberBar.setTotalPageUpdate(rewardIds.length,onePageNum);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:PropBody = null;
         var _loc6_:int = 0;
         var _loc5_:TextField = null;
         this.removePropBodyAll(propMessage);
         light.visible = false;
         var _loc3_:int = int(param1.data) - 1;
         Unify.hide(propMessage.array);
         _loc8_ = 0;
         while(_loc8_ < onePageNum)
         {
            _loc7_ = _loc8_ + _loc3_ * onePageNum;
            if(_loc7_ < itemIds.length)
            {
               _loc4_ = new ItemVo();
               _loc4_.setItemIdNum(itemIds[_loc7_],itemNums[_loc7_]);
               _loc2_ = propMessage.propBodys[_loc8_];
               _loc2_.addPropByItemVo(_loc4_);
               _loc2_.visible = true;
               _loc2_.data = _loc7_;
               if(light.name === _loc2_.data)
               {
                  light.visible = true;
               }
               _loc6_ = int(vipOpens[_loc7_]);
               _loc5_ = _loc2_.getChildByName("txtVip") as TextField;
               if(!_loc5_)
               {
                  _loc5_ = this.createTextField(0,65,60,20,"center",14);
                  _loc5_.name = "txtVip";
                  _loc2_.addChild(_loc5_);
               }
               if(_loc6_ > VipModelManager.getIns().vipLevel)
               {
                  _loc5_.text = "VIP" + _loc6_ + "开放";
               }
               else
               {
                  _loc5_.text = "";
               }
            }
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         light.visible = true;
         light.x = param1.x;
         light.y = param1.y;
         light.name = String(param1.data);
         txtTip.htmlText = "你已选中" + TipsManager.selectColor(param1.prop.Name,"#ff0000");
      }
      
      public function get reward() : Object
      {
         if(light.name == "")
         {
            this.alert(0,"请选择一项");
            return false;
         }
         var _loc1_:int = int(light.name);
         var _loc2_:int = int(vipOpens[_loc1_]);
         if(_loc2_ > VipModelManager.getIns().vipLevel)
         {
            this.alert(0,"VIP" + _loc2_ + "开放");
            return false;
         }
         return {
            "id":vo.id,
            "wishIndex":_loc1_
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

