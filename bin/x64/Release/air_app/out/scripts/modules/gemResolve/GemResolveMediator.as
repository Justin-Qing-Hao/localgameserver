package modules.gemResolve
{
   import modules.BasicMediator;
   import modules.gemResolve.model.GemResolveProxy;
   import modules.gemResolve.view.ResolveGemMediator;
   import modules.gemResolve.view.ResolveHaloItemMediator;
   import modules.gemResolve.view.ResolveSecretItemMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GemResolveMediator extends BasicMediator
   {
      
      private var viewer:GemResolveModule;
      
      public function GemResolveMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GemResolveModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GemResolveProxy());
         facade.registerMediator(new ResolveGemMediator("RESOLVE_GEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ResolveHaloItemMediator("RESOLVE_HALOITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ResolveSecretItemMediator("RESOLVE_SECRETTEM_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:String = param1.localData.type;
         if(_loc2_ == "-1")
         {
            facade.sendNotification("RESOLVE_GEM_OPEN");
         }
         else
         {
            facade.sendNotification(_loc2_);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_RESOLVE" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_RESOLVE"];
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidAutumnProxy");
         facade.removeMediator("RESOLVE_GEM_MEDIATOR");
         facade.removeMediator("RESOLVE_HALOITEM_MEDIATOR");
         facade.removeMediator("RESOLVE_SECRETTEM_MEDIATOR");
      }
   }
}

