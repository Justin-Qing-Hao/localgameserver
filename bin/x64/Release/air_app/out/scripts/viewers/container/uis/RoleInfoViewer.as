package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.display.components.MazeStateEffectEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.wui.components.Component;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.MallVo;
   import models.vo.wing.WingSkillVo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.IconBase;
   
   public class RoleInfoViewer extends Component
   {
      
      private var _mcHp:MovieClip;
      
      private var _mcMp:MovieClip;
      
      private var _mcExp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _type:String;
      
      private var _petMc:MovieClip;
      
      private var _userVo:UserVO;
      
      private var _buffs:Vector.<Component> = new Vector.<Component>();
      
      public var num:int;
      
      private var _grayed:Boolean;
      
      private var _lasLv:int;
      
      private var _lasHp:Number;
      
      private var _lasMp:Number;
      
      private var _lasExp:int = -1;
      
      private var _currWingCdPer:Number = 0;
      
      private var headMask:Shape;
      
      public function RoleInfoViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip)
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
         var _self:*;
         var txt_lev:TextField;
         change();
         _mc.btn_revive.visible = false;
         getBtnRevive().addEventListener("click",onBtnReviveClick);
         headMask = new Shape();
         headMask.graphics.beginFill(0);
         headMask.graphics.drawCircle(0,0,30);
         headMask.graphics.endFill();
         _mc.addChild(headMask);
         headMask.x = _mc.head.x;
         headMask.y = _mc.head.y;
         _mc.head.mask = headMask;
         if(_mc.mc_trans)
         {
            _mc.mc_trans.visible = false;
         }
         if(_mc.mc_wingSkill)
         {
            _mc.mc_wingSkill.visible = false;
            _mc.mc_wingSkill.mc_mask.scaleY = 0;
            _mc.mc_wingSkill.mc_full.visible = _mc.mc_wingSkill.mc_release.visible = false;
            _mc.mc_wingSkill.mc_full.mouseEnabled = false;
            _mc.mc_wingSkill.mc_release.mouseEnabled = false;
            _self = this;
            _mc.mc_wingSkill.mc_mouse.addEventListener("mouseOver",function(param1:*):void
            {
               var _loc4_:WingSkillVo = null;
               var _loc2_:int = 931 + (_self.userVo.ps - 1);
               var _loc3_:Object = _self.userVo.getWingSkill();
               if(_loc3_)
               {
                  _loc4_ = Unify.vo(_loc3_.skillId,"WingSkill");
                  TipsManager.getIns().showSimple(Unify.tip(_loc2_,[_loc4_.name,_loc4_.describe]),_mc.mc_wingSkill.mc_mouse);
               }
            });
         }
         txt_lev = _mc.txt_lev;
         if(txt_lev)
         {
            txt_lev.autoSize = "center";
         }
      }
      
      protected function onBtnReviveClick(param1:Event) : void
      {
         var _loc7_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc8_:int = 0;
         var _loc4_:Boolean = false;
         var _loc10_:MallVo = null;
         var _loc6_:ReviveParam = null;
         if(BattleModelManager.getIns().levelInfo.Config.canVipResurrection)
         {
            _loc7_ = ModelManager.getFreeResurrection() >= 1;
            if(_loc7_)
            {
               _loc3_ = true;
            }
         }
         var _loc9_:int = 1;
         if(_loc3_ == false)
         {
            _loc8_ = BagModelManager.getIns().getUseItemNumById(101001001);
            Debug.Log("背包中还魂数=",_loc8_);
            if(_loc8_ < 1)
            {
               _loc7_ = false;
            }
            else
            {
               _loc7_ = true;
            }
         }
         if(_loc7_ == false)
         {
            _loc10_ = ModelManager.getShopPropItem(101001001);
            if(int(_loc10_.consume_count) <= UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
            {
               _loc7_ = true;
               _loc4_ = true;
            }
         }
         var _loc5_:int = GameFrame.battleModelManager.levelInfo.getCanReviveNum();
         if(_loc5_ == 0)
         {
            this.getBtnRevive().filters = [Filter.grayFilter];
            return;
         }
         if(_loc4_)
         {
            _loc6_ = new ReviveParam(true,GameFrame.battleModelManager.levelInfo.isP2,_loc3_,101001001,_loc9_,_loc5_,_loc4_,false);
            _loc6_.SetReviveP(this.userVo.ps);
            ApplicationFacade.getInstance().sendNotification("CMD_CREATE_RESURRECTION",_loc6_);
            return;
         }
         var _loc2_:ReviveParam = new ReviveParam(true,false,_loc3_,101001001,1,_loc5_,false,false);
         _loc2_.SetReviveP(this.userVo.ps);
         _loc2_.backFunc = onReviveComplete;
         ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_loc2_);
      }
      
      public function change() : void
      {
         _mcHp = _mc.mcHp;
         _mcMp = _mc.mcMp;
         _mcExp = _mc.mcExp;
         reMask(_mcHp);
         reMask(_mcMp);
         if(_mcExp)
         {
            reMask(_mcExp);
         }
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
      }
      
      private function onReviveComplete() : void
      {
         _mc.btn_revive.visible = false;
      }
      
      public function update(param1:UserVO) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         if(param1.isNotJoinBattle)
         {
            if(this._grayed)
            {
               return;
            }
            this._grayed = true;
            this.filters = [Filter.grayFilter];
         }
         else if(this._grayed)
         {
            this._grayed = false;
            this.filters = null;
         }
         if(this._lasLv != param1.level)
         {
            this._lasLv = param1.level;
            _mc.txt_lev.text = param1.level + "";
         }
         if(this._lasHp != param1.hp)
         {
            this._lasHp = param1.hp;
            if(param1.isPvP2)
            {
               _mc.txt_hp.text = Math.round(param1.hp);
            }
            else
            {
               _mc.txt_hp.text = Math.round(param1.hp) + "/" + Math.round(param1.allhpMax);
            }
            updatePer(_mcHp,param1.hp / param1.allhpMax);
         }
         if(this._lasMp != param1.mp)
         {
            this._lasMp = param1.mp;
            if(param1.isPvP2)
            {
               _mc.txt_mp.text = Math.round(param1.mp) + "";
            }
            else
            {
               _mc.txt_mp.text = Math.round(param1.mp) + "/" + param1.allmpMax;
            }
            updatePer(_mcMp,param1.mp / param1.allmpMax);
         }
         if(this._lasExp != param1.exp)
         {
            this._lasExp = param1.exp;
            if(_mc.txt_exp)
            {
               _mc.txt_exp.text = param1.exp + "/" + param1.getNextLevelExp();
            }
            if(_mcExp)
            {
               updatePer(_mcExp,param1.exp / param1.getNextLevelExp());
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isP2 && GameFrame.battleModelManager.levelInfo.isXingDou == false)
         {
            if(param1.isDie && _mc.btn_revive)
            {
               if(_mc.btn_revive.visible == false)
               {
                  _mc.btn_revive.visible = true;
               }
            }
            else if(_mc.btn_revive.visible == true)
            {
               _mc.btn_revive.visible = false;
            }
         }
         updateWebPing(param1.pingTime);
         if(this.userVo.isMonsterTransforming)
         {
            if(this._mc.mc_trans)
            {
               this._mc.mc_trans.txt_trans.text = Math.ceil(this.userVo.endurance);
            }
         }
         this.createWing();
         if(_mc.mc_wingSkill && _mc.mc_wingSkill.visible)
         {
            _loc2_ = Number(this.userVo.getWingSkill().cdPer);
            if(this._currWingCdPer != _loc2_)
            {
               _currWingCdPer = _loc2_;
               _mc.mc_wingSkill.mc_mask.scaleY = _loc2_;
               _mc.mc_wingSkill.mc_full.visible = _loc2_ >= 1;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isXingDou)
         {
            if(param1.isDie)
            {
               _loc3_ = 0;
               while(_loc3_ < _buffs.length)
               {
                  if(_buffs[_loc3_])
                  {
                     _buffs[_loc3_].Destroy();
                  }
                  _loc3_++;
               }
               _buffs.length = 0;
            }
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
      
      public function addMazeState(param1:Object) : void
      {
         var _loc4_:MazeStateEffectEntity = null;
         var _loc3_:Object = param1.prop;
         var _loc2_:UserVO = param1.userVo;
         if(_loc2_ != this._userVo)
         {
            return;
         }
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc3_.config.resourceId);
         if(_loc5_ && _loc5_.icon3)
         {
            _loc4_ = new MazeStateEffectEntity(_loc3_,true);
            _buffs.push(_loc4_);
            addChild(_loc4_);
            _loc4_.alpha = 0;
            TweenMax.to(_loc4_,0.4,{"alpha":1});
            updateBuffIcon();
         }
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
         var _loc7_:int = 0;
         var _loc6_:BuffEffectEntity = null;
         var _loc2_:MazeStateEffectEntity = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc3_:BuffVO = param1 as BuffVO;
         if(_loc3_ && _loc3_.receiveEntity && _loc3_.receiveEntity.userVo.Id == this._userVo.Id)
         {
            _loc7_ = 0;
            while(_loc7_ < _buffs.length)
            {
               _loc6_ = _buffs[_loc7_] as BuffEffectEntity;
               _loc2_ = _buffs[_loc7_] as MazeStateEffectEntity;
               _loc4_ = false;
               if(_loc2_ && _loc2_.propVo.buffs)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc2_.propVo.buffs.length)
                  {
                     if(_loc2_.propVo.buffs[_loc5_].id == _loc3_.config.id)
                     {
                        _loc4_ = true;
                        break;
                     }
                     _loc5_++;
                  }
               }
               if(_loc4_)
               {
                  _loc2_.Destroy();
                  _buffs.splice(_loc7_,1);
                  updateBuffIcon();
                  break;
               }
               if(_loc6_ && _loc6_.ID == _loc3_.id)
               {
                  _loc6_.Destroy();
                  _buffs.splice(_loc7_,1);
                  updateBuffIcon();
                  break;
               }
               _loc7_++;
            }
         }
      }
      
      private function updateBuffIcon() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Component = null;
         var _loc4_:int = 75;
         var _loc1_:int = 60;
         if(ps == 2)
         {
            _loc4_ = 144;
         }
         if(this.userVo.isPk || this.userVo.isQc || this.userVo.isPvP)
         {
            _loc4_ = 90;
            _loc1_ = 74;
            if(num == 2)
            {
               _loc4_ = 282;
            }
         }
         if(this.userVo.isPvP2)
         {
            _loc4_ = 90;
            _loc1_ = 70;
            if(num == 2)
            {
               _loc4_ = 86;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _buffs.length)
         {
            _loc2_ = _buffs[_loc3_];
            _loc2_.x = _loc4_;
            _loc2_.y = _loc1_;
            if(num == 2)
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
         var _loc6_:int = 0;
         var _loc5_:BuffEffectEntity = null;
         var _loc2_:String = null;
         var _loc4_:TextField = null;
         var _loc3_:String = null;
         if(_buffs)
         {
            _loc6_ = 0;
            while(_loc6_ < _buffs.length)
            {
               _loc5_ = _buffs[_loc6_];
               if(_loc5_)
               {
                  _loc5_.Destroy();
               }
               _loc6_++;
            }
            this._buffs.length = 0;
         }
         this._userVo = param1;
         update(this._userVo);
         createHead();
         createWing();
         if(param1.isPvP2)
         {
            _loc2_ = TextField(this._mc.txt_name).defaultTextFormat.align;
            _loc4_ = this.createTextField(this._mc.txt_name.x,this._mc.txt_name.y,116,_loc2_,14,16777215);
            _loc3_ = param1.name;
            _loc3_ = _loc3_.slice(0,7);
            if(_loc3_.length < param1.name.length)
            {
               _loc3_ += "...";
            }
            _loc4_.text = _loc3_;
            _loc4_.filters = this._mc.txt_name.filters;
            this._mc.addChild(_loc4_);
            _loc4_.x = this._mc.txt_name.x;
            _loc4_.y = this._mc.txt_name.y;
            this._mc.removeChild(this._mc.txt_name);
         }
      }
      
      private function createWing() : void
      {
         var _loc1_:Object = null;
         if(_mc.mc_wingSkill && GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.canTakeWingSkill)
         {
            _loc1_ = this.userVo.getWingSkill();
            _mc.mc_wingSkill.visible = _loc1_ != null;
         }
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
      
      private function createHead() : void
      {
         _mc.head.removeChildren();
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(this._userVo.configVo.resourceId);
         var _loc2_:String = _loc3_.getIcon1Url();
         if(this._userVo.isQc || this.userVo.isPvP || this.userVo.isPk)
         {
            _loc2_ = _loc3_.getIcon2Url();
         }
         var _loc1_:IconBase = new IconBase(_loc2_);
         _mc.head.addChild(_loc1_);
         if(this._userVo.isMonsterTransforming)
         {
            if(_mc.mc_trans)
            {
               _mc.mc_trans.visible = true;
            }
         }
         else if(_mc.mc_trans)
         {
            _mc.mc_trans.visible = false;
         }
      }
      
      override public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Component = null;
         this._userVo = null;
         _loc2_ = 0;
         while(_loc2_ < _buffs.length)
         {
            _loc1_ = _buffs[_loc2_];
            _loc1_.Destroy();
            _buffs[_loc2_] = null;
            _loc2_++;
         }
         this._buffs = null;
         getBtnRevive().removeEventListener("click",onBtnReviveClick);
         if(headMask)
         {
            headMask.graphics.clear();
            headMask = null;
         }
         this.removeChildren();
         _buffs.length = 0;
         _buffs = null;
         _mc.stop();
         _mc.removeChildren();
         _mc = null;
         _mcExp = null;
         _mcHp = null;
         _mcMp = null;
         _petMc = null;
         super.Destroy();
      }
      
      public function updateWebPing(param1:Number) : void
      {
         if(!_mc.mcPing)
         {
            return;
         }
         if(_mc.mcPing.visible == false)
         {
            return;
         }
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
      
      public function releaseWingSkill(param1:UserVO) : void
      {
         if(this.userVo == param1)
         {
            if(_mc.mc_wingSkill)
            {
               MovieClip(_mc.mc_wingSkill.mc_release).gotoAndPlay(1);
               MovieClip(_mc.mc_wingSkill.mc_release).visible = true;
            }
         }
      }
   }
}

