package modules.activityAlone.view
{
   import localfix.LocalActivityUI;
   import models.vo.module.ActivityCommon;
   import models.vo.players.ItemVo;
   
   public class ZhongYuanJie extends Christmas
   {
      
      public function ZhongYuanJie()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "zhongYuanJie";
         dungeonHelperId = 24;
         activeId = ActivityCommon.zhongYuanJieId;
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(191,442,188,22,"center",16,16776960,true);
         this.createTitleText(162,335,234,"单机常驻",0,"left",18,16776960,true);
         this.createTitleText(198,384,66,"属性锁定",0,"center",14,16777215,true);
         txtFight = this.createTextField(275,384,134,20,"center",14,16777215,true);
      }
      
      override protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         var _loc2_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(557,415,_loc2_,_loc2_,5);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc3_],0);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         super.setConfigVo(param1);
         btnFight1.currentPage = 0;
         btnFight2.currentPage = 0;
         LocalActivityUI.displayChallenge(24,txtNum,btnFight1,btnFight2);
      }
   }
}

