package modules.game45.view
{
   import flash.text.TextField;
   import models.vo.module.DragonTreasureGuessVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class GameAnswerView extends BasicView
   {
      
      private var answer:ItemAnswer;
      
      private var titles:Array;
      
      private var index:int = 0;
      
      private var curr:DragonTreasureGuessVo;
      
      private var time:ITime;
      
      private var txtTime:TextField;
      
      private var TDName:String = "answerPanel";
      
      public function GameAnswerView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt(TDName);
         super.render();
         this.txtTime = this.createTextField(709,158,26,25,"center",20,16777215,true);
         this.answer = new ItemAnswer(mainPanel);
         this.answer.newAddEventListener("event-click",onAnswer);
         this.update();
      }
      
      public function update() : void
      {
         if(this.answer)
         {
            index = 0;
            titles = Unify.vos("DragonTreasureGuess");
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
         time.setTimeStart(90);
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
         index = Math.floor(Math.random() * titles.length);
         curr = titles[index];
         answer.setData({
            "vo":curr,
            "index":index
         });
      }
      
      private function over() : void
      {
         this.removeFromParent();
         this.removeTime();
      }
      
      private function onAnswer(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"answer":param1.data};
         this.newDispatchEvent("event-click",_loc2_);
         this.over();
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
import models.vo.module.DragonTreasureGuessVo;
import modules.basic.BasicView;
import modules.game45.controller.ShowWinLoseCmd;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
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
      var _loc6_:DragonTreasureGuessVo = param1.vo as DragonTreasureGuessVo;
      ShowWinLoseCmd.vo = _loc6_;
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
