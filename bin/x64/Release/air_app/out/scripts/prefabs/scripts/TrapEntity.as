package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   
   public class TrapEntity extends ComponentBase
   {
      
      public function TrapEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
      }
      
      public function enterExecute(param1:GameObject, param2:Array) : void
      {
         var func:*;
         var g:GameObject = param1;
         var param:Array = param2;
         var c:CharEntity = g.getComponent(CharEntity) as CharEntity;
         if(c)
         {
            c.canManual = false;
         }
         func = function():void
         {
            if(c)
            {
               c.canManual = true;
            }
         };
         GameFrame.juggler.delayCall(func,param[1]);
      }
   }
}

