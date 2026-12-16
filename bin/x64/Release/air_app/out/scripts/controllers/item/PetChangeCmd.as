package controllers.item
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.PetHorseManager;
   import models.vo.pet.PetInfoVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetChangeCmd extends BasicCommand
   {
      
      private var callBack:Function;
      
      private var id:String;
      
      private var i:IIterator;
      
      public function PetChangeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_PET_CHANGE";
         i = PetHorseManager.getIns().iterator;
         i.reset();
         changePet();
      }
      
      private function changePet() : void
      {
         var _loc1_:PetInfoVo = null;
         if(i.hasNext())
         {
            _loc1_ = i.next() as PetInfoVo;
            if(!_loc1_.isPet)
            {
               if(_loc1_.isSwitch)
               {
                  switchover({
                     "entityId":_loc1_.petItemVo.entityId,
                     "petId":_loc1_.petItemVo.id
                  });
               }
            }
            else
            {
               this.changePet();
            }
         }
      }
      
      public function switchover(param1:Object) : void
      {
         sendMessage("scene.petHandler.petHorseSwitch",switchoverBack,param1);
      }
      
      private function switchoverBack(param1:Object) : void
      {
         PetHorseManager.getIns().updateItem(param1,"AC_switch");
         this.changePet();
      }
   }
}

