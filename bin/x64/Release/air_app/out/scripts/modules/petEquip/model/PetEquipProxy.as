package modules.petEquip.model
{
   import flash.display.MovieClip;
   import models.vo.players.ItemVo;
   import modules.petEquip.view.WashMediator;
   import modules.refine.model.RefineProxy;
   
   public class PetEquipProxy extends RefineProxy
   {
      
      public static const NAME:String = "PetEquipProxy";
      
      public var updateItemVo:ItemVo;
      
      public function PetEquipProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function playEffect(param1:String, param2:String) : void
      {
         var _loc4_:Class = asset.getClass("petEquip","effectPanel");
         var _loc3_:MovieClip = new _loc4_();
         facade.sendNotification("CreateEffectCmd",_loc3_,param2);
      }
      
      override protected function washBack(param1:Object) : void
      {
         var _loc2_:WashMediator = null;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         _loc2_ = facade.retrieveMediator("WASH_MEDIATOR") as WashMediator;
         _loc2_.setNewAttr(param1.attr);
         playEffect("petEquip","wash");
      }
      
      override protected function updateRefine(param1:String, param2:ItemVo) : void
      {
         super.updateRefine(param1,param2);
         updateItemVo = param2;
         facade.sendNotification("UPDATE_ITEM_DATA",param2);
      }
      
      override protected function washBackConfirm(param1:Object) : void
      {
         var _loc2_:WashMediator = facade.retrieveMediator("WASH_MEDIATOR") as WashMediator;
         updateRefine(_loc2_.getMediatorName(),_loc2_.itemVo);
      }
   }
}

