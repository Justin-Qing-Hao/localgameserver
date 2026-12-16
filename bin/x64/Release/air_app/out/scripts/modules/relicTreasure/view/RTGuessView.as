package modules.relicTreasure.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.RelicGuessVo;
   import models.vo.module.RelicTreasureVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   
   public class RTGuessView extends BasicView
   {
      
      private var vo:RelicTreasureVo;
      
      private var gVo:RelicGuessVo;
      
      private var btns:Array = [];
      
      private var txtTitle:TextField;
      
      private var result:ResultShow;
      
      private var txtTime:TextField;
      
      public function RTGuessView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc1_:MovieClip = null;
         var _loc3_:TextField = null;
         mainPanel = addMovieClipAt("guessPanel");
         super.render();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = "ans_" + _loc4_;
            _loc1_ = this.getMc(_loc2_);
            _loc1_.buttonMode = true;
            _loc1_.addEventListener("click",onClick);
            this.createMcButton(_loc2_);
            btns.push(_loc1_);
            _loc3_ = this.createTextField(14,4,450,25,"left",18,2848058);
            _loc1_.txt = _loc3_;
            _loc1_.addChild(_loc3_);
            _loc4_++;
         }
         txtTitle = TextManager.createTextMultiline(285,206,478,60,20,13433557,true,2848058);
         this.addChild(txtTitle);
         this.result = new ResultShow(this.moduleName);
         txtTime = this.createTextField(745,148,26,25,"center",18,16777215,true);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:int = Number(_loc3_.name.split("_")[1]) == 0 ? 1 : 0;
         this.newDispatchEvent("event-click",{"win":_loc2_});
         this.remove();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         vo = param1 as RelicTreasureVo;
         var _loc4_:Array = Unify.vos("RelicGuess");
         gVo = _loc4_[Math.floor(Math.random() * _loc4_.length)];
         var _loc3_:Array = gVo.answer.split(";");
         this.result.txt.text = "正确答案：" + _loc3_[0];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = btns[_loc5_];
            _loc2_.txt.text = _loc3_[_loc5_];
            _loc5_++;
         }
         txtTitle.text = gVo.question;
         TimeFactory.getIns().createDownTime(this.name,60,onTime,true);
         Unify.randomChangePosition(btns);
      }
      
      private function onTime(param1:Object) : void
      {
         this.txtTime.text = param1.value;
         if(param1.value == 0)
         {
            newDispatchEvent("event-click",{"win":0});
         }
      }
      
      public function setShow(param1:Object) : void
      {
         this.result.setData(param1);
         this.addChild(this.result);
      }
      
      public function updateEvent(param1:Object) : void
      {
         trace(param1);
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         super.removeFromParent(param1);
         this.remove();
      }
      
      private function remove() : void
      {
         TimeFactory.getIns().removeTime(this.name);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.time.TimeFactory;

class ResultShow extends BasicView
{
   
   private var title:MovieClip;
   
   public var txt:TextField;
   
   public function ResultShow(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("resultPanel");
      this.title = mainPanel["title"];
      this.mainPanel.addEventListener("click",onClick);
      txt = this.createTextField(385,353,168,28,"center",20,16777215);
      propMessage = this.createPropBodyMessage(480,281,2,2,10);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.remove();
   }
   
   protected function remove() : void
   {
      TimeFactory.getIns().removeTime(this.name);
      BasicView(this.parent).removeFromParent();
      this.removeFromParent();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc2_:Object = null;
      title.gotoAndStop(2 - param1.win);
      txt.visible = param1.win == 0;
      var _loc3_:Array = param1.give || [];
      this.removePropBodyAll(propMessage);
      propMessage.setCenterRank(_loc3_.length);
      _loc4_ = 0;
      while(_loc4_ < _loc3_.length)
      {
         _loc2_ = _loc3_[_loc4_];
         propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc2_.subType,_loc2_.count));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
      TimeFactory.getIns().createDownTime(this.name,3,remove);
   }
}
