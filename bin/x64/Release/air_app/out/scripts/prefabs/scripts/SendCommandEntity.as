package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class SendCommandEntity extends ComponentBase
   {
      
      public function SendCommandEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         var _loc2_:String = this.gameObject.objectVo.properties.notificationName;
         var _loc4_:String = this.gameObject.objectVo.properties.notificationBody;
         var _loc3_:String = this.gameObject.objectVo.properties.notificationType;
         ApplicationFacade.getInstance().sendNotification(_loc2_,_loc4_,_loc3_);
      }
   }
}

