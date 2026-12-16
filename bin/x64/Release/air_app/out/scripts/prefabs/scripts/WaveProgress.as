package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.TriggerMonsterVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.GateWayParam;
   
   public class WaveProgress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      private var _screenBuff:GameObject;
      
      private var _send:Boolean;
      
      private var perWaveTimeArr:Array;
      
      private var totalWave:int;
      
      private var _nowTime:Number = 0;
      
      private var _nowWave:int = 0;
      
      private var _started:Boolean;
      
      private var _triggerVo:TriggerMonsterVO;
      
      private var _isWaveAllDeadToNextWave:Boolean;
      
      public function WaveProgress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         GameFrame.battleModelManager.levelInfo.addTime(this._objectVo.properties.totalTime);
         var _loc1_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc1_.dict[""].display;
         mc.mc.mcMask.scaleX = 0;
         if(mc.mc.mc_eff)
         {
            mc.mc.mc_eff.visible = false;
         }
         this.totalWave = this._objectVo.properties.totalWave;
         this.perWaveTimeArr = String(this._objectVo.properties.perWaveTime).split(";");
         _nowWave = 1;
         if(this._objectVo.properties.hasOwnProperty("isWaveAllDeadToNextWave"))
         {
            this._isWaveAllDeadToNextWave = this._objectVo.properties.isWaveAllDeadToNextWave;
         }
         if(!mc.showCreate1)
         {
         }
         GameFrame.juggler.delayCall(this.createWave,1,this._nowWave);
      }
      
      private function createWave(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:Array = null;
         _started = true;
         if(param1 >= this.totalWave)
         {
            mc.mc.txt_wave.text = "第" + param1 + "波";
         }
         else
         {
            mc.mc.txt_wave.text = "第" + (param1 + 1) + "波";
         }
         _nowTime = 0;
         var _loc4_:GameObject = GameObject.FindGameObjectByName("wave" + param1);
         if(_loc4_)
         {
            this._triggerVo = _loc4_.data as TriggerMonsterVO;
            _loc4_.TriggerIn(this.gameObject);
            if(this._triggerVo.properties.hasOwnProperty("showCreate"))
            {
               _loc2_ = int(this._triggerVo.properties.showCreate);
               if(_loc2_ == 1)
               {
                  _loc3_ = mc.showCreate2;
                  if(this._objectVo.properties.showCreate2)
                  {
                     _loc5_ = String(this._objectVo.properties.showCreate2).split(",");
                     _loc3_.x = int(_loc5_[0]);
                     _loc3_.y = int(_loc5_[1]);
                  }
               }
               else if(_loc2_ == -1)
               {
                  _loc3_ = mc.showCreate1;
                  if(this._objectVo.properties.showCreate1)
                  {
                     _loc5_ = String(this._objectVo.properties.showCreate1).split(",");
                     _loc3_.x = int(_loc5_[0]);
                     _loc3_.y = int(_loc5_[1]);
                  }
               }
               if(_loc3_)
               {
                  _loc3_.gotoAndPlay(1);
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      private function over() : void
      {
         if(_send)
         {
            return;
         }
         _send = true;
         var _loc2_:int = 11;
         var _loc1_:GateWayParam = new GateWayParam(_loc2_,0,null,true);
         _loc1_.otherData = {};
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc1_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(_nowWave >= this.totalWave || !_started)
         {
            return;
         }
         super.doInAdvance(param1);
         _nowTime += param1;
         var _loc2_:Number = _nowTime / getWaveTime();
         var _loc3_:Boolean = false;
         if(this._isWaveAllDeadToNextWave)
         {
            _loc3_ = this.getCurrentWaveAllDead();
         }
         if(_loc2_ > 1 || _loc3_)
         {
            _loc2_ = 1;
            _nowWave = _nowWave + 1;
            if(_nowWave >= this.totalWave)
            {
               mc.mc.filters = [Filter.grayFilter];
               createWave(_nowWave);
            }
            else
            {
               createWave(_nowWave);
            }
         }
         mc.mc.mcMask.scaleX = _loc2_;
         if(mc.mc.mc_icon)
         {
            mc.mc.mc_icon.x = -176 + 300 * _loc2_;
         }
         if(BattleModelManager.getIns().levelInfo.getScoreAdd() > 0)
         {
            if(mc.mc.mc_eff)
            {
               mc.mc.mc_eff.visible = true;
            }
         }
         else if(mc.mc.mc_eff)
         {
            mc.mc.mc_eff.visible = false;
         }
      }
      
      private function getCurrentWaveAllDead() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Vector.<int> = undefined;
         var _loc2_:int = 0;
         if(this._triggerVo)
         {
            _loc1_ = true;
            _loc3_ = this._triggerVo.points;
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(GameFrame.battleModelManager.getMonsterBirthAllDead(_loc3_[_loc2_]) == false)
               {
                  _loc1_ = false;
                  break;
               }
               _loc2_++;
            }
            return _loc1_;
         }
         return false;
      }
      
      private function getWaveTime() : Number
      {
         if(this.perWaveTimeArr.length > 1)
         {
            return this.perWaveTimeArr[this._nowWave];
         }
         return this.perWaveTimeArr[0];
      }
   }
}

