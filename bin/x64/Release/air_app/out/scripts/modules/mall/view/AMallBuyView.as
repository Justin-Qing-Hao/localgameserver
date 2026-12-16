package modules.mall.view
{
   import com.ywxgame.face.IUpdate;
   import flash.display.MovieClip;
   import localfix.MallCatalog;
   import modules.basic.BasicView;
   import modules.mall.iface.IMall;
   import modules.mall.iface.IMallFactory;
   import org.moon.event.MoonEvent;
   
   public class AMallBuyView extends BasicView implements IUpdate
   {
      
      private var factory:IMallFactory = new MallFactory();
      
      private var mall:IMall;
      
      public function AMallBuyView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      private function removeMall() : void
      {
         if(mall != null)
         {
            MallBasic(mall).newRemoveEventListener("event-click",onClick);
            MallBasic(mall).removeFromParent(true);
            mall = null;
         }
      }
      
      public function setData(param1:Array, param2:String) : void
      {
         this.mall = IMall(MallCatalog.update(this,param1,param2,this.factory,this.mall,this.removeMall,this.onClick));
      }
      
      public function updateItem() : void
      {
         IUpdate(mall).updateItem();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      override public function dispose() : void
      {
         removeMall();
         var context:MovieClip = getChildByName("__localMallContext") as MovieClip;
         if(context != null)
         {
            context["source"] = null;
            removeChild(context);
         }
         super.dispose();
      }
   }
}

