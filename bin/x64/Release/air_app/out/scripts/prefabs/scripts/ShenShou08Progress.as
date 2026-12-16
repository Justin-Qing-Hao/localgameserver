package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.vo.UserVO;
   import viewers.container.BattleMapBase;
   
   public class ShenShou08Progress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      private var _screenBuff:GameObject;
      
      private var _send:Boolean;
      
      private var gradeArr:Array;
      
      private var _time:int = 0;
      
      private var _buffs:Array = [];
      
      private var _mans:Array;
      
      private var _currTime:Number = 0;
      
      private var hideBg:Array;
      
      public function ShenShou08Progress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         this._mans = [];
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         var _loc2_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc2_.dict[""].display;
         mc.mcMask.scaleX = 0;
         if(mc.mc_eff)
         {
            mc.mc_eff.visible = false;
         }
         this.gradeArr = this._objectVo.properties.grade.split(";");
         this.gameObject.addEventListener("enterFrame",onEnter);
         this.hideBg = this._objectVo.properties.hideBg.split(";");
         _loc4_ = 0;
         while(_loc4_ < hideBg.length)
         {
            _loc1_ = hideBg[_loc4_];
            _loc3_ = _loc1_.split("-");
            hideBg[_loc4_] = _loc3_;
            _loc4_++;
         }
      }
      
      protected function onEnter(param1:Event) : void
      {
         var _loc9_:int = 0;
         var _loc7_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         _loc9_ = 0;
         var _loc2_:UserVO = null;
         _loc7_ = null;
         var _loc4_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp1();
         _loc9_ = 0;
         for(; _loc9_ < _loc4_.length; _loc9_++)
         {
            _loc7_ = _loc4_[_loc9_];
            _loc3_ = _loc7_.getComponent(ManEntity) as ManEntity;
            if(_loc7_)
            {
               if(_loc7_.deleted || _loc7_.isDie || !_loc3_)
               {
                  continue;
               }
               _loc6_ = false;
               _loc5_ = 0;
               while(_loc5_ < this._mans.length)
               {
                  if(this._mans[_loc5_][0] == _loc3_.userVo)
                  {
                     _loc6_ = true;
                     break;
                  }
                  _loc5_++;
               }
               if(_loc6_)
               {
                  continue;
               }
            }
            if(_loc7_.tags.indexOf("man") > 1 && _loc7_.tags.indexOf("fairy") == -1)
            {
               this._mans.push([_loc3_.userVo,0]);
               initAddBuff(_loc7_,_loc3_,this._mans[this._mans.length - 1]);
            }
         }
         var _loc8_:int = -1;
         _loc9_ = 0;
         while(_loc9_ < this._mans.length)
         {
            _loc2_ = this._mans[_loc9_][0];
            _loc7_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_);
            if(!(_loc7_ && !_loc7_.deleted))
            {
               _loc8_ = _loc9_;
            }
            if(_loc7_ && _loc7_.deleted)
            {
               _loc8_ = _loc9_;
            }
            _loc9_++;
         }
         if(_loc8_ > -1)
         {
            this._mans.splice(_loc8_,1);
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         this.updateBuff();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var per:Number;
         var i:int;
         var a:Array;
         var tmx:TMXLayer;
         var tween:Tween;
         var time:Number = param1;
         super.doInAdvance(time);
         per = GameFrame.time / (this._objectVo.properties.interval * this._objectVo.properties.maxBuffCount);
         if(per > 1)
         {
            per = 1;
         }
         mc.mcMask.scaleX = per;
         if(GameFrame.time - this._currTime >= this._objectVo.properties.interval)
         {
            this._currTime = GameFrame.time;
            if(this._buffs.length < this._objectVo.properties.maxBuffCount)
            {
               this._buffs.push(this._objectVo.properties.hpMaxBuffId);
               i = 0;
               while(i < this.hideBg.length)
               {
                  a = this.hideBg[i];
                  tmx = BattleMapBase.Ins.map.GetLayerByName(a[1]);
                  if(tmx && tmx.alpha == 1 && per >= Number(a[0]))
                  {
                     tween = new Tween(tmx,1);
                     tween.fadeTo(0);
                     tween.onComplete = function(param1:TMXLayer):*
                     {
                        if(param1 && param1.parent && param1.parent.contains(param1))
                        {
                           param1.parent.removeChild(param1);
                        }
                     };
                     GameFrame.juggler.add(tween);
                  }
                  i = i + 1;
               }
            }
         }
      }
      
      private function initAddBuff(param1:GameObject, param2:ManEntity, param3:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         _loc5_ = 0;
         while(_loc5_ < this._buffs.length)
         {
            _loc4_ = Number(this._buffs[_loc5_]);
            BuffManager.getIns().createBuffs(_loc4_,param1,param2);
            param3[1]++;
            _loc5_++;
         }
      }
      
      private function updateBuff() : void
      {
         var _loc7_:int = 0;
         var _loc2_:UserVO = null;
         var _loc1_:int = 0;
         var _loc6_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc4_:Vector.<BuffVO> = undefined;
         var _loc8_:int = -1;
         var _loc5_:Number = Number(this._objectVo.properties.hpMaxBuffId);
         _loc7_ = 0;
         while(_loc7_ < this._mans.length)
         {
            _loc2_ = this._mans[_loc7_][0];
            _loc1_ = int(this._mans[_loc7_][1]);
            _loc6_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_);
            if(_loc6_ && !_loc6_.deleted && !_loc6_.isDie)
            {
               _loc3_ = _loc6_.getComponent(ManEntity) as ManEntity;
               if(_loc3_)
               {
                  _loc4_ = BuffManager.getIns().getEntityBuffs(_loc3_);
                  while(_loc1_ < this._buffs.length)
                  {
                     BuffManager.getIns().createBuffs(_loc5_,_loc6_,_loc3_);
                     this._mans[_loc7_][1] += 1;
                     _loc1_++;
                  }
               }
            }
            else
            {
               _loc8_ = _loc7_;
            }
            if(_loc6_ && _loc6_.deleted)
            {
               _loc8_ = _loc7_;
            }
            _loc7_++;
         }
         if(_loc8_ > -1)
         {
            this._mans.splice(_loc8_,1);
         }
      }
      
      override public function Destroy() : void
      {
         this.gameObject.removeEventListener("enterFrame",onEnter);
         super.Destroy();
      }
   }
}

