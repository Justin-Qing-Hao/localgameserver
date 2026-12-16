package modules.fairy.view.item
{
   import com.greensock.TweenLite;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.ywxgame.face.IData;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import org.moon.event.MoonEvent;
   
   public class ItemIcon extends BasicView implements IData
   {
      
      private var icon:IconLoad;
      
      public function ItemIcon()
      {
         super();
         icon = new IconLoad();
         icon.newAddEventListener("complete",onComplete);
         this.addChild(icon);
         onTweenStart();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourceByID(int(param1));
         icon.load(icon.getIconUrl(_loc2_.icon1),-25,-25);
      }
      
      private function onTweenStart() : void
      {
         if(icon)
         {
            TweenLite.to(icon,1,{
               "y":-10,
               "onComplete":onTweenOver
            });
         }
      }
      
      private function onTweenOver() : void
      {
         if(icon)
         {
            TweenLite.to(icon,1,{
               "y":10,
               "onComplete":onTweenStart
            });
         }
      }
      
      private function onComplete(param1:MoonEvent) : void
      {
         icon.setIconPos(-(icon.width >> 1),-(icon.height >> 1));
      }
      
      override public function dispose() : void
      {
         if(icon)
         {
            icon.removeFromParent(true);
            icon = null;
         }
         super.dispose();
      }
   }
}

