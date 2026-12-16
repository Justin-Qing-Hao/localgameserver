package modules.relicTreasure.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.module.RelicTreasureVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   
   public class RTPropView extends BasicView
   {
      
      public var vo:RelicTreasureVo;
      
      private var txt:TextField;
      
      public function RTPropView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("propPanel");
         super.render();
         txt = this.createTitleText(413,335,148,"本次寻宝需要消耗",0,"center",18,2848058);
         propMessage = this.createPropBodyMessage(459,365);
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("cow",1093);
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1 as RelicTreasureVo;
         var _loc4_:PropBody = propMessage.propBodys[0];
         _loc4_.addPropByItemVo(new ItemVo(vo.subType,0));
         this.addPropBodyEvent(propMessage);
         var _loc2_:int = BagModelManager.getIns().getUseItemNumById(_loc4_.prop.ID);
         var _loc3_:int = vo.count;
         _loc4_.addFzFm(_loc2_,_loc3_);
         txt.text = vo.describe;
      }
      
      public function updateEvent(param1:Object) : void
      {
         trace(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

