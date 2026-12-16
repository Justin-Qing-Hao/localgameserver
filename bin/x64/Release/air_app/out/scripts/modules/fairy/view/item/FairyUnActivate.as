package modules.fairy.view.item
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class FairyUnActivate extends BasicView
   {
      
      public var btnActivate:SimpleButton;
      
      public function FairyUnActivate(param1:MovieClip)
      {
         this.mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         btnActivate = getBtn("btnActivate");
         propMessage = createPropBodyMessage(19,0,1);
         mainPanel.addChild(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:FairyVo = param1.fairyVo;
         var _loc3_:FairyEvolveVo = ItemVoManager.getIns().getConfigVoById(_loc7_.originalId + "_" + 0,"FairyEvolve") as FairyEvolveVo;
         var _loc2_:Number = Number(_loc3_.consume_subType);
         var _loc4_:Number = Number(_loc3_.consume_count);
         var _loc6_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc2_,_loc4_);
         var _loc5_:ItemVo = new ItemVo();
         _loc5_.setItemIdNum(_loc2_,_loc4_);
         removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(_loc5_);
         addPropBodyEvent(propMessage);
         propMessage.propBodys[0].addFenShu(_loc6_.numFormat,_loc6_.colorItem);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
      }
   }
}

