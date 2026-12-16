package viewers.component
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
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.vo.UserVO;
   
   public class BossBleed extends Component implements IAnimatable
   {
      
      private var txt_bossName:TextField;
      
      private var _textFormat_normal:TextFormat;
      
      private var _textFormat_em:TextFormat;
      
      private var mc:MovieClip;
      
      private var _userVo:UserVOBase;
      
      private var bnum:int;
      
      private var perBleed:Number;
      
      private var bars:Array;
      
      private var _tween:TweenMax;
      
      private var txt_BleedNum:TextField;
      
      private var _protectTween:TweenMax;
      
      private var _buffs:Vector.<Component> = new Vector.<Component>();
      
      private var lastHp:Number = -1;
      
      private var _hpProtectIcons:Object = {};
      
      public function BossBleed(param1:UserVOBase, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0)
      {
         _userVo = param1;
         super(param2,param3,param4);
         EventManager.on("evt_onHpProtectRelease",this.evt_onHpProtectRelease);
      }
      
      private function evt_onHpProtectRelease(param1:Object) : void
      {
         var _loc4_:Bitmap = null;
         var _loc2_:UserVO = param1.userVo;
         var _loc3_:Number = Number(param1.per);
         if(_loc2_.Id == this._userVo.Id)
         {
            _loc4_ = _hpProtectIcons[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.parent && _loc4_.parent.contains(_loc4_))
               {
                  _loc4_.parent.removeChild(_loc4_);
               }
               _loc4_.bitmapData.dispose();
            }
         }
      }
      
      public function get userVo() : UserVOBase
      {
         return _userVo;
      }
      
      override protected function init() : void
      {
         var _loc12_:TextField = null;
         var _loc6_:Object = null;
         var _loc20_:Class = null;
         var _loc14_:int = 0;
         var _loc8_:int = 0;
         var _loc16_:MovieClip = null;
         var _loc11_:Object = null;
         var _loc17_:Array = null;
         var _loc9_:* = 0;
         var _loc18_:Bitmap = null;
         var _loc15_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc7_:int = 0;
         var _loc10_:String = null;
         var _loc19_:Number = NaN;
         var _loc13_:int = 0;
         super.init();
         var _loc5_:String = "boosBleedBar";
         var _loc3_:Class = AssetManager.getIns().getClass("mission",_loc5_);
         if(_loc3_)
         {
            mc = new _loc3_();
            addChild(mc);
            mc.gotoAndStop(1);
            GameFrame.juggler.add(this);
            txt_bossName = mc.txt_bossName;
            _loc12_ = new TextField();
            _loc12_.autoSize = "left";
            if(this._userVo.name.indexOf("羬") > -1)
            {
               _loc12_.embedFonts = false;
            }
            else
            {
               _loc12_.embedFonts = true;
            }
            _textFormat_normal = txt_bossName.defaultTextFormat;
            if(GameFrame.battleModelManager.levelInfo)
            {
               if(GameFrame.battleModelManager.levelInfo.Config.difficult == 1)
               {
                  _textFormat_normal.color = 16769037;
               }
               if(GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
               {
                  _textFormat_normal.color = 16187630;
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isNewSkyTree())
               {
                  _textFormat_normal.color = 16187630;
               }
            }
            _loc12_.defaultTextFormat = _textFormat_normal;
            _textFormat_em = new TextFormat(_textFormat_normal.font,_textFormat_normal.size,16726469,_textFormat_normal.bold);
            txt_bossName.visible = false;
            _loc12_.x = txt_bossName.x;
            _loc12_.y = txt_bossName.y;
            mc.addChild(_loc12_);
            _loc12_.filters = txt_bossName.filters;
            _loc12_.selectable = false;
            txt_bossName = _loc12_;
            txt_BleedNum = mc.txt_BleedNum;
            txt_bossName.text = this._userVo.name;
            bnum = 3;
            if(this._userVo.isUnionBoss || this._userVo.isWorldBoss)
            {
               bnum = 99;
            }
            if(GameFrame.battleModelManager.levelInfo)
            {
               if(GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.isSingleThree())
               {
                  bnum = 9;
               }
            }
            if(bnum == 3 && this._userVo.configVo && this._userVo.configVo.custom)
            {
               _loc6_ = this._userVo.configVo.custom;
               if(typeof this._userVo.configVo.custom == "string")
               {
                  _loc6_ = JSON.parse(this._userVo.configVo.custom as String);
                  _loc6_ = _loc6_.s;
               }
               if(_loc6_.bleedBarNum)
               {
                  bnum = _loc6_.bleedBarNum;
               }
            }
            _loc5_ = "bar1";
            _loc14_ = this.numChildren;
            _loc8_ = 0;
            while(_loc8_ < bnum)
            {
               _loc5_ = "bossbar" + (_loc8_ % 3 + 1);
               _loc20_ = AssetManager.getIns().getClass("mission",_loc5_);
               _loc16_ = new _loc20_();
               _loc16_.x = -99;
               _loc16_.y = 27;
               _loc16_.name = "bar" + (_loc8_ + 1);
               mc.addChildAt(_loc16_,_loc14_);
               mc[_loc16_.name] = _loc16_;
               _loc16_.visible = false;
               _loc8_++;
            }
            if(txt_BleedNum)
            {
               txt_BleedNum.text = "X" + bnum;
               mc.addChild(txt_BleedNum);
            }
            _loc11_ = this._userVo.configVo.hpProtect;
            if(_loc11_)
            {
               _loc17_ = [];
               for(_loc9_ in _loc11_)
               {
                  _loc17_.push(Number(_loc9_));
               }
               _loc17_.sort(2);
            }
            perBleed = this._userVo.hpMax / bnum;
            bars = [];
            _loc9_ = 0;
            while(_loc9_ < bnum)
            {
               mc["bar" + (_loc9_ + 1)].per = 1 - 1 / bnum * (_loc9_ + 1);
               mc["bar" + (_loc9_ + 1)].hp = Math.round(this._userVo.hpMax - 1 / bnum * (_loc9_ + 1) * this._userVo.hpMax);
               mc["bar" + (_loc9_ + 1)].hpMax = perBleed;
               mc["bar" + (_loc9_ + 1)].next = mc["bar" + (_loc9_ + 2)];
               bars.push(mc["bar" + (_loc9_ + 1)]);
               if(_loc17_)
               {
                  if(_loc17_[0] >= mc["bar" + (_loc9_ + 1)].per)
                  {
                     _loc5_ = "hpProtectIcon";
                     _loc20_ = AssetManager.getIns().getClass("mission",_loc5_);
                     _loc18_ = new Bitmap(new _loc20_() as BitmapData);
                     _loc15_ = Number(bars[_loc9_].hpMax);
                     _loc2_ = Number(bars[_loc9_].hp);
                     _loc4_ = (this._userVo.hpMax * _loc17_[0] - _loc2_) / mc["bar" + (_loc9_ + 1)].hpMax;
                     _loc18_.x = 272 * _loc4_;
                     mc["bar" + (_loc9_ + 1)].addChild(_loc18_);
                     _hpProtectIcons[_loc17_[0]] = _loc18_;
                     mc["bar" + (_loc9_ + 1)].hpProtectIcon = _loc18_;
                     _loc18_.visible = false;
                     _loc17_.shift();
                  }
               }
               _loc9_++;
            }
            _loc1_ = txt_bossName.x + txt_bossName.textWidth + 26;
            _loc7_ = 0;
            while(_loc7_ < ResistType.Types.length)
            {
               _loc10_ = ResistType.Types[_loc7_];
               if(_loc10_ != null)
               {
                  _loc19_ = Number(this._userVo.configVo[_loc10_]);
                  if(_loc19_ != 0)
                  {
                     if(_loc19_ > 0)
                     {
                        _loc13_ = int(ResistType.ResourceAdd[_loc7_]);
                     }
                     else
                     {
                        _loc13_ = int(ResistType.ResourceRemove[_loc7_]);
                     }
                     addResistIconBy(_loc13_,_loc1_,txt_bossName.y + txt_bossName.height / 2 - 2);
                     _loc1_ += 30;
                  }
               }
               _loc7_++;
            }
            if(mc.mcProtectPointBar)
            {
               mc.mcProtectPointBar.visible = false;
               if(this._userVo && this._userVo.configVo && this._userVo.configVo.showProtect)
               {
                  mc.mcProtectPointBar.visible = true;
               }
               mc.mcProtectPointBar.mcMask.scaleX = 0;
            }
         }
      }
      
      private function addResistIconBy(param1:int, param2:Number, param3:Number) : void
      {
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourceByID(param1);
         var _loc6_:String = AssetsURL.getAssetsUrl("icon/resist/" + _loc5_.normal);
         var _loc4_:IconSprite = new IconSprite(_loc6_);
         addChild(_loc4_);
         _loc4_.x = param2;
         _loc4_.y = param3;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc9_:int = 0;
         var _loc6_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc7_:int = 0;
         var _loc5_:UserVOBase = null;
         var _loc3_:int = 0;
         var _loc8_:Number = NaN;
         if(this._userVo && bars)
         {
            if(this.lastHp == this._userVo.hp)
            {
               return;
            }
            this.lastHp = this._userVo.hp;
            _loc9_ = 0;
            _loc9_ = 0;
            while(_loc9_ < bars.length)
            {
               if(bars[_loc9_].per < this._userVo.hp / this._userVo.hpMax)
               {
                  bars[_loc9_].visible = true;
                  if(bars[_loc9_].hpProtectIcon)
                  {
                     bars[_loc9_].hpProtectIcon.visible = true;
                  }
                  if(bars[_loc9_].next)
                  {
                     bars[_loc9_].next.visible = true;
                     bars[_loc9_].next.mcMask.scaleX = 1;
                  }
                  break;
               }
               bars[_loc9_].visible = false;
               if(_tween)
               {
                  _tween.kill();
               }
               _loc9_++;
            }
            if(_loc9_ < bars.length)
            {
               _loc6_ = Number(bars[_loc9_].hpMax);
               _loc2_ = Number(bars[_loc9_].hp);
               _loc4_ = (this._userVo.hp - _loc2_) / _loc6_;
               _tween = TweenMax.to(bars[_loc9_].mcMask,0.6,{"scaleX":_loc4_});
            }
            if(txt_BleedNum)
            {
               _loc7_ = bars.length - _loc9_;
               if(this._userVo.getHideBossBleedBar())
               {
                  _loc7_ = 0;
                  GameFrame.juggler.remove(this);
                  GameFrame.juggler.delayCall(Destroy,1);
               }
               txt_BleedNum.text = "X" + _loc7_;
            }
            if(mc.mcProtectPointBar && mc.mcProtectPointBar.visible)
            {
               _loc5_ = this._userVo;
               if(_loc5_.currBoss)
               {
                  _loc5_ = _loc5_.currBoss;
               }
               _loc3_ = _loc5_.configVo.protectPoint;
               if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  _loc3_ += _loc3_ * CommonConfig.doubleProtectPoint;
               }
               else if(GameFrame.battleModelManager.levelInfo.isP2_doubleProtectPoint)
               {
                  _loc3_ += _loc3_ * CommonConfig.doubleProtectPoint;
               }
               _loc8_ = _loc5_.nowProScore / _loc3_;
               if(_loc8_ > 1)
               {
                  _loc8_ = 1;
               }
               if(_loc8_ < 0)
               {
                  _loc8_ = 0;
               }
               if(this._protectTween)
               {
                  this._protectTween.kill();
               }
               this._protectTween = TweenMax.to(mc.mcProtectPointBar.mcMask,0.3,{"scaleX":_loc8_});
            }
         }
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc4_:ResourceVO = null;
         var _loc3_:BuffEffectEntity = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         if(_loc2_)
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
         if(_loc3_)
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
         var _loc4_:int = -97;
         var _loc1_:int = 52;
         _loc3_ = 0;
         while(_loc3_ < _buffs.length)
         {
            _loc2_ = _buffs[_loc3_];
            _loc2_.x = _loc4_;
            _loc2_.y = _loc1_;
            _loc4_ += 32;
            _loc3_++;
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         EventManager.off("evt_onHpProtectRelease",this.evt_onHpProtectRelease);
      }
   }
}

