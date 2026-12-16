package modules.footBall.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.Timer;
   import models.GameData;
   import modules.basic.BasicView;
   import modules.footBall.utils.DirectionKeyControl;
   import modules.utils.NapeWorld;
   import nape.phys.Body;
   
   public class FBGameView extends BasicView
   {
      
      private var player:MovieClip;
      
      private var ball:MovieClip;
      
      private var playerBody:Body;
      
      private var napeWorld:NapeWorld;
      
      private var keyControl:DirectionKeyControl;
      
      private var centerLine:Number;
      
      public function FBGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gamePanel");
         super.render();
         centerLine = GameData.STAGE_WIDTH / 2;
         player = addMovieClip("player");
         ball = addMovieClip("ball");
         player.x = 100;
         player.y = 100;
         ball.x = 200;
         ball.y = 200;
         napeWorld = new NapeWorld();
         napeWorld.canvas = mainPanel;
         napeWorld.createDebugDraw(mainPanel.width,mainPanel.height);
         napeWorld.createWorld(0,0);
         napeWorld.createWall();
         var _loc1_:Body = napeWorld.createCircle(ball.x,ball.y,ball.width / 2,false,0,ball);
         _loc1_.shapes.at(0).material.elasticity = 1;
         playerBody = napeWorld.createCircle(player.x,player.y,player.width / 2,false,0,player);
         playerBody.shapes.at(0).material.elasticity = 1;
         keyControl = new DirectionKeyControl(stage);
         var _loc2_:Timer = new Timer(16.6);
         _loc2_.addEventListener("timer",onLoop);
         _loc2_.start();
      }
      
      private function onLoop(param1:Event) : void
      {
         napeWorld.updateWorld();
         player.rotation = 0;
         var _loc4_:Array = keyControl.getKeys();
         var _loc6_:String = keyControl.key;
         var _loc7_:Number = 0;
         var _loc5_:Number = 0;
         var _loc3_:Number = 200;
         var _loc2_:Number = _loc3_;
         if(_loc4_[4])
         {
            _loc2_ = _loc3_ * 2;
         }
         if(_loc4_[0])
         {
            _loc5_ = -_loc2_;
         }
         if(_loc4_[2])
         {
            _loc5_ = _loc2_;
         }
         if(_loc4_[1])
         {
            _loc7_ = -_loc2_;
         }
         if(_loc4_[3])
         {
            _loc7_ = _loc2_;
         }
         playerBody.velocity.x = _loc7_;
         playerBody.velocity.y = _loc5_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

