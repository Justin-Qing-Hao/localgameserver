package modules.greetCard.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.text.TextField;
   import models.vo.module.GreetCardLevelVo;
   import models.vo.module.GreetCardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class GreetCardUpdateView extends BasicView
   {
      
      private var txt:TextField;
      
      public var itemId:int;
      
      public function GreetCardUpdateView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.propMessage = this.createPropBodyMessage(0,0,3,3);
         Unify.displayRank(this.propMessage.array,3,188,0,328,228);
         this.propMessage.propBodys[2].setPosition(450,358);
         txt = this.createtTitleTextMultiline(305,290,335,70,"",0,16);
      }
      
      override protected function render() : void
      {
         mainPanel = this.addMovieClipAt("updatePanel");
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         itemId = param1.itemId;
         var _loc2_:int = int(param1.cardId);
         var _loc8_:GreetCardVo = Unify.vo(_loc2_ + 1,"GreetCard");
         var _loc5_:GreetCardLevelVo = Unify.vo(itemId,"GreetCardLevel");
         txt.text = _loc8_.describe;
         itemId = itemId;
         var _loc3_:Array = [itemId,_loc5_.targetItemId,_loc5_.subType];
         this.removePropBodyAll(propMessage);
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            propMessage.propBodys[_loc7_].addPropByItemVo(new ItemVo(_loc3_[_loc7_]));
            _loc7_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc4_:PropBody = propMessage.propBodys[2];
         var _loc6_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc4_.prop.ID);
         _loc4_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

