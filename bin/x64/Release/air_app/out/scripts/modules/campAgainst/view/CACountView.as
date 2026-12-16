package modules.campAgainst.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quint;
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class CACountView extends BasicView
   {
      
      private var arrow:MovieClip;
      
      private var txtPoint:TextField;
      
      private var index:int = 0;
      
      private var txtLevel:TextField;
      
      private var txtExp:TextField;
      
      public function CACountView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc8_:int = 0;
         var _loc7_:TextField = null;
         var _loc4_:Number = NaN;
         var _loc2_:String = null;
         mainPanel = addMovieClipAt("turnCountPanel");
         super.render();
         arrow = this.getMc("arrow");
         var _loc5_:Array = ActivityManager.getIns().campAgainstHelp.heat.split(";");
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = mainPanel["t" + _loc8_];
            _loc7_.text = "";
            _loc4_ = Number(_loc5_[_loc8_]);
            _loc2_ = _loc4_ > 0 ? "热度+" + _loc4_ : "热度" + _loc4_;
            _loc7_ = this.createTextField(_loc7_.x,_loc7_.y,26,25,"center",16,0);
            _loc7_.text = _loc2_;
            _loc8_++;
         }
         txtLevel = this.createTextField(127,487,47,25,"center",16,16758861,true,7478274);
         txtExp = this.createTextField(127,511,47,25,"center",16,16776960,true,7478274);
         var _loc1_:int = int(ActivityManager.getIns().campAgainstMy.camp);
         var _loc3_:String = ActivityManager.getIns().campAgainstHelp.name.split(";")[_loc1_];
         var _loc6_:String = Unify.tip(1046,_loc3_);
         this.createTitleText(236,458,462,_loc6_,0,"center",20,16777213,true,7478274);
         this.createTitleText(581,561,210,"",1045,"center",18,16774845,true,7478274);
         txtPoint = this.createTextField(76,551,142,36,"left",18,16774845,true,7478274);
         this.getMc("title").gotoAndStop(_loc1_ + 1);
         this.update();
      }
      
      private function update() : void
      {
         txtPoint.text = "活跃度：" + ActivityManager.getIns().campDuelPoint;
         var _loc1_:Object = ActivityManager.getIns().campExpLev;
         txtExp.text = String(_loc1_.exp);
         txtLevel.text = "Lv" + _loc1_.level;
      }
      
      public function start(param1:Object) : void
      {
         index = param1.index;
         var _loc2_:Number = 60 * index + 30;
         trace(param1.index);
         arrow.rotation = 0;
         TweenMax.to(arrow,4,{
            "rotation":1080 + _loc2_,
            "ease":Quint.easeOut,
            "onComplete":this.onComplete
         });
      }
      
      private function onComplete() : void
      {
         var _loc1_:String = ActivityManager.getIns().campAgainstMy.camp == 0 ? ActivityManager.getIns().campAgainstHelp.describe : ActivityManager.getIns().campAgainstHelp.describe1;
         var _loc2_:Array = _loc1_.split(";");
         _loc2_ = String(_loc2_[index]).split("@");
         var _loc3_:String = _loc2_[Math.floor(Math.random() * _loc2_.length)];
         this.alert(0,_loc3_);
         this.update();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

