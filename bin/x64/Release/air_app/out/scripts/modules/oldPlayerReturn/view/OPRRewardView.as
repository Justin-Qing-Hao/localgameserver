package modules.oldPlayerReturn.view
{
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class OPRRewardView extends BasicView
   {
      
      public function OPRRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         this.createText();
         this.createProp();
      }
      
      private function createProp() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         propMessage = this.createPropBodyMessage(267,340,4,4,18);
         var _loc1_:Array = OldPlayerReturnManager.getIns().returnVo.subType.split(",");
         var _loc2_:Array = OldPlayerReturnManager.getIns().returnVo.count.split(",");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = new ItemVo(_loc1_[_loc4_],_loc2_[_loc4_]);
            propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      private function createText() : void
      {
         var _loc2_:TextField = this.createTitleText(188,211,184,userVo.name,0,"left",24,10027008);
         _loc2_.htmlText += TipsManager.selectColor(" 欢迎回来","#CC6600");
         var _loc4_:TextField = TextManager.createTextMultiline(169,258,466,80,18,6233605,false,0,10);
         this.addChild(_loc4_);
         var _loc5_:Number = OldPlayerReturnManager.getIns().leaveDay;
         var _loc1_:Number = OldPlayerReturnManager.getIns().startTime - DateModelManager.getIns().oneDayMillisecond * _loc5_;
         var _loc3_:String = DateModelManager.getIns().getFullDatetimeOther(_loc1_);
         _loc3_ = DateModelManager.getIns().getDateFormat(_loc3_,1,2);
         _loc4_.text = ItemVoManager.getIns().getTipReplaces(499,[_loc3_,_loc5_]);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

