package modules.landingReward15
{
   import com.ywxgame.models.manager.LR15Manager;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.vo.module.ActivityVo;
   import modules.BasicModule;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class LandingReward15Module extends BasicModule
   {
      
      protected var icon:IconLoad;
      
      protected var cleTime:Number;
      
      public function LandingReward15Module()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         var vo:ActivityVo;
         var colors:Array;
         var hasSide:Boolean;
         var isOpen:Boolean = LR15Manager.getIns().openZz;
         this.getBtn("btnBuyWelfare").visible = !isOpen;
         this.getMc("buyIcon").visible = isOpen;
         vo = Unify.vo(LR15Manager.getIns().helpVo.activityId,"Activity");
         colors = LR15Manager.getIns().helpVo.colors;
         hasSide = colors.length == 2;
         this.createTitleText(671,552,248,Unify.getEndTime(null,vo.id),0,"center",18,Unify.colorChange(colors[0]),hasSide,hasSide ? Unify.colorChange(colors[1]) : 0);
         this.visible = false;
         icon = new IconLoad();
         this.getMc("container").addChild(icon);
         icon.newAddEventListener("complete",onComplete);
         icon.load(icon.getIconUrlByType("activity",vo.picture));
         cleTime = setTimeout((function():*
         {
            var showView:Function;
            return showView = function():void
            {
               if(icon)
               {
                  onComplete(null);
               }
            };
         })(),3000);
      }
      
      private function onComplete(param1:MoonEvent) : void
      {
         this.visible = true;
      }
      
      override public function dispose() : void
      {
         if(icon)
         {
            icon.removeFromParent(true);
            icon = null;
         }
         clearTimeout(cleTime);
         super.dispose();
      }
   }
}

