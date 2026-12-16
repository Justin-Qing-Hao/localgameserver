package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class Lev17_1tmanEntity extends ComponentBase
   {
      
      public function Lev17_1tmanEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         SimpleTextLog.getIns().log2("TriggerIn");
         var _loc2_:Animator = this.gameObject.getComponent(Animator) as Animator;
         if(_loc2_)
         {
            _loc2_.Play("idle1");
         }
      }
      
      override public function TriggerOut(param1:Object) : void
      {
         super.TriggerOut(param1);
         SimpleTextLog.getIns().log2("TriggerOut");
         var _loc2_:Animator = this.gameObject.getComponent(Animator) as Animator;
         if(_loc2_)
         {
            _loc2_.Play("idle");
         }
      }
   }
}

