package modules.activityAlone.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.vo.module.ActivityVo;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.Unify;
   
   public class MidAutFight extends XiongShou implements IActivityAlone
   {
      
      public function MidAutFight()
      {
         super();
      }
      
      override protected function setName() : void
      {
         mainPanel = addMovieClip("midAutFight");
      }
      
      override protected function createTxt() : void
      {
         this.createTitleText(249,206,504,"",973,"left",20);
         this.createTitleText(366,448,285,"",1133,"left",16,16777215);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = Unify.vo(param1,"Activity") as ActivityVo;
         var _loc2_:int = int(vo.itemId);
         propMessage = this.createPropBodyMessage(469,384);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_,0));
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(359,350,283,28,"left",20,4469610);
         var _loc1_:Number = EveryDaySetting.getIns().dungeonActivityCnt;
         txtNum.text = Unify.tip(974,_loc1_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

