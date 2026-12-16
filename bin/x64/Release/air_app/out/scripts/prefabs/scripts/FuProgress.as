package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.VipModelManager;
   import models.vo.GateWayParam;
   import models.vo.module.VIPVo;
   
   public class FuProgress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      private var _screenBuff:GameObject;
      
      private var _send:Boolean;
      
      private var gradeArr:Array;
      
      public function FuProgress()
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
         mc.mcMask.scaleX = 0;
         if(mc.mc_eff)
         {
            mc.mc_eff.visible = false;
         }
         this.gradeArr = this._objectVo.properties.grade.split(";");
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(GameFrame.battleModelManager.levelInfo.time > 0)
         {
            GameFrame.battleModelManager.levelInfo.addTime(-1);
         }
         else
         {
            over();
         }
      }
      
      private function over() : void
      {
         var _loc6_:int = 0;
         if(_send)
         {
            return;
         }
         _send = true;
         this.doInAdvance(0);
         var _loc5_:int = 11;
         var _loc3_:GateWayParam = new GateWayParam(_loc5_,0,null,false);
         _loc3_.otherData = {};
         var _loc1_:Number = BattleModelManager.getIns().levelInfo.score;
         var _loc2_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc2_ && _loc2_.id > 0)
         {
            _loc1_ += Math.ceil(_loc1_ * _loc2_.flsIntegral);
         }
         var _loc4_:* = 0;
         _loc6_ = 0;
         while(_loc6_ < this.gradeArr.length)
         {
            if(_loc1_ >= this.gradeArr[_loc6_])
            {
               _loc4_ = _loc6_;
               break;
            }
            _loc6_++;
         }
         _loc3_.otherData.grade = _loc4_;
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc3_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         var _loc3_:Number = BattleModelManager.getIns().levelInfo.score;
         var _loc2_:VIPVo = VipModelManager.getIns().vipVo;
         var _loc4_:String = "";
         if(_loc2_ && _loc2_.id > 0)
         {
            _loc3_ += Math.ceil(_loc3_ * _loc2_.flsIntegral);
            _loc4_ = "（包含VIP加成）";
         }
         _loc3_ /= this._objectVo.properties.totalScore;
         if(_loc3_ >= 1)
         {
            _loc3_ = 1;
            over();
         }
         mc.mcMask.scaleX = _loc3_;
         mc.txt_per.text = int(100 * _loc3_) + "%" + _loc4_;
         if(!_screenBuff)
         {
            _screenBuff = GameObject.FindGameObjectByName("全屏buff");
            if(_screenBuff)
            {
               _screenBuff.gameObject.active = false;
            }
         }
         if(BattleModelManager.getIns().levelInfo.getScoreAdd() > 0)
         {
            if(mc.mc_eff)
            {
               mc.mc_eff.visible = true;
            }
         }
         else if(mc.mc_eff)
         {
            mc.mc_eff.visible = false;
         }
      }
   }
}

