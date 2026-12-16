package modules.signinReward.view
{
   import com.ywxgame.models.manager.LoverDayManager;
   import models.vo.players.ItemVo;
   import modules.loverDay.model.LoverDayProxy;
   import modules.signinReward.iface.ISignin;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class LoverDay extends SigninBasic implements ISignin
   {
      
      private var mcBtn:McButton;
      
      public function LoverDay()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("loverDay");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         this.createTitleText(384,483,160,"",763,"center",18);
         mcBtn = this.createMcButton("btnGetReward");
         this.createItem();
         this.update();
      }
      
      protected function createItem() : void
      {
         this.propMessage = this.createPropBodyMessage(438,240);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(LoverDayManager.getIns().helpVo.landing_subType,0));
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:LoverDayProxy = new LoverDayProxy();
         _loc2_.getLandReward(backFunction);
      }
      
      private function backFunction() : void
      {
         this.removeMcBtnEvent(mcBtn);
         mcBtn.gotoStop(4);
      }
      
      override public function dispose() : void
      {
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
         }
         if(mcBtn)
         {
            removeMcBtnEvent(mcBtn);
            mcBtn.dispose();
            mcBtn = null;
         }
         super.dispose();
      }
   }
}

