package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;

   // 丹熏山风场由地图按类名创建，与战斗帧同步，销毁后不留计时器。
   public class TriggerLevBeast_13Entity extends ComponentBase
   {
      private var area:ObjectVO;
      private var delay:Number;
      private var duration:Number = 0;
      private var pulse:Number = 0;
      private var force:Vector2D;
      private var targets:Array;

      public function TriggerLevBeast_13Entity()
      {
         super();
      }

      override public function Awake() : void
      {
         super.Awake();
         area = gameObject.objectVo;
         var p:Object = area.properties;
         var parts:Array = String(p.logic_addVel).split(";");
         force = new Vector2D(Number(parts[0]),Number(parts[1]));
         targets = String(p.whoTriggerTag).split(";");
         delay = Number(p.logic_startCd);
      }

      override protected function doInAdvance(dt:Number) : void
      {
         if(!area) return;
         var p:Object = area.properties;
         delay -= dt;
         if(delay <= 0)
         {
            delay += Number(p.logic_interval);
            duration = Number(p.logic_velTime);
            pulse = 0;
            var animator:Animator = gameObject.getComponent(Animator) as Animator;
            if(animator && animator.hasAnimation(p.logic_animationName))
               animator.Play(p.logic_animationName);
         }
         if(duration <= 0) return;
         duration -= dt;
         pulse -= dt;
         if(pulse > 0) return;
         pulse = Number(p.logic_velInterval);
         var seen:Array = [];
         for each(var tag:String in targets)
         {
            for each(var actor:GameObject in GameObject.FindGameObjectsWithTag(tag))
            {
               if(actor.deleted || seen.indexOf(actor) >= 0) continue;
               var pos:Vector2D = actor.Position;
               if(!pos || pos.x < area.x || pos.x >= area.x + area.width ||
                  pos.y < area.y || pos.y >= area.y + area.height) continue;
               var role:CharEntity = actor.getComponent(CharEntity) as CharEntity;
               if(!role || !role.body || !role.body.allowMovement) continue;
               seen.push(actor);
               var v:Vector2D = role.body.Velocity;
               role.SetBodyVelocity(v.x + force.x,v.y + force.y);
            }
         }
      }
   }
}
