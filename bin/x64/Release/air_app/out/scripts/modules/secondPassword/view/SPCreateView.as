package modules.secondPassword.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import models.vo.module.SecondPasswordQuestionVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ListBar;
   import org.moon.event.MoonEvent;
   
   public class SPCreateView extends SPBasicView
   {
      
      protected var listBar1:ListBar;
      
      protected var listBar2:ListBar;
      
      protected var listBar1Y:int;
      
      protected var listBar2Y:int;
      
      protected var listBarX:int;
      
      protected var txtAnswer1:TextField;
      
      protected var txtAnswer2:TextField;
      
      protected var questDic:Dictionary = new Dictionary();
      
      protected var question:Array = [{},{}];
      
      protected var panelName:String;
      
      public function SPCreateView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "createPanel";
         listBar1Y = 145;
         listBar2Y = 240;
         listBarX = 364;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt(panelName);
         super.render();
         this.createText();
         this.createListBar();
      }
      
      protected function createText() : void
      {
         txtAnswer1 = this.getTxtInput(363,184,false);
         txtAnswer2 = this.getTxtInput(363,279,false);
         txtInput = this.getTxtInput(427,356);
         new2Input = this.getTxtInput(427,397);
      }
      
      protected function createListBar() : void
      {
         var title2s:Array;
         var setList:* = function(param1:Array, param2:Function, param3:int, param4:*):ListBar
         {
            var _loc5_:ListBar = null;
            _loc5_ = CreateComponent.createListBar(_loc5_,param1,param2,mainPanel[param4],listBarX,param3);
            _loc5_.addEventListener("mouseDown",onDownList);
            _loc5_.setOpenTextAutoSize("left");
            _loc5_.setSize(250,27);
            addChild(_loc5_);
            return _loc5_;
         };
         var title1s:Array = getArray(1);
         listBar1 = setList(title1s,onListBar1,listBar1Y,"btn_gh1");
         this.updateQuestion1();
         title2s = getArray(2);
         listBar2 = setList(title2s,onListBar2,listBar2Y,"btn_gh2");
         this.updateQuestion2();
      }
      
      private function onDownList(param1:MouseEvent) : void
      {
         var _loc2_:ListBar = param1.currentTarget as ListBar;
         this.setChildIndex(_loc2_,this.numChildren - 1);
      }
      
      private function getArray(param1:int) : Array
      {
         var _loc3_:Array = Unify.vos("SecondPasswordQuestion");
         var _loc2_:Array = [];
         for each(var _loc4_:SecondPasswordQuestionVo in _loc3_)
         {
            if(_loc4_.level == param1)
            {
               _loc2_.push(_loc4_.name);
            }
            questDic[_loc4_.name] = _loc4_.id;
         }
         return _loc2_;
      }
      
      private function onListBar1(param1:MoonEvent) : void
      {
         txtAnswer1.text = "";
         this.updateQuestion1();
      }
      
      private function updateQuestion1() : void
      {
         question[0] = {"id":questDic[listBar1.openTextValue]};
      }
      
      private function onListBar2(param1:MoonEvent) : void
      {
         txtAnswer2.text = "";
         this.updateQuestion2();
      }
      
      private function updateQuestion2() : void
      {
         question[1] = {"id":questDic[listBar2.openTextValue]};
      }
      
      public function get param() : Object
      {
         question[0]["answer"] = txtAnswer1.text;
         question[1]["answer"] = txtAnswer2.text;
         return {
            "newPwd":txtInput.text,
            "question":question
         };
      }
      
      public function get hasQuestion() : Boolean
      {
         if(txtAnswer1.text == "" || txtAnswer2.text == "")
         {
            this.alert(0,"密保答案不能为空");
            return false;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         if(listBar1)
         {
            listBar1.removeEventListener("mouseDown",onDownList);
            listBar2.removeEventListener("mouseDown",onDownList);
         }
         super.dispose();
      }
   }
}

