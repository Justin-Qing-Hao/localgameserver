package viewers.entitys.enemys
{
   import com.wdcgame.bitmap.BitmapUtils;
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.display.Bitmap;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   
   public class E961201 extends MonsterEntity
   {
      
      private var black:Bitmap;
      
      public function E961201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:Tween = null;
         super.toAttack(param1,param2);
         GameFrame.battleModelManager.levelInfo.monsterData ||= {};
         var _loc4_:Object = GameFrame.battleModelManager.levelInfo.monsterData;
         if(CurrentState == "skill5" && !_loc4_.lazuInSkill1)
         {
            if(!black)
            {
               black = new Bitmap(BitmapUtils.createBlackBitmap().bitmapData.clone());
               black.width = GameFrame.battleModelManager.levelInfo.Config.width;
               black.height = GameFrame.battleModelManager.levelInfo.Config.height;
            }
            _loc3_ = new Tween(black,0.5);
            black.alpha = 0;
            _loc3_.fadeTo(1);
            GameFrame.juggler.add(_loc3_);
            BattleMapBase.Ins.addChild(black);
            GameFrame.battleModelManager.levelInfo.monsterData = {"black":black};
         }
      }
   }
}

