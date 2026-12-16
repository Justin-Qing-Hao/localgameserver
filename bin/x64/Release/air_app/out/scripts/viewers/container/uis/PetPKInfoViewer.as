package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import viewers.component.IconBase;
   
   public class PetPKInfoViewer extends Component
   {
      
      private var _mcHp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _type:String;
      
      private var _petMc:MovieClip;
      
      private var _userVo:UserVO;
      
      private var _buffs:Vector.<BuffEffectEntity> = new Vector.<BuffEffectEntity>();
      
      public function PetPKInfoViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip)
      {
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
         _mcHp = _mc.mcHp;
         reMask(_mcHp);
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
         if(param1.mcBar2 && param1.mcMask2)
         {
            param1.mcBar2.mask = param1.mcMask2;
         }
      }
      
      public function update(param1:UserVO) : void
      {
         _mc.txt_lev.text = param1.level + "";
         _mc.txt_lev.autoSize = "center";
         _mc.txt_hp.text = Math.round(param1.hp) + "/" + Math.round(param1.allhpMax);
         updatePer(_mcHp,param1.hp / param1.allhpMax);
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
            if(param1.mcMask2)
            {
               TweenMax.to(param1.mcMask2,1,{"scaleX":param2});
            }
            else
            {
               TweenMax.to(param1.mcBar2,1,{"scaleX":param2});
            }
         }
      }
      
      public function getHeadMcPoint() : Point
      {
         return _mc.head.localToGlobal(new Point());
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc4_:ResourceVO = null;
         var _loc3_:BuffEffectEntity = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         if(_loc2_ && _loc2_.receiveEntity && _loc2_.receiveEntity.userVo == this._userVo)
         {
            if(_loc2_.config.resourceId > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(_loc2_.config.resourceId);
               if(_loc4_ && _loc4_.icon2)
               {
                  _loc3_ = new BuffEffectEntity(_loc2_,true);
                  _buffs.push(_loc3_);
                  addChild(_loc3_);
                  _loc3_.alpha = 0;
                  TweenMax.to(_loc3_,0.4,{"alpha":1});
                  updateBuffIcon();
               }
            }
         }
      }
      
      public function delBuff(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BuffEffectEntity = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         if(_loc2_ && _loc2_.receiveEntity && _loc2_.receiveEntity.userVo == this._userVo)
         {
            _loc4_ = 0;
            while(_loc4_ < _buffs.length)
            {
               _loc3_ = _buffs[_loc4_];
               if(_loc3_.ID == _loc2_.id)
               {
                  _loc3_.Destroy();
                  _buffs.splice(_loc4_,1);
                  updateBuffIcon();
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      private function updateBuffIcon() : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffEffectEntity = null;
         var _loc4_:int = 90;
         var _loc1_:int = 80;
         if(ps == 2)
         {
            _loc4_ = 144;
         }
         _loc3_ = 0;
         while(_loc3_ < _buffs.length)
         {
            _loc2_ = _buffs[_loc3_];
            _loc2_.x = _loc4_;
            _loc2_.y = _loc1_;
            if(ps == 2)
            {
               _loc4_ -= 32;
            }
            else
            {
               _loc4_ += 32;
            }
            _loc3_++;
         }
      }
      
      public function SetUserVo(param1:UserVO) : void
      {
         this._userVo = param1;
         update(this._userVo);
         createHead();
      }
      
      private function createHead() : void
      {
         var _loc2_:int = this._userVo.configVo.resourceId;
         if(this._userVo is PetUserVO && PetUserVO(this._userVo).sex == 2)
         {
            _loc2_ = int(PetConfigVO(this._userVo.configVo).resource_female);
         }
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc2_);
         if(this._userVo is PetUserVO)
         {
            _loc4_ = PetUserVO(this._userVo).getResourceVo();
         }
         var _loc3_:String = _loc4_.getIcon1Url();
         var _loc1_:IconBase = new IconBase(_loc3_);
         _mc.head.addChild(_loc1_);
      }
      
      override public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffEffectEntity = null;
         this._userVo = null;
         _loc2_ = 0;
         while(_loc2_ < _buffs.length)
         {
            _loc1_ = _buffs[_loc2_];
            _loc1_.Destroy();
            _loc2_++;
         }
         _buffs.length = 0;
         super.Destroy();
      }
   }
}

