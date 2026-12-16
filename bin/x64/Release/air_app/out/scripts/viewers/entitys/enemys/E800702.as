package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.net.AssetManager;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   
   public class E800702 extends MonsterEntity
   {
      
      public function E800702(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onDeadPlayComplete() : void
      {
      }
      
      override protected function onDeadFadeComplete(param1:*) : void
      {
         this.zaoMonster2();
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
      
      private function zaoMonster2() : void
      {
         var _loc1_:SkillParam = new SkillParam();
         _loc1_.x = _loc1_.y = 0;
         _loc1_.type = 9;
         _loc1_.arrowNum = 1;
         _loc1_.shootFrame = 0;
         _loc1_.summonMonster = this.manConfig.id;
         _loc1_.summonCoord = new Rectangle(0,0,0,0);
         _loc1_.summonCoordType = 1;
         _loc1_.scaleX = 1;
         _loc1_.fixedDirection = this.GetDirection().x;
         GameFrame.scene.Summon2(_loc1_,this.GetPosition().clone(),2,this.GetDirection().x);
      }
   }
}

