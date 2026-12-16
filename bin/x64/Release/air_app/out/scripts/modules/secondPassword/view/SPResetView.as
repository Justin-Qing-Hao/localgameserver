package modules.secondPassword.view
{
   import com.ywxgame.models.manager.SecondPasswordManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class SPResetView extends BasicView
   {
      
      protected var txtTime:TextField;
      
      public function SPResetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("resetPanel");
         super.render();
         var _loc1_:TextField = TextManager.createTextMultiline(238,208,462,100,20);
         this.addChild(_loc1_);
         _loc1_.htmlText = TipsManager.align(Unify.tip(670));
         txtTime = this.createTextField(305,324,330,28,"center",20);
         txtTime.text = SecondPasswordManager.getIns().resetRemainTime;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

