package modules.petElf.view
{
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   
   public class PetElfBasiceView extends BasicView
   {
      
      protected var txtTip:TextField;
      
      protected var targetBody:PropBody;
      
      protected var _param:Object = {};
      
      public function PetElfBasiceView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initPanel();
         this.initText();
         super.render();
      }
      
      protected function initText() : void
      {
         txtTip = this.createTextField(140,500,410,25,"center",18,15553536);
      }
      
      protected function initPanel() : void
      {
      }
      
      public function bagToView(param1:Object) : void
      {
         this.viewToBag();
         targetBody.addPropByItemVo(param1 as ItemVo);
         _param.petElfEntityId = targetBody.prop.itemVo.entityId;
         this.addPropBodyEvent(propMessage);
         this.updateItem();
      }
      
      protected function viewToBag() : void
      {
         if(targetBody.prop)
         {
            this.newDispatchEvent("remove",targetBody.prop.itemVo);
            this.removePropBodyAll(propMessage);
         }
      }
      
      public function serverToUpdate(param1:Object) : void
      {
         targetBody.prop.itemVo.buildFromObject(param1.petElf);
         this.updateItem();
      }
      
      protected function updateItem() : void
      {
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         if(param1 === targetBody)
         {
            this.viewToBag();
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.viewToBag();
         txtTip.text = "";
         super.removeFromParent(param1);
      }
      
      public function get param() : Object
      {
         return _param;
      }
      
      protected function setParam() : void
      {
      }
      
      public function get canSend() : Boolean
      {
         if(targetBody.prop)
         {
            return true;
         }
         return false;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

