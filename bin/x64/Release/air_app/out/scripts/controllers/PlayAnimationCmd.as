package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.GameMediator;
   
   public class PlayAnimationCmd extends SimpleCommand
   {
      
      private var _className:String;
      
      private var _xx:Number;
      
      private var _yy:Number;
      
      public function PlayAnimationCmd()
      {
         super();
         "playAnimation";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = param1.getBody().url as String;
         _className = param1.getBody().className;
         _xx = param1.getBody().x;
         _yy = param1.getBody().y;
         AssetManager.getIns().loadAsset(_loc2_,"swf",onC);
      }
      
      private function onC(... rest) : void
      {
         var _loc4_:AssetItem = rest[0];
         var _loc2_:Class = _loc4_.loaderInfo.applicationDomain.getDefinition(_className) as Class;
         var _loc3_:MovieClipAni = new MovieClipAni(_loc2_,false);
         var _loc5_:Sprite = GameMediator(facade.retrieveMediator("GameMediator")).getViewComponent().topLayer;
         if(GameFrame.stage)
         {
            GameFrame.stage.addChild(_loc3_.display);
            _loc3_.display.mouseEnabled = _loc3_.display.mouseChildren = false;
            _loc3_.display.x = _xx;
            _loc3_.display.y = _yy;
         }
      }
   }
}

