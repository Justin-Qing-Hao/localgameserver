package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.net.AssetManager;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import prefabs.scripts.MonsterEntity;
   
   public class E71101 extends MonsterEntity
   {
      
      public function E71101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onDeadPlayComplete() : void
      {
      }
      
      override protected function onDeadFadeComplete(param1:*) : void
      {
         super.onDeadFadeComplete(param1);
         super.onDeadPlayComplete();
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
         var _loc2_:Class = AssetManager.getIns().getClass("mission","monsterBleedBar") as Class;
         var _loc3_:MovieClip = new _loc2_();
         if(!manConfig.hpBarOffset)
         {
            manConfig.hpBarOffset = new Point(0,-100);
         }
         _loc3_.x += manConfig.hpBarOffset.x;
         _loc3_.y += manConfig.hpBarOffset.y;
         _loc3_.mcMask.scaleX = 0;
         Display.addChild(_loc3_);
         var _loc1_:Tween = new Tween(_loc3_.mcMask,this.manConfig.dieOpen);
         _loc1_.scaleToX(1);
         GameFrame.juggler.add(_loc1_);
      }
   }
}

