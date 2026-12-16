package modules.secondPassword.view
{
   import com.ywxgame.models.manager.SecondPasswordManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class SPHomeView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      public function SPHomeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("homePanel");
         super.render();
         txtTitle = TextManager.createTextMultiline(242,197,460,200,20);
         this.addChild(txtTitle);
         txtTitle.text = Unify.tip(669);
         var _loc4_:SimpleButton = this.getBtn("btn_create");
         var _loc1_:SimpleButton = this.getBtn("btn_change");
         var _loc2_:SimpleButton = this.getBtn("btn_delete");
         var _loc3_:Boolean = SecondPasswordManager.getIns().hasSecondPassword;
         _loc4_.visible = !_loc3_;
         _loc1_.visible = _loc2_.visible = _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

