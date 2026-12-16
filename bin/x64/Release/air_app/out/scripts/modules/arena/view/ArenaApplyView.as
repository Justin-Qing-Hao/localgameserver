package modules.arena.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.text.TextField;
   import models.vo.module.ChallengeApplyVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ArenaApplyView extends BasicView
   {
      
      protected var mcBtn:McButton;
      
      protected var txtTitle:TextField;
      
      public function ArenaApplyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("applyPanel");
         super.render();
         mcBtn = createMcButton("btnApply");
         txtTitle = TextManager.createTextMultiline(361,250,440,200,18,0,false,0,6);
         this.addChild(txtTitle);
         var _loc1_:int = this.moduleName == "arena" ? 1 : 2;
         var _loc2_:ChallengeApplyVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"ChallengeApply") as ChallengeApplyVo;
         txtTitle.text = _loc2_.describe;
         update();
      }
      
      public function setData(param1:Object) : void
      {
         update();
      }
      
      protected function update() : void
      {
         var _loc1_:Number = this.moduleName == "arena" ? EveryWeekSetting.getIns().applyForArenaTime : EveryWeekSetting.getIns().applyForPetArenaTime;
         if(_loc1_ > 0)
         {
            setMcBtn();
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      protected function setMcBtn() : void
      {
         mcBtn.removeEvent();
         mcBtn.isButtonModel = false;
         mcBtn.buttonmc.gotoAndStop(4);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

