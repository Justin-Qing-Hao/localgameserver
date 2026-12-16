package modules.activityAlone.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class Christmas extends MoLong
   {
      
      public function Christmas()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "christmas";
         dungeonHelperId = 23;
         activeId = ActivityCommon.christmasId;
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(244,475,188,22,"center",16,16776960,true);
         this.createTitleText(361,528,234,Unify.getEndTime(null,activeId),0,"center",18,0,true,16777215);
         this.createTitleText(250,417,66,"属性锁定",0,"center",14,16777215,true);
         txtFight = this.createTextField(328,417,134,20,"center",14,16777215,true);
      }
      
      override protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(268,345,2,2,21);
         _loc2_ = 0;
         while(_loc2_ < vo.itemIds.length)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc2_],0);
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_);
            _loc2_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function addCartoon() : void
      {
         var _loc1_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(getDungeonId(1));
         txtFight.text = "推荐战力：" + _loc1_.powerMin;
      }
      
      override public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler(7);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

