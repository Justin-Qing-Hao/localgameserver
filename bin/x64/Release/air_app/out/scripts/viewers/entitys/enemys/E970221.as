package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.MovieClipAdvance;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import flash.display.MovieClip;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;

   // Monster1 按 Monster.classType 动态查找此类。北冥在鲲背上战斗，死亡后要保留场景。
   public class E970221 extends MonsterEntity
   {
      private var deathScene:BattleMapBase;

      public function E970221(canJump:Boolean, config:ManConfigVO, resource:ManResourceVO,
                              checkGround:Boolean, checkPlatform:Boolean, camp:int)
      {
         super(canJump,config,resource,checkGround,checkPlatform,camp);
      }

      override public function GoToDie() : void
      {
         deathScene = BattleMapBase.Ins;
         super.GoToDie();
         gameObject.lockPosition = true;
      }

      override protected function deadFade() : void
      {
         // 退出或重试时，延迟执行的回调可能已失去原地图。
         var scene:BattleMapBase = deathScene;
         deathScene = null;
         if(!scene || scene != BattleMapBase.Ins || !scene.map || !gameObject || gameObject.deleted) return;
         var layer:TMXLayer = scene.map.GetLayerByName("前景");
         if(layer) layer.visible = false;
         layer = scene.map.GetLayerByName("后浪");
         if(layer) layer.visible = false;
         layer = scene.map.GetLayerByName("背景");
         if(!layer || !(layer.layerVo is ImageLayerVO)) return;
         var background:MovieClip = ImageLayerVO(layer.layerVo).displayObject as MovieClip;
         if(!background) return;
         var advance:MovieClipAdvance = background["MovieClipAdvance"] as MovieClipAdvance;
         if(advance) GameFrame.juggler.remove(advance);
         background.gotoAndStop(1);
      }

      override protected function onDeadPlayComplete() : void
      {
         // 保留鲲背至地图销毁。宝箱由地图的 100 号刷怪点死亡事件触发。
      }
   }
}
