package modules.changeStrong
{
   import com.bit101.components.PushButton;
   import com.ywxgame.models.manager.CSManager;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.changeStrong.view.CSFactory;
   import modules.utils.Unify;
   
   public class ChangeStrongModule extends BasicModule
   {
      
      public function ChangeStrongModule()
      {
         CSManager.getIns().initData();
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         if(GameData.gmLevel == 3)
         {
            this.createTest();
         }
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(962);
      }
      
      protected function createTest() : void
      {
         var btn:PushButton;
         var names:Array = ["equip","fabao","wing","fairy","fashion","heart","zhenfa","halo"];
         var i:int = 0;
         while(i < names.length)
         {
            btn = new PushButton(this,0 + i * 60,0,names[i],function(param1:MouseEvent):void
            {
               var e:MouseEvent = param1;
               var b:PushButton = e.target as PushButton;
               Unify.sendNotification("CLOSE_MODULE");
               setTimeout(function():void
               {
                  var _loc1_:RequestProxy = new RequestProxy();
                  _loc1_.openModule("changeStrong",b.label);
               },500);
            });
            btn.setSize(60,20);
            i = i + 1;
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         this.addChild(CSFactory.getIns().create(param1.localData));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

