package modules.petWar
{
   import modules.BasicModule;
   import modules.petWar.view.item.ShowRole;
   
   public class PetWarModule extends BasicModule
   {
      
      private var showRole:ShowRole;
      
      public function PetWarModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createTitleText(840,560,100,"测试版本",0,"center",18,0);
      }
      
      public function initRole() : void
      {
         showRole = new ShowRole(this.getMc("container"));
         this.addChild(showRole);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

