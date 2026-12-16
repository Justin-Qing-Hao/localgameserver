package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.display.components.MazeStateEffectEntity;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.UserVO;
   import org.moon.TextManager;
   import viewers.component.IconBase;
   
   public class OtherPlayerInfoViewer extends Component implements IAnimatable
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
      
      private var currFrame:int;
      
      public function OtherPlayerInfoViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip)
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
      
      override protected function init() : void
      {
         change();
         super.init();
         GameFrame.juggler.add(this);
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
         if(!param1)
         {
            return;
         }
         param1.mcBar.mask = param1.mcMask;
      }
      
      public function update(param1:UserVO) : void
      {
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
            if(_mc.txt_lev)
            {
               _mc.txt_lev.text = param1.level + "";
            }
         }
         if(this._lasHp != param1.hp)
         {
            this._lasHp = param1.hp;
            if(_mc.txt_hp)
            {
               _mc.txt_hp.text = Math.round(param1.hp) + "/" + Math.round(param1.allhpMax);
            }
            updatePer(_mcHp,param1.hp / param1.allhpMax);
         }
         if(this._lasMp != param1.mp)
         {
            this._lasMp = param1.mp;
            if(_mc.txt_mp)
            {
               _mc.txt_mp.text = param1.mp + "/" + Math.round(param1.allmpMax);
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
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         if(!param1)
         {
            return;
         }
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
      
      public function createHead() : void
      {
         _mc.head.removeChildren();
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(this._userVo.configVo.resourceId);
         var _loc2_:String = _loc3_.getIcon1Url();
         if(this._userVo.isQc || this.userVo.isPvP)
         {
            _loc2_ = _loc3_.getIcon2Url();
         }
         var _loc1_:IconBase = new IconBase(_loc2_);
         _mc.head.addChild(_loc1_);
      }
      
      public function createName() : void
      {
         var _loc1_:String = TextField(this._mc.txt_name).defaultTextFormat.align;
         var _loc3_:TextField = this.createTextField(this._mc.txt_name.x,this._mc.txt_name.y,116,_loc1_,14,16777215);
         var _loc2_:String = this._userVo.name;
         _loc3_.text = _loc2_;
         _loc3_.filters = this._mc.txt_name.filters;
         this._mc.addChild(_loc3_);
         _loc3_.x = this._mc.txt_name.x;
         _loc3_.y = this._mc.txt_name.y;
         this._mc.removeChild(this._mc.txt_name);
      }
      
      public function SetUserVo(param1:UserVO) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffEffectEntity = null;
         if(_buffs)
         {
            _loc3_ = 0;
            while(_loc3_ < _buffs.length)
            {
               _loc2_ = _buffs[_loc3_];
               if(_loc2_)
               {
                  _loc2_.Destroy();
               }
               _loc3_++;
            }
            this._buffs.length = 0;
         }
         this._userVo = param1;
         update(this._userVo);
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
            _loc2_++;
         }
         _buffs.length = 0;
         GameFrame.juggler.remove(this);
         super.Destroy();
      }
      
      public function advanceTime(param1:Number) : void
      {
         this.currFrame--;
         if(this.currFrame <= 0)
         {
            this.update(this.userVo as UserVO);
            this.currFrame = 5;
         }
      }
   }
}

