package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.vo.BattleLevelParam;
   import models.vo.UserVO;
   import viewers.component.IconBase;
   
   public class TeamRoleViewer extends Component
   {
      
      private var _mcHp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _type:String;
      
      private var _userVo:UserVO;
      
      private var levParam:BattleLevelParam;
      
      public function TeamRoleViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip, param5:BattleLevelParam)
      {
         this.levParam = param5;
         this._mc = param4;
         this.addChild(param4);
         super(param1,param2,param3);
      }
      
      public function get userVo() : UserVOBase
      {
         return _userVo;
      }
      
      public function get ps() : int
      {
         return _userVo.ps;
      }
      
      public function getBtnRevive() : DisplayObject
      {
         return _mc.btn_revive.btn_revive;
      }
      
      override protected function init() : void
      {
         change();
         super.init();
      }
      
      public function change() : void
      {
         if(!(levParam && levParam.Config.isHalo()))
         {
            if(_mc.mc_flag)
            {
               _mc.mc_flag.visible = false;
            }
         }
         _mcHp = _mc.mcHp;
         reMask(_mcHp);
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
      }
      
      public function updateWebPing(param1:Number) : void
      {
         if(param1 <= 100)
         {
            _mc.mcPing.gotoAndStop(1);
         }
         else if(param1 > 100 && param1 <= 200)
         {
            _mc.mcPing.gotoAndStop(2);
         }
         else
         {
            _mc.mcPing.gotoAndStop(3);
         }
      }
      
      public function update(param1:UserVO) : void
      {
         _mc.txt_lev.text = param1.level + "";
         updatePer(_mcHp,param1.hp / param1.allhpMax);
         updateWebPing(param1.pingTime);
         updateFlag();
         if(param1.isDie)
         {
            _mc.filters = [Filter.grayFilter];
         }
         else
         {
            _mc.filters = null;
         }
      }
      
      public function updateFlag() : void
      {
         if(levParam && levParam.Config.isHalo())
         {
            _mc.mc_flag.mc_win.visible = this._userVo.haloState == 3;
            _mc.mc_flag.mc_attack.visible = this._userVo.haloState == 1;
            _mc.mc_flag.mc_fail.visible = this._userVo.haloState == 4;
            _mc.mc_flag.mc_offline.visible = this._userVo.haloState == 2;
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         if(param2 > 1)
         {
            param2 = 1;
         }
         param1.mcMask.scaleX = param2;
         if(param1.mcBar2)
         {
            TweenMax.to(param1.mcBar2,1,{"scaleX":param2});
         }
      }
      
      public function getHeadMcPoint() : Point
      {
         return _mc.head.localToGlobal(new Point());
      }
      
      public function addBuff(param1:Object) : void
      {
      }
      
      public function delBuff(param1:Object) : void
      {
      }
      
      public function SetUserVo(param1:UserVO) : void
      {
         this._userVo = param1;
         update(this._userVo);
         createHead();
      }
      
      public function HideHp() : void
      {
         if(this._mcHp)
         {
            this._mcHp.visible = false;
         }
         if(this._mc.mc_thp)
         {
            this._mc.mc_thp.visible = false;
         }
      }
      
      public function UpdateWin(param1:Boolean) : void
      {
         if(param1)
         {
            _mc.filters = null;
         }
         else
         {
            _mc.filters = [Filter.grayFilter];
         }
      }
      
      private function createHead() : void
      {
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(this._userVo.configVo.resourceId);
         var _loc2_:String = _loc3_.getIcon1Url();
         var _loc1_:IconBase = new IconBase(_loc2_);
         _mc.head.addChild(_loc1_);
      }
      
      override public function Destroy() : void
      {
         this._userVo = null;
         super.Destroy();
      }
   }
}

