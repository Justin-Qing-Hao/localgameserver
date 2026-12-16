package modules.teacherDay.view
{
   import flash.text.TextField;
   import models.vo.module.TeachGuessVo;
   import modules.basic.BasicView;
   import modules.teacherDay.model.TeacherDayProxy;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class TDAnswerView extends BasicView
   {
      
      private var titles:Array;
      
      private var answer:ItemAnswer;
      
      private var next:ItemNext;
      
      private var index:int = 0;
      
      private var curr:TeachGuessVo;
      
      private var time:ITime;
      
      private var txtTime:TextField;
      
      private var TDName:String = "answerPanel";
      
      public function TDAnswerView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt(TDName);
         super.render();
         this.txtTime = this.createTextField(709,158,26,25,"center",20,16777215,true);
         this.answer = new ItemAnswer(mainPanel);
         this.next = new ItemNext(this.moduleName);
         this.answer.newAddEventListener("event-click",onAnswer);
         this.next.newAddEventListener("event-click",onNext);
         this.update();
      }
      
      public function update() : void
      {
         this.next.removeFromParent();
         if(this.answer)
         {
            index = 0;
            titles = TeacherDayProxy.teachGuess;
            this.showNext();
            this.createTime();
         }
      }
      
      private function removeTime() : void
      {
         TimeFactory.getIns().removeTime(TDName);
         time = null;
      }
      
      private function createTime() : void
      {
         this.removeTime();
         time = TimeFactory.getIns().createTime(TDName);
         time.setBackFunction(timeLoop);
         time.setTimeStart(TeacherDayProxy.teach.totalTime);
      }
      
      private function timeLoop(param1:Object) : void
      {
         this.txtTime.text = "" + param1.value;
         if(param1.value == 0)
         {
            this.over();
         }
      }
      
      private function showNext() : void
      {
         curr = titles[index++];
         answer.setData({
            "vo":curr,
            "index":index
         });
      }
      
      private function onNext(param1:MoonEvent) : void
      {
         this.next.removeFromParent();
         if(param1.data.type == 0)
         {
            this.showNext();
         }
         else
         {
            this.over();
         }
      }
      
      private function over() : void
      {
         this.newDispatchEvent("event-click",next.getScore());
         this.removeFromParent();
         this.removeTime();
         next.initScore();
      }
      
      private function onAnswer(param1:MoonEvent) : void
      {
         var _loc2_:Object = {
            "isRight":param1.data == 0,
            "right":curr.answer[0],
            "index":index
         };
         this.addChild(this.next);
         this.next.setData(_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.geom.Point;
import flash.text.TextField;
import models.vo.module.TeachGuessVo;
import models.vo.module.TeachVo;
import modules.basic.BasicView;
import modules.teacherDay.model.TeacherDayProxy;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McMoreButton;
import org.moon.sun.McTabBar;

class ItemAnswer extends BasicView
{
   
   private var txtCount:TextField;
   
   private var txtTilte:TextField;
   
   private var tabbar:McTabBar;
   
   private var answers:Array = [];
   
   public function ItemAnswer(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc4_:int = 0;
      var _loc1_:MovieClip = null;
      var _loc3_:TextField = null;
      txtCount = this.createTextField(421,156,97,30,"center",22,0);
      txtTilte = TextManager.createTextMultiline(237,208,476,65,20,0);
      mainPanel.addChild(txtCount);
      mainPanel.addChild(txtTilte);
      var _loc2_:Array = [];
      _loc4_ = 0;
      while(_loc4_ < 4)
      {
         _loc2_.push("answer_" + _loc4_);
         _loc1_ = mainPanel[_loc2_[_loc4_]];
         _loc3_ = this.createTextField(4,3,460,27,"left",20);
         _loc3_.name = "t" + _loc4_;
         _loc1_.addChild(_loc3_);
         _loc3_.text = _loc3_.name;
         answers.push(_loc1_);
         _loc4_++;
      }
      this.tabbar = this.getMcTabBar(_loc2_);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc4_:TextField = null;
      var _loc3_:int = int(answers.length);
      var _loc6_:TeachGuessVo = param1.vo as TeachGuessVo;
      txtCount.text = "第 " + param1.index + " 题";
      txtTilte.text = _loc6_.question;
      _loc5_ = 0;
      while(_loc5_ < _loc3_)
      {
         _loc2_ = answers[_loc5_];
         _loc4_ = _loc2_.getChildByName("t" + _loc5_) as TextField;
         _loc4_.text = _loc6_.answer[_loc5_];
         _loc5_++;
      }
      this.tabbar.tabbarIndex = -1;
      this.randomAnswer();
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",this.tabbar.tabbarIndex);
   }
   
   private function randomAnswer() : void
   {
      var _loc4_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc1_:Point = null;
      var _loc5_:Array = [];
      var _loc3_:int = int(answers.length);
      _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         _loc2_ = answers[_loc4_];
         _loc5_.push(new Point(_loc2_.x,_loc2_.y));
         _loc4_++;
      }
      _loc5_ = Unify.getRandomArrayByArray(_loc5_);
      _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         _loc2_ = answers[_loc4_];
         _loc1_ = _loc5_[_loc4_];
         _loc2_.y = _loc1_.y;
         _loc4_++;
      }
   }
}

class ItemNext extends BasicView
{
   
   private var title:MovieClip;
   
   private var mcBtn:McMoreButton;
   
   private var txtScore:TextField;
   
   private var txtRight:TextField;
   
   private var score:int = 0;
   
   private var teachVo:TeachVo;
   
   public function ItemNext(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.teachVo = TeacherDayProxy.teach;
      this.mainPanel = this.addMovieClip("resultPanel");
      this.mcBtn = this.createMcMoreButton("btnNext");
      this.title = mainPanel["title"];
      this.txtScore = this.createTextField(409,275,112,27,"center",20);
      this.txtRight = this.createTextField(386,304,168,27,"center",20,16711680);
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-up",onMoonHandler);
   }
   
   public function setData(param1:Object) : void
   {
      title.gotoAndStop(param1.isRight ? 1 : 2);
      mcBtn.currentPage = param1.index < teachVo.totalTestNum ? 0 : 1;
      if(param1.isRight)
      {
         txtScore.text = "积分+" + teachVo.sucIntegral;
         txtRight.text = "";
         score += teachVo.sucIntegral;
      }
      else
      {
         txtScore.text = "积分+" + teachVo.failIntegral;
         txtRight.text = "正确答案：" + param1.right;
         score += teachVo.failIntegral;
      }
   }
   
   public function initScore() : void
   {
      score = 0;
   }
   
   public function getScore() : int
   {
      return score;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"type":mcBtn.currentPage});
   }
}
