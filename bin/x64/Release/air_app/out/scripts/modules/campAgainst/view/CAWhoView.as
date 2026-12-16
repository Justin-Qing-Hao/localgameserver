package modules.campAgainst.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quint;
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   
   public class CAWhoView extends BasicView
   {
      
      private var arrow:MovieClip;
      
      private var txtNum1:TextField;
      
      private var txtNum2:TextField;
      
      private var txtPoint:TextField;
      
      private var names:Array = [];
      
      public function CAWhoView()
      {
         names = ActivityManager.getIns().campAgainstHelp.name.split(";");
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("turnWhoPanel");
         super.render();
         txtNum1 = this.createTextField(67,14,110,36,"left",18,16774845,true,3048890);
         txtNum2 = this.createTextField(761,14,110,36,"right",18,16774845,true,11613992);
         txtPoint = this.createTextField(76,551,142,36,"left",18,16774845,true);
         this.createTitleText(236,458,462,"",1041,"center",18,16774845,true);
         var _loc1_:Array = ActivityManager.getIns().campAgainstHelp.name.split(";");
         var _loc3_:Array = ActivityManager.getIns().campHeats;
         var _loc4_:int = int(_loc3_[0]);
         var _loc2_:int = int(_loc3_[1]);
         txtNum1.text = _loc1_[0] + "热度：" + _loc4_;
         txtNum2.text = _loc1_[1] + "热度：" + _loc2_;
         txtPoint.text = "点数";
         arrow = this.getMc("arrow");
         txtPoint.text = "活跃度：" + ActivityManager.getIns().campDuelPoint;
      }
      
      public function start() : void
      {
         var _loc3_:Object = ActivityManager.getIns().campAgainstMy;
         var _loc2_:Array = [270,90];
         var _loc1_:Number = Number(_loc2_[_loc3_.camp]);
         arrow.rotation = 0;
         TweenMax.to(arrow,4,{
            "rotation":1080 + _loc1_,
            "ease":Quint.easeOut,
            "onComplete":this.onComplete
         });
      }
      
      private function onComplete() : void
      {
         var _loc2_:String = names[ActivityManager.getIns().campAgainstMy.camp];
         var _loc1_:WarnBar = this.againSure(0,Unify.tip(1046,_loc2_));
         _loc1_.onlyShowSureBtn();
         _loc1_.backFunction = this.removeFromParent;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

