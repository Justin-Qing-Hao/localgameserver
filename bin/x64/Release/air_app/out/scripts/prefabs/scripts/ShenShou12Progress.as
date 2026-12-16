package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import viewers.container.BattleMapBase;
   import viewers.entitys.enemys.E701201;
   
   public class ShenShou12Progress extends ComponentBase
   {
      
      private var mc:MovieClip;
      
      private var _dir:int = 1;
      
      private var _per:int;
      
      private var frame:int;
      
      private var mids:Array;
      
      private var _boss:E701201;
      
      private var perFrame:int;
      
      public function ShenShou12Progress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc2_:ObjectVO = this.gameObject.objectVo;
         var _loc1_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc1_.dict[""].display;
         mc.mcMask.scaleX = 0;
         this.mids = String(_loc2_.properties.mids).split(";");
         _per = 0;
         perFrame = _loc2_.properties.frame || 6;
         hide("lieriBg1","lieriBg2","lieriFront","lieriFront1","bingxueWarning");
      }
      
      override protected function doIn1Second() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<CharEntity> = undefined;
         super.doIn1Second();
         if(!_boss)
         {
            _loc2_ = 0;
            while(_loc2_ < mids.length)
            {
               _loc1_ = GameFrame.battleModelManager.getEntitysByCharId(mids[_loc2_]);
               if(_loc1_ && _loc1_.length > 0)
               {
                  _boss = _loc1_[0];
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         mc.mcMask.scaleX = _per / 100;
         frame = frame + 1;
         if(frame >= perFrame)
         {
            frame = 0;
            _per += _dir;
            if(_boss)
            {
               _boss.setProgress(_per);
            }
            if(_per == 45 && _dir == 1)
            {
               hide("bingxueBg1","bingxueBg2","bingxueBg3","bingxueBg4");
               show("lieriBg1","lieriBg2","lieriFront","lieriFront1");
            }
            else if(_per == 50 && _dir == 1)
            {
               objs(["碰到传送","地形惩罚"],false);
            }
            else if(_per == 51 && _dir == 1)
            {
               objs(["冰面地板"],false);
            }
            else if(_per == 100)
            {
               _dir = -1;
            }
            else if(_per == 60 && _dir == -1)
            {
               show("bingxueWarning");
            }
            else if(_per == 55 && _dir == -1)
            {
               show("bingxueBg1","bingxueBg2");
               hide("lieriBg1","lieriBg2","lieriFront","lieriFront1");
            }
            else if(_per == 51 && _dir == -1)
            {
               objs(["碰到传送","地形惩罚"],true);
            }
            else if(_per == 50 && _dir == -1)
            {
               objs(["冰面地板"],true);
            }
            else if(_per == 49 && _dir == -1)
            {
               objs(["碰到传送","地形惩罚"],false);
            }
            else if(_per == 40 && _dir == -1)
            {
               hide("bingxueWarning");
            }
            else if(_per == 0)
            {
               _dir = 1;
            }
         }
      }
      
      private function objs(param1:Array, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(param1[_loc4_]);
            if(_loc3_)
            {
               _loc3_.active = param2;
            }
            _loc4_++;
         }
      }
      
      private function hide(... rest) : void
      {
         bg(rest,false);
      }
      
      private function show(... rest) : void
      {
         bg(rest,true);
      }
      
      private function bg(param1:Array, param2:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc4_:TMXLayer = null;
         var _loc3_:GameObject = null;
         var _loc7_:DragonBoneAnimator = null;
         var _loc8_:int = int(param1.length);
         _loc5_ = 0;
         while(_loc5_ < _loc8_)
         {
            _loc6_ = param1[_loc5_];
            _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc6_);
            if(_loc4_)
            {
               _loc4_.visible = param2;
               _loc3_ = _loc4_.armatureGameObject;
               if(_loc3_)
               {
                  _loc7_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
                  if(_loc7_ && param2)
                  {
                     _loc7_.armature.animation.gotoAndPlay(_loc7_.armature.animation.lastAnimationName);
                  }
                  else if(_loc7_ && !param2)
                  {
                     _loc7_.armature.animation.gotoAndStop(_loc7_.armature.animation.lastAnimationName,0);
                  }
               }
            }
            _loc5_++;
         }
      }
   }
}

