package modules.petElf.view
{
   public class PetElfEvolveMediator extends PetElfBasiceMediator
   {
      
      public function PetElfEvolveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_EVOLVE");
      }
      
      override protected function initView() : void
      {
         viewer = new PetElfEvolveView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(viewer.canSend)
         {
            if(PetElfEvolveView(viewer).hasExp)
            {
               viewer.againSure(992).backFunction = function():void
               {
                  proxy.evolve(viewer.param);
               };
            }
            else
            {
               proxy.evolve(viewer.param);
            }
         }
      }
   }
}

