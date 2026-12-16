package modules.arenaPet
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.display.SimpleButton;
   import modules.arena.ArenaModule;
   import modules.arenaPet.view.item.MyPanelPet;
   
   public class ArenaPetModule extends ArenaModule
   {
      
      public function ArenaPetModule()
      {
         super();
      }
      
      override protected function initMyPanel() : void
      {
         myPanel = new MyPanelPet(mainPanel["myPanel"]);
      }
      
      override public function updateReward() : void
      {
         if(EveryWeekSetting.getIns().petArenaSetting.rewardTime > 0)
         {
            buttonIsGray(btnGet,true);
         }
      }
      
      public function setPetHead() : void
      {
         MyPanelPet(myPanel).setPetHead();
      }
      
      public function get btnLayout() : SimpleButton
      {
         return myPanel.getBtn("btnLayout");
      }
   }
}

