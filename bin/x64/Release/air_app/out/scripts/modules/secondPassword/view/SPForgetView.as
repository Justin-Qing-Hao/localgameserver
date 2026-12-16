package modules.secondPassword.view
{
   import com.ywxgame.models.manager.SecondPasswordManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.SecondPasswordQuestionVo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class SPForgetView extends SPCreateView
   {
      
      protected var txtTime:TextField;
      
      public function SPForgetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "forgetPanel";
         listBar1Y = 109;
         listBar2Y = 204;
         listBarX = 378;
      }
      
      override protected function createText() : void
      {
         txtAnswer1 = this.getTxtInput(377,147,false);
         txtAnswer2 = this.getTxtInput(377,242,false);
         var _loc4_:TextField = TextManager.createTextMultiline(284,358,410,100,20);
         this.addChild(_loc4_);
         _loc4_.htmlText = Unify.tip(671);
         txtTime = this.createTextField(305,453,330,28,"center",20);
         txtTime.text = SecondPasswordManager.getIns().resetRemainTime;
         var _loc3_:SimpleButton = this.getBtn("btn_timeReset");
         var _loc2_:SimpleButton = this.getBtn("btn_cancel");
         _loc2_.y = _loc3_.y;
         var _loc1_:Boolean = SecondPasswordManager.getIns().resetExpiredTime > 0;
         _loc3_.visible = !_loc1_;
         _loc2_.visible = txtTime.visible = _loc1_;
      }
      
      override protected function createListBar() : void
      {
         var _loc1_:String = null;
         var _loc4_:String = null;
         super.createListBar();
         Unify.hide(this.getMc("btn_gh1"),this.getMc("btn_gh2"));
         var _loc5_:Array = SecondPasswordManager.getIns().questions;
         var _loc3_:int = int(_loc5_[0]);
         var _loc2_:int = int(_loc5_[1]);
         var _loc6_:Array = Unify.vos("SecondPasswordQuestion");
         for each(var _loc7_:SecondPasswordQuestionVo in _loc6_)
         {
            if(_loc7_.id == _loc3_)
            {
               _loc1_ = _loc7_.name;
            }
            if(_loc7_.id == _loc2_)
            {
               _loc4_ = _loc7_.name;
            }
         }
         listBar1.updateIndex(listBar1.data.indexOf(_loc1_));
         listBar2.updateIndex(listBar2.data.indexOf(_loc4_));
         question[0]["id"] = _loc3_;
         question[1]["id"] = _loc2_;
      }
      
      override public function get param() : Object
      {
         question[0]["answer"] = txtAnswer1.text;
         question[1]["answer"] = txtAnswer2.text;
         return {"question":question};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

