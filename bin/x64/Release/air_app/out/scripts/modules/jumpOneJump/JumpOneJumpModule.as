package modules.jumpOneJump
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import localjump.LocalJumpUI;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.jumpOneJump.model.JOJProxy;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class JumpOneJumpModule extends BasicModule
   {
      
      private var btnFight:McMoreButton;
      
      private var txtDis:TextField;
      
      private var txtRemain:TextField;
      
      private var itemIds:Array;
      
      public function JumpOneJumpModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         btnFight = this.createMcMoreButton("btnFight");
         txtDis = TextManager.createTextMultiline(230,330,454,150,18);
         this.addChild(txtDis);
         txtDis.htmlText = ItemVoManager.getIns().getTipsContentById(461);
         txtRemain = this.createTextField(400,482,140,26,"center",18,0);
         this.createItemIds();
         this.update();
      }
      
      private function createItemIds() : void
      {
         var _loc3_:int = 0;
         itemIds = [JOJProxy.helpVo.itemId];
         var _loc1_:RewardVo = ItemVoManager.getIns().getConfigVoById(JOJProxy.helpVo.endRewardId,"Reward") as RewardVo;
         itemIds = itemIds.concat(_loc1_.itemIds);
         var _loc2_:int = 2;
         propMessage = this.createPropBodyMessage(266,425,_loc2_,_loc2_,10);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(itemIds[_loc3_],0));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         var _loc1_:int = JOJProxy.remain;
         _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
         btnFight.currentPage = _loc1_ > 0 ? 0 : 1;
         if(_loc1_ > 0)
         {
            txtRemain.text = "今日剩余次数：" + _loc1_;
         }
         else
         {
            txtRemain.text = "今日剩余次数：" + _loc1_;
         }
         LocalJumpUI.refresh(txtRemain,btnFight,txtDis);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:String = BagModelManager.getIns().getHasEmptyByItemIds(itemIds);
         if(_loc2_ == "")
         {
            this.newDispatchEvent("event-click",btnFight.currentPage);
         }
         else
         {
            alert(0,_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

