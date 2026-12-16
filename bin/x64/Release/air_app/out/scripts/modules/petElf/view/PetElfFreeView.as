package modules.petElf.view
{
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class PetElfFreeView extends PetElfBasiceView
   {
      
      public function PetElfFreeView()
      {
         super();
      }
      
      override protected function initPanel() : void
      {
         this.mainPanel = this.addMovieClip("freePanel",0);
         this.propMessage = this.createPropBodyMessage(310,163,2,1,0,139);
         this.targetBody = this.propMessage.propBodys[0];
      }
      
      override protected function updateItem() : void
      {
         txtTip.text = Unify.tip(986);
         var _loc1_:Array = targetBody.prop.petElfVo.resolveItem.split(",");
         propMessage.propBodys[1].addPropByItemVo(new ItemVo(_loc1_[0],_loc1_[1]));
         this.addPropBodyEvent(propMessage);
      }
      
      override public function serverToUpdate(param1:Object) : void
      {
         this.removePropBodyAll(propMessage);
      }
   }
}

