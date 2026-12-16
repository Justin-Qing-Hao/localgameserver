package modules.title
{
   import controllers.ClickRoleHead;
   import modules.BasicMediator;
   import modules.title.model.TitleProxy;
   import modules.title.view.TitleListMediator;
   import modules.title.view.TitleShowMediator;
   import org.moon.event.MoonEvent;
   
   public class TitleMediator extends BasicMediator
   {
      
      private var viewer:TitleModule;
      
      private var proxy:TitleProxy;
      
      public function TitleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TitleModule;
         viewer.newAddEventListener("change role",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.setTitleShow({
            "show":param1.data,
            "index":ClickRoleHead.index
         });
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TitleProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TitleShowMediator("TITLE_SHOW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TitleListMediator("TITLE_LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("TITLE_LIST_MEDIATOR");
         facade.removeMediator("TITLE_SHOW_MEDIATOR");
      }
   }
}

