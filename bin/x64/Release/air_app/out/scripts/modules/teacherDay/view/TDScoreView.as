package modules.teacherDay.view
{
   import flash.display.Sprite;
   import models.vo.module.TeachVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.teacherDay.model.TeacherDayProxy;
   import modules.utils.NumberCom;
   
   public class TDScoreView extends BasicView
   {
      
      private var scoreNumberCom:NumberCom;
      
      private var score:int = -1;
      
      private var teachVo:TeachVo;
      
      public function TDScoreView()
      {
         super();
      }
      
      override protected function render() : void
      {
         teachVo = TeacherDayProxy.teach;
         mainPanel = addMovieClipAt("scorePanel");
         super.render();
         this.createTitleText(431,273,78,"获得奖励");
         propMessage = this.createPropBodyMessage(440,304,1);
         scoreNumberCom = this.getFightNumber(359,176,this);
         this.update();
      }
      
      public function getFightNumber(param1:Number, param2:Number, param3:Sprite) : NumberCom
      {
         var _loc4_:NumberCom = new NumberCom();
         _loc4_.x = param1;
         _loc4_.y = param2;
         param3.addChild(_loc4_);
         _loc4_.setTextures(this.getClass("number"));
         _loc4_.intervel = -3;
         return _loc4_;
      }
      
      public function setData(param1:int) : void
      {
         this.score = param1;
         this.update();
      }
      
      private function update() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         if(score >= 0)
         {
            scoreNumberCom.number = score;
            scoreNumberCom.x = String(score).length == 3 ? 359 : 407;
            _loc4_ = teachVo.itemId;
            _loc1_ = 0;
            _loc5_ = 0;
            while(_loc5_ < teachVo.perItem.length)
            {
               _loc2_ = teachVo.perItem[_loc5_];
               _loc3_ = _loc2_.split(",");
               if(score >= int(_loc3_[0]))
               {
                  _loc1_ = int(_loc3_[1]);
               }
               _loc5_++;
            }
            removePropBodyAll(propMessage);
            propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc4_,_loc1_));
            addPropBodyEvent(propMessage);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

