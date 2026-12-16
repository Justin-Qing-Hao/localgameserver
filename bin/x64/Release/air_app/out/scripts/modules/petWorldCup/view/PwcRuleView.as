package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class PwcRuleView extends BasicView
   {
      
      public function PwcRuleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rulePanel");
         super.render();
         var _loc3_:TextField = this.createtTitleTextMultiline(260,229,440,280,"",0,18,0);
         var _loc1_:int = PwcManager.getIns().helpVo.petArena;
         var _loc2_:String = Unify.tip(873,[_loc1_,_loc1_]);
         _loc3_.htmlText = _loc2_;
      }
   }
}

