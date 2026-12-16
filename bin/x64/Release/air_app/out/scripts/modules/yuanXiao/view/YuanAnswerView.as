package modules.yuanXiao.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.YuanXiaoGuessVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McRadioGroup;
   
   public class YuanAnswerView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      private var questId:int;
      
      private var mcRadioGroup:McRadioGroup;
      
      private var yuanXiaoGuessVo:YuanXiaoGuessVo;
      
      private var answers:Array;
      
      public function YuanAnswerView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("answerPanel");
         super.render();
      }
      
      private function createTitle() : void
      {
         if(txtTitle == null)
         {
            txtTitle = TextManager.createTextMultiline(268,191,424,56,20,0);
            this.addChild(txtTitle);
         }
         txtTitle.text = yuanXiaoGuessVo.question;
      }
      
      public function setData(param1:Object) : void
      {
         questId = int(param1);
         yuanXiaoGuessVo = ItemVoManager.getIns().getConfigVoById(questId,"YuanXiaoGuess") as YuanXiaoGuessVo;
         createTitle();
         createRadioGroup();
      }
      
      private function createRadioGroup() : void
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:TextField = null;
         if(mcRadioGroup)
         {
            mcRadioGroup.newRemoveEventListener("change",onChange);
            mcRadioGroup.removeFromParent(true);
            mcRadioGroup = null;
         }
         mcRadioGroup = new McRadioGroup();
         answers = yuanXiaoGuessVo.answer.split(";");
         var _loc2_:Array = yuanXiaoGuessVo.answer.split(";");
         _loc2_ = Unify.getRandomArrayByArray(_loc2_);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = MaterialManager.getIns().getMovieClip("check_box");
            _loc3_ = TextManager.createTextField(30,0,150,25,"left",20);
            _loc3_.text = _loc2_[_loc4_];
            _loc1_.addChild(_loc3_);
            if(_loc3_.text == answers[0])
            {
               _loc1_.data = 0;
            }
            else
            {
               _loc1_.data = 1;
            }
            mcRadioGroup.addMcCheckBox(getMcCheckBox(_loc1_));
            _loc4_++;
         }
         mcRadioGroup.gad = 5;
         mcRadioGroup.newAddEventListener("change",onChange);
         mcRadioGroup.x = 268;
         mcRadioGroup.y = 270;
         this.addChild(mcRadioGroup);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc3_:int = int(mcRadioGroup.getMcCheckBoxByIndex(mcRadioGroup.barIndex).buttonmc.data);
         var _loc2_:Object = {
            "questId":questId,
            "answer":_loc3_,
            "type":"free"
         };
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      private function getMcCheckBox(param1:MovieClip) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = param1;
         return _loc2_;
      }
   }
}

