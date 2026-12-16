package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class BattleDialogEntity extends TriggerEntity
   {
      
      private var _hasEnter:Boolean;
      
      public function BattleDialogEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function onEnter() : void
      {
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc2_ && _loc2_.userVo.isMe && !this._hasEnter)
         {
            this._hasEnter = true;
            super.onEnter();
            ApplicationFacade.getInstance().sendNotification(this.objectVo.properties.notificationName,this.objectVo,"randomEnter");
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         super.whoExit(param1);
         if(this._hasEnter)
         {
            return;
         }
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc2_ && _loc2_.userVo.isMe)
         {
            ApplicationFacade.getInstance().sendNotification(this.objectVo.properties.notificationName,this.objectVo,"remove");
         }
      }
   }
}

