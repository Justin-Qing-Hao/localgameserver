package viewers.component
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   
   public class PowerIcon extends Component implements IAnimatable
   {
      
      private var mc:MovieClip;
      
      private var userVo:UserVO;
      
      private var _currPowerNum:int = 0;
      
      private var bossBleed:BossBleed;
      
      public function PowerIcon(param1:UserVO, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:BossBleed = null)
      {
         this.bossBleed = param5;
         this.userVo = param1;
         super(param2,param3,param4);
      }
      
      override protected function init() : void
      {
         var _loc3_:String = null;
         var _loc4_:AssetItem = null;
         super.init();
         var _loc2_:String = "powericonWolf";
         _loc2_ = this.userVo.configVo.powericonLink;
         var _loc1_:Class = AssetManager.getIns().getClass("mission",_loc2_);
         if(!_loc1_)
         {
            _loc3_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc3_ = AssetsURL.getMapURL(_loc3_) + ".swf";
            _loc4_ = AssetManager.getIns().getAsset(_loc3_);
            _loc1_ = _loc4_.getClass(_loc2_) as Class;
         }
         if(_loc1_)
         {
            mc = new _loc1_();
            addChild(mc);
            mc.mc.gotoAndStop(1);
            GameFrame.juggler.add(this);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(this.userVo && this.userVo.isDie)
         {
            GameFrame.juggler.remove(this);
            Destroy();
            return;
         }
         if(this.bossBleed)
         {
            if(int(bossBleed.y + bossBleed.height / 2 + 4) != this.y)
            {
               this.y = int(bossBleed.y + bossBleed.height / 2 + 4);
            }
         }
         if(this.userVo.currPowerNum != this._currPowerNum)
         {
            this._currPowerNum = this.userVo.currPowerNum;
            mc.mc.gotoAndPlay("s" + this._currPowerNum);
         }
      }
   }
}

