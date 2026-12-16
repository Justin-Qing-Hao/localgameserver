package modules.pvpPlayer.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import org.moon.InputText;
   import org.moon.TextManager;
   
   public class PvpReplayView extends BasicView
   {
      
      private var input:InputText;
      
      public function PvpReplayView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("pvpReplay");
         super.render();
         input = new InputText(312,226,206,23,"none",16);
         input.setOrigin("请输入回放码",6233605);
         this.addChild(input);
         var _loc1_:TextField = TextManager.createTextMultiline(268,400,398,54,18);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(566);
         this.addChild(_loc1_);
      }
      
      public function get param() : Object
      {
         return {"code":input.value};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

