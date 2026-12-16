package viewers.container.uis.petbrawl
{
   import com.bit101.components.HBox;
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ImageLoader;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getTimer;
   import models.AssetName;
   import models.managers.PetBrawlManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleIconVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.WButton;
   
   public class PetBrawlUI extends Sprite
   {
      
      private var all:Array;
      
      private var f:NativeFactory;
      
      private var off:Array;
      
      private var on:Array;
      
      private var cs:Array = [];
      
      private var loadar:Armature;
      
      private var _timeMc:MovieClip;
      
      private var time:Number;
      
      private var _shapes:Array = [];
      
      private var _ars:Array = [];
      
      private var _putDownHbox:HBox;
      
      private var _deleted:Boolean;
      
      private var _props:Vector.<PropBody>;
      
      private var wait_settleAr:Armature;
      
      private var eff_kuanbaoAr:Armature;
      
      private var _playArs:Vector.<Armature>;
      
      private var _lastDate:Date;
      
      private var _elapsedTime:Number;
      
      private var _throttleTimeArr:Array = [0,0];
      
      public function PetBrawlUI()
      {
         super();
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName(AssetName.PET_BRAWL);
         var _loc1_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(_loc2_);
         f = _loc1_.dragonFactory;
         addEventListener("enterFrame",this.one);
      }
      
      public function createWaitBg() : void
      {
         var _loc1_:Armature = f.buildArmature("wait_bg");
         addChild(_loc1_.display as Sprite);
         _ars.push(_loc1_);
      }
      
      public function createFightView(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc12_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:Shape = null;
         var _loc10_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < param1.message.players.length)
         {
            _loc6_ = Number(param1.message.players[_loc12_].playerId);
            if(_loc6_ == UserModelManager.getIns().getCurretPlayerInfo().uid)
            {
               _loc5_ = param1.message.players[_loc12_].rid;
               break;
            }
            _loc12_++;
         }
         var _loc11_:Sprite = new Sprite();
         addChild(_loc11_);
         var _loc2_:int = 0;
         var _loc3_:Array = param1.message.btlWin || [];
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            if(_loc3_[_loc10_] == "")
            {
               _loc4_ = f.getTextureDisplay("icon_same") as Shape;
            }
            else if(_loc3_[_loc10_] == _loc5_)
            {
               _loc4_ = f.getTextureDisplay("icon_succ") as Shape;
            }
            else
            {
               _loc4_ = f.getTextureDisplay("icon_fail") as Shape;
            }
            _loc11_.addChild(_loc4_);
            _loc4_.x = _loc2_;
            _loc2_ += 50;
            _shapes.push(_loc4_);
            _loc10_++;
         }
         _loc11_.x = 940 / 2 - _loc11_.width / 2;
         _loc11_.y = 96;
         var _loc9_:Object = param1.message.players[0];
         var _loc7_:Array = [-1,-1];
         if(_loc9_.useFuLu is Array)
         {
            _loc7_[1] = _loc9_.useFuLu[0];
         }
         else
         {
            _loc7_[1] = _loc9_.useFuLu;
         }
         if(_loc9_.btlTianFu is Array)
         {
            _loc7_[0] = _loc9_.btlTianFu[0];
         }
         else
         {
            _loc7_[0] = _loc9_.btlTianFu;
         }
         var _loc8_:Array = [-1,-1];
         _loc9_ = param1.message.players[1];
         if(_loc9_.useFuLu is Array)
         {
            _loc8_[1] = _loc9_.useFuLu[0];
         }
         else
         {
            _loc8_[1] = _loc9_.useFuLu;
         }
         if(_loc9_.btlTianFu is Array)
         {
            _loc8_[0] = _loc9_.btlTianFu[0];
         }
         else
         {
            _loc8_[0] = _loc9_.btlTianFu;
         }
         createFightUseFUIcon(_loc7_,_loc8_);
      }
      
      public function createFightWinView(param1:Array, param2:String) : void
      {
         var _loc8_:int = 0;
         var _loc5_:Number = NaN;
         var _loc4_:Shape = null;
         var _loc6_:int = 0;
         var _loc7_:Sprite = new Sprite();
         addChild(_loc7_);
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            if(param1[_loc6_] == "")
            {
               _loc4_ = f.getTextureDisplay("icon_same") as Shape;
            }
            else if(param1[_loc6_] == param2)
            {
               _loc4_ = f.getTextureDisplay("icon_succ") as Shape;
            }
            else
            {
               _loc4_ = f.getTextureDisplay("icon_fail") as Shape;
            }
            _loc7_.addChild(_loc4_);
            _loc4_.x = _loc3_;
            _loc3_ += 50;
            _shapes.push(_loc4_);
            _loc6_++;
         }
         _loc7_.x = 940 / 2 - _loc7_.width / 2;
         _loc7_.y = 96;
      }
      
      public function createFightUseFUIcon(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:PropBody = null;
         var _loc5_:ItemVo = null;
         _loc4_ = null;
         _loc5_ = null;
         var _loc6_:HBox = new HBox();
         addChild(_loc6_);
         _loc6_.x = 24;
         _loc6_.y = 80;
         var _loc8_:HBox = new HBox();
         addChild(_loc8_);
         _loc8_.x = 920;
         _loc8_.y = 80;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc3_ = int(param1[_loc7_]);
            if(_loc3_ > 0)
            {
               _loc4_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc3_,1);
               _loc4_.addPropByItemVo(_loc5_);
               _loc4_.addEventListener("mouseOver",onPropBodyOver);
               _loc4_.scaleX = _loc4_.scaleY = 0.5;
               _loc6_.addChild(_loc4_);
            }
            _loc7_++;
         }
         param2 = param2.reverse();
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc3_ = int(param2[_loc7_]);
            if(_loc3_ > 0)
            {
               _loc4_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc3_,1);
               _loc4_.addPropByItemVo(_loc5_);
               _loc4_.addEventListener("mouseOver",onPropBodyOver);
               _loc4_.scaleX = _loc4_.scaleY = 0.5;
               _loc8_.addChild(_loc4_);
            }
            _loc7_++;
         }
         _loc8_.draw();
         _loc8_.x -= _loc8_.width;
      }
      
      public function showKuanBao() : void
      {
         this.eff_kuanbaoAr = f.buildArmature("eff_kuanbao");
         this.eff_kuanbaoAr.animation.gotoAndPlay("idle");
         addChild(this.eff_kuanbaoAr.display as Sprite);
         this.eff_kuanbaoAr.display.x = 400;
         this.eff_kuanbaoAr.display.y = -18;
      }
      
      protected function onClickPutDown(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var c:WButton = event.target as WButton;
         var pc1:Pcard = c.data;
         var self:PetBrawlUI = this;
         PetBrawlManager.getIns().delPetPvpCard(pc1.pIndex,function(param1:*):void
         {
            var _loc2_:Pcard = null;
            if(param1.code == 200)
            {
               pc1.destroy();
               if(self._putDownHbox.numChildren > 0)
               {
                  _loc2_ = self._putDownHbox.getChildAt(0) as Pcard;
               }
               if(_loc2_)
               {
                  self._putDownHbox.draw();
                  self._putDownHbox.x = 940 / 2;
                  self._putDownHbox.x += pc1.width / 2;
                  self._putDownHbox.x -= self._putDownHbox.width / 2;
               }
            }
         });
      }
      
      protected function one(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(_deleted)
         {
            return;
         }
         var _loc2_:Date = new Date();
         if(!_lastDate)
         {
            _lastDate = _loc2_;
         }
         var _loc4_:Number = _loc2_.time - _lastDate.time;
         _lastDate = _loc2_;
         _elapsedTime += _loc4_;
         if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
         {
            var _loc6_:int = 0;
            var _loc7_:Number = _throttleTimeArr[_loc6_] + _loc4_;
            _throttleTimeArr[_loc6_] = _loc7_;
            _throttleTimeArr[1] += _loc4_;
         }
         if(_elapsedTime < 33)
         {
            return;
         }
         _elapsedTime -= 33;
         _throttleTimeArr[0] -= 33;
         _throttleTimeArr[1] -= 33;
         if(GameFrame._throttleTime == 0)
         {
            _throttleTimeArr[0] = 0;
            _throttleTimeArr[1] = 0;
         }
         try
         {
            if(loadar)
            {
               loadar.advanceTime(0.0333);
            }
            if(wait_settleAr)
            {
               wait_settleAr.advanceTime(0.0333);
            }
            if(eff_kuanbaoAr)
            {
               eff_kuanbaoAr.advanceTime(0.0333);
            }
            if(_playArs)
            {
               _loc5_ = 0;
               while(_loc5_ < _playArs.length)
               {
                  _playArs[_loc5_].advanceTime(0.0333);
                  _loc5_++;
               }
            }
            if(this.time > 0)
            {
               _loc3_ = (this.time - getTimer()) / 1000;
               if(this._timeMc)
               {
                  this._timeMc.txt_time.text = _loc3_;
               }
            }
         }
         catch(error:Error)
         {
         }
         while(_throttleTimeArr[0] >= 200)
         {
            var _loc8_:* = 0;
            var _loc9_:* = _throttleTimeArr[_loc8_] - 200;
            _throttleTimeArr[_loc8_] = _loc9_;
            if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
            {
               ManResourceManager.getIns().stack.advanceTime();
            }
         }
         while(_throttleTimeArr[1] >= 2000)
         {
            _loc9_ = 1;
            _loc8_ = _throttleTimeArr[_loc9_] - 2000;
            _throttleTimeArr[_loc9_] = _loc8_;
            if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
            {
               if(PetBrawlManager.getIns().getSsendLoadingEndInter() > 0)
               {
                  PetBrawlManager.getIns().sendLoadingEndInter();
               }
            }
         }
      }
      
      public function showRole(param1:Array) : void
      {
         var _loc10_:int = 0;
         var _loc12_:Armature = null;
         var _loc17_:* = undefined;
         var _loc13_:TextField = null;
         var _loc18_:* = 0;
         var _loc4_:TextField = null;
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc14_:PropBody = null;
         var _loc21_:TextField = null;
         var _loc3_:Array = null;
         var _loc5_:ItemVo = null;
         var _loc16_:HBox = null;
         var _loc2_:Array = null;
         var _loc20_:Array = null;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:Pcard = null;
         var _loc15_:TextField = null;
         var _loc19_:TextField = null;
         _loc10_ = 0;
         while(_loc10_ < param1.length)
         {
            _loc12_ = f.buildArmature("roleinfo");
            _loc17_ = _loc12_.display;
            addChild(_loc17_);
            _ars.push(_loc12_);
            if(_loc10_ == 0)
            {
               _loc13_ = createText(18,11812877,TextManager.fonts[TextManager.fontName],"left",214,21);
            }
            else if(_loc10_ == 1)
            {
               _loc13_ = createText(18,11812877,TextManager.fonts[TextManager.fontName],"left",652,21);
            }
            _loc18_ = 16776960;
            if(Number(param1[_loc10_].playerId) != UserModelManager.getIns().getCurretPlayerInfo().uid)
            {
               _loc18_ = 16777215;
               _loc13_.text = "敌方灵宠";
            }
            else
            {
               _loc13_.text = "我方灵宠";
            }
            _loc13_.filters = [new GlowFilter(16773349,1,2,2,4)];
            _loc13_.cacheAsBitmap = true;
            addChild(_loc13_);
            if(_loc10_ == 0)
            {
               _loc13_ = createText(16,_loc18_,TextManager.fonts[TextManager.fontName],"left",14,90);
            }
            else if(_loc10_ == 1)
            {
               _loc13_ = createText(16,_loc18_,TextManager.fonts[TextManager.fontName],"right",920,90);
            }
            _loc13_.filters = [new GlowFilter(15436,1,2,2,4)];
            _loc13_.cacheAsBitmap = true;
            _loc13_.text = Unify.getSimpleString(param1[_loc10_].name,6,"...",false);
            addChild(_loc13_);
            _loc17_.x = 49;
            _loc17_.y = 46;
            createHead(ManModelManager.getIns().getManById(param1[_loc10_].charId).resourceId,_loc12_.getBone("head"));
            if(_loc10_ == 0)
            {
               _loc4_ = createText(14,16777215,TextManager.fonts[TextManager.fontName],"center",18,64);
            }
            else if(_loc10_ == 1)
            {
               _loc4_ = createText(14,16777215,TextManager.fonts[TextManager.fontName],"center",910,64);
            }
            _loc4_.text = param1[_loc10_].level || "199";
            addChild(_loc4_);
            _loc9_ = 10;
            _loc7_ = 118;
            _loc14_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
            _loc14_.x = _loc9_;
            _loc14_.y = _loc7_;
            addChild(_loc14_);
            _loc21_ = createText(16,14995392,null,"left",0,0);
            _loc21_.text = "天赋";
            _loc21_.x = _loc14_.width / 2 - _loc21_.width / 2;
            _loc21_.y = _loc14_.height / 2 - _loc21_.height / 2;
            _loc14_.addChild(_loc21_);
            _loc3_ = param1[_loc10_].btlTianFu || [];
            if(_loc3_.length > 0 && _loc3_[0] > 0)
            {
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc3_[0],1);
               _loc14_.addPropByItemVo(_loc5_);
               _loc14_.addEventListener("mouseOver",onPropBodyOver);
            }
            _loc16_ = new HBox(this);
            _loc16_.spacing = 14;
            _loc2_ = param1[_loc10_].btlCards;
            _loc20_ = param1[_loc10_].btlPets;
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc11_ = int(_loc2_[_loc8_]);
               _loc6_ = new Pcard(_loc11_);
               _loc6_.createIconView(_loc20_[_loc11_].id,_loc20_[_loc11_].sex,_loc20_[_loc11_].facadeId);
               _loc15_ = createText(12,16777215,null,"left",0,0);
               _loc15_.text = _loc20_[_loc11_].level || "0";
               _loc6_.addChild(_loc15_);
               _loc15_.x = -19 - _loc15_.width / 2;
               _loc15_.y = 20 - _loc15_.height / 2;
               _loc19_ = createText(16,16777215,null,"left",0,0);
               _loc19_.filters = [new GlowFilter(0,1,2,2,4)];
               _loc19_.text = "" + _loc20_[_loc11_].fightPower;
               _loc6_.addChild(_loc19_);
               _loc19_.x = -_loc19_.width / 2;
               _loc19_.y = 30;
               _loc16_.addChild(_loc6_);
               if(_loc10_ == 1)
               {
                  _loc6_.scaleX = -1;
                  _loc15_.scaleX = -1;
                  _loc19_.scaleX = -1;
                  _loc15_.x += _loc15_.width;
                  _loc19_.x += _loc19_.width;
               }
               _loc8_++;
            }
            _loc16_.x = 172;
            _loc16_.y = 84;
            if(_loc10_ == 1)
            {
               _loc17_.x = 890;
               _loc17_.y = 46;
               _loc17_.scaleX = -1;
               _loc16_.x = 606;
               _loc14_.x = 865;
            }
            _loc10_++;
         }
      }
      
      private function createHead(param1:int, param2:Bone) : void
      {
         var resourceId:int = param1;
         var b:Bone = param2;
         var rvo:ResourceVO = ResourceManager.getIns().getResourceByID(resourceId);
         var url:String = rvo.getIcon1Url();
         var self:PetBrawlUI = this;
         AssetManager.getIns().loadAsset(url,"pic",function(... rest):void
         {
            if(self._deleted)
            {
               return;
            }
            var _loc2_:AssetItem = rest[0];
            b.display = new Bitmap(_loc2_.bitmap.bitmapData);
            b.display.x = -b.display.width / 2;
            b.display.y = -b.display.height / 2;
         });
      }
      
      private function createText(param1:int, param2:Number, param3:String, param4:String, param5:int, param6:int) : TextField
      {
         if(!param3)
         {
            param3 = TextManager.fonts[TextManager.fontName];
         }
         var _loc7_:TextField = new TextField();
         _loc7_.embedFonts = true;
         var _loc8_:TextFormat = new TextFormat(param3,param1,param2);
         _loc7_.defaultTextFormat = _loc8_;
         _loc7_.autoSize = param4;
         _loc7_.selectable = false;
         _loc7_.mouseEnabled = false;
         _loc7_.x = param5;
         _loc7_.y = param6;
         return _loc7_;
      }
      
      public function showPet(param1:Array, param2:Array, param3:Array) : void
      {
         var _loc8_:int = 0;
         var _loc7_:Object = null;
         var _loc4_:Pcard = null;
         var _loc5_:TextField = null;
         this.on = param3;
         this.off = param2;
         this.all = param1;
         if(param2.length < 3)
         {
            param2.push(-1);
         }
         var _loc6_:Array = param2.concat(param3);
         SimpleTextLog.getIns().log2("showPet",_loc6_);
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            if(_loc6_[_loc8_] != -1)
            {
               _loc7_ = param1[_loc6_[_loc8_]];
               _loc4_ = new Pcard(_loc6_[_loc8_]);
               _loc5_ = createText(16,16775118,null,"left",0,0);
               _loc5_.filters = [new GlowFilter(0,1,2,2,4)];
               _loc5_.text = "战力:" + param1[_loc6_[_loc8_]].fightPower;
               _loc4_.createIdleView(_loc7_.id,_loc7_.sex,_loc7_.facadeId,_loc5_,f.getTextureDisplay("card") as DisplayObject,f.getTextureDisplay("diquan"));
               _loc4_.x = 510 + param2.indexOf(_loc6_[_loc8_]) * 120;
               _loc4_.y = 437;
               addChild(_loc4_);
               _loc4_.mouseEnabled = false;
               _loc4_.addEventListener("clickPet",this.onClickTakeOnOffPet);
               if(param3.indexOf(_loc6_[_loc8_]) > -1)
               {
                  _loc4_.x = 630;
                  _loc4_.y = 225;
               }
               this.cs[_loc6_[_loc8_]] = _loc4_;
            }
            _loc8_++;
         }
      }
      
      protected function onClickTakeOnOffPet(param1:Event) : void
      {
         var c2:Pcard;
         var event:Event = param1;
         var c:Pcard = event.currentTarget as Pcard;
         var offid:int = off.indexOf(c.pIndex);
         var onid:int = on.indexOf(c.pIndex);
         var self:PetBrawlUI = this;
         PetBrawlManager.getIns().setPetOnOff(c.pIndex,false,function(param1:Object):void
         {
            var _loc2_:int = 0;
            var _loc4_:int = 0;
            var _loc3_:int = 0;
            if(param1.code == 200)
            {
               if(offid > -1)
               {
                  _loc2_ = -1;
                  if(self.on.length > 0)
                  {
                     _loc2_ = int(self.on[0]);
                  }
                  self.on[0] = c.pIndex;
                  _loc4_ = self.off.indexOf(-1);
                  self.off[_loc4_] = _loc2_;
                  self.off[offid] = -1;
                  c.x = 630;
                  c.y = 225;
                  c.alpha = 0;
                  TweenMax.to(c,0.4,{
                     "alpha":1,
                     "ease":Quad.easeOut
                  });
                  c2 = cs[_loc2_];
                  if(c2)
                  {
                     c2.x = 510 + _loc4_ * 120;
                     c2.y = 437;
                     c2.alpha = 0;
                     TweenMax.to(c2,0.4,{
                        "alpha":1,
                        "ease":Quad.easeOut
                     });
                  }
               }
               else if(onid > -1)
               {
                  _loc3_ = self.off.indexOf(-1);
                  self.off[_loc3_] = c.pIndex;
                  self.on[0] = -1;
                  c.x = 510 + _loc3_ * 120;
                  c.y = 437;
                  c.alpha = 0;
                  TweenMax.to(c,0.4,{
                     "alpha":1,
                     "ease":Quad.easeOut
                  });
               }
            }
         });
         SimpleTextLog.getIns().log2("off=",off,"on=",on);
      }
      
      public function showWaitCountDown(param1:Number) : void
      {
         this.time = getTimer() + param1 * 1000;
         var _loc2_:Class = AssetManager.getIns().getClass("petpk","asset_countdown");
         _timeMc = new _loc2_();
         _timeMc.cacheAsBitmap = true;
         _timeMc.mouseChildren = _timeMc.mouseEnabled = false;
         addChild(_timeMc);
         _timeMc.x = 940 / 2;
         _timeMc.y = _timeMc.height / 2;
         this._timeMc.txt_time.text = param1 + "";
      }
      
      public function showLoading() : void
      {
         loadar = f.buildArmature("ready_loading");
         if(loadar)
         {
            loadar.display.x = 940 / 2;
            loadar.display.y = 200;
            this.addChild(loadar.display as Sprite);
            loadar.animation.gotoAndPlay("idle");
         }
      }
      
      public function showFuluItems(param1:Array) : void
      {
         var _loc9_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         _props = new Vector.<PropBody>();
         var _loc5_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc5_.push({
               "id":param1[_loc9_],
               "count":1
            });
            _loc9_++;
         }
         var _loc8_:Number = 170;
         var _loc7_:Number = 206;
         _loc2_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         _loc2_.addEventListener("mouseOver",onPropBodyOver);
         _loc2_.addEventListener("click",onPropBody0Click);
         _loc2_.x = _loc8_;
         _loc2_.y = _loc7_;
         addChild(_loc2_);
         _loc2_.visible = false;
         _props.push(_loc2_);
         _loc8_ = 108;
         _loc7_ = 366;
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc2_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
            _loc4_ = new ItemVo();
            _loc3_ = _loc5_[_loc6_];
            if(_loc3_)
            {
               _loc4_.setItemIdNum(_loc3_.id,_loc3_.count);
               _loc2_.addPropByItemVo(_loc4_);
               _loc2_.addEventListener("mouseOver",onPropBodyOver);
               _loc2_.addEventListener("click",onPropBodyClick);
            }
            _loc2_.x = _loc8_;
            _loc2_.y = _loc7_;
            _loc8_ += 74;
            if((_loc6_ + 1) % 3 == 0)
            {
               _loc8_ = 108;
               _loc7_ += 64;
            }
            addChild(_loc2_);
            _props.push(_loc2_);
            _loc6_++;
         }
      }
      
      protected function onPropBodyOver(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"");
      }
      
      protected function onPropBodyClick(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var propBody:PropBody = event.currentTarget as PropBody;
         var p1:PropBody = this._props[0];
         SimpleTextLog.getIns().log2("上阵符箓",propBody.prop.itemVo.id);
         PetBrawlManager.getIns().setPetPvpWaitFuLu(propBody.prop.itemVo.id,true,function(param1:*):void
         {
            var _loc2_:ItemVo = null;
            if(param1.code == 200)
            {
               _loc2_ = new ItemVo();
               _loc2_.setItemIdNum(propBody.prop.itemVo.id,1);
               p1.addPropByItemVo(_loc2_);
               p1.visible = true;
            }
         });
      }
      
      protected function onPropBody0Click(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var propBody:PropBody = event.currentTarget as PropBody;
         SimpleTextLog.getIns().log2("下阵符箓",propBody.prop.itemVo.id);
         PetBrawlManager.getIns().setPetPvpWaitFuLu(propBody.prop.itemVo.id,false,function(param1:*):void
         {
            if(param1.code == 200)
            {
               propBody.visible = false;
            }
         });
      }
      
      public function destroy() : void
      {
         var _loc7_:int = 0;
         var _loc3_:Pcard = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Armature = null;
         var _loc6_:int = 0;
         var _loc1_:PropBody = null;
         _deleted = true;
         removeEventListener("enterFrame",this.one);
         if(this.loadar)
         {
            this.loadar.dispose();
         }
         if(wait_settleAr)
         {
            wait_settleAr.dispose();
            wait_settleAr = null;
         }
         if(eff_kuanbaoAr)
         {
            eff_kuanbaoAr.dispose();
            eff_kuanbaoAr = null;
         }
         _loc7_ = 0;
         while(_loc7_ < this.cs.length)
         {
            _loc3_ = this.cs[_loc7_];
            if(_loc3_)
            {
               _loc3_.destroy();
            }
            _loc7_++;
         }
         this.cs.length = 0;
         _loc4_ = 0;
         while(_loc4_ < _shapes.length)
         {
            _shapes[_loc4_].graphics.clear();
            _loc4_++;
         }
         _shapes.length = 0;
         _loc5_ = 0;
         while(_loc5_ < _ars.length)
         {
            _ars[_loc5_].dispose();
            _loc5_++;
         }
         _ars.length = 0;
         if(_playArs)
         {
            while(_playArs.length > 0)
            {
               _loc2_ = _playArs.shift();
               _loc2_.dispose();
            }
            _playArs = null;
         }
         if(this._props)
         {
            _loc6_ = 0;
            while(_loc6_ < this._props.length)
            {
               _loc1_ = this._props[_loc6_];
               _loc1_.removeEventListener("mouseOver",onPropBodyOver);
               _loc1_.removeEventListener("click",onPropBody0Click);
               _loc1_.removeEventListener("click",onPropBodyClick);
               _loc1_.dispose();
               _loc6_++;
            }
            this._props.length = 0;
         }
         if(this.parent && this.parent.contains(this))
         {
            this.removeChildren();
            this.parent.removeChild(this);
         }
      }
      
      public function showWaitResult() : void
      {
         wait_settleAr = f.buildArmature("wait_settle");
         wait_settleAr.animation.gotoAndPlay("idle");
         addChild(wait_settleAr.display as Sprite);
         wait_settleAr.display.x = 940 / 2;
         wait_settleAr.display.y = 200;
      }
      
      public function showSettle(param1:Object, param2:Object) : void
      {
         var _loc10_:TextField = null;
         var _loc5_:int = 0;
         var _loc4_:Armature = f.buildArmature("settle_res");
         addChild(_loc4_.display as Sprite);
         _loc4_.getBone("shenb").childArmature.animation.gotoAndPlay(param1.winType + "");
         _loc4_.getBone("shenb").childArmature.advanceTime(0.033);
         var _loc8_:int = int(param1.addPetBtlM || 0);
         var _loc7_:TextField = createText(16,16750848,null,"left",433,543);
         _loc7_.text = param1.reportId;
         _loc7_.x -= _loc7_.textWidth / 2;
         addChild(_loc7_);
         var _loc3_:WButton = new WButton([f.getTextureDisplay("btn_fz1"),f.getTextureDisplay("btn_fz2"),f.getTextureDisplay("btn_fz3")]);
         _loc3_.x = 592;
         _loc3_.y = 553;
         addChild(_loc3_);
         _loc3_.data = _loc7_.text;
         _loc3_.addEventListener("click",onBtnCopyCode);
         var _loc9_:WButton = new WButton([f.getTextureDisplay("btn_fhdt1"),f.getTextureDisplay("btn_fhdt2"),f.getTextureDisplay("btn_fhdt3")]);
         _loc9_.x = 470;
         _loc9_.y = 494;
         addChild(_loc9_);
         _loc9_.addEventListener("click",onbtn_fhdtClick);
         if(param1.hasOwnProperty("failProtect") && param1.winType == 0)
         {
            if(param1.failProtect > 0 && param1.addScore == 0)
            {
               _loc10_ = createText(16,16777215,null,"left",0,390);
               this.addChild(_loc10_);
               _loc5_ = param1.failProtect - 1;
               _loc10_.text = Unify.tip(1201,_loc5_);
               _loc10_.x = 940 / 2 - _loc10_.width / 2;
               _loc10_.y -= _loc10_.height + 4;
            }
         }
         var _loc6_:TextField = createText(20,16777215,null,"left",0,390);
         addChild(_loc6_);
         if(param1.addPetBtlM >= 0)
         {
            _loc6_.text = "乱斗币+" + param1.addPetBtlM;
         }
         _loc6_.x = 940 / 2 - _loc6_.width / 2;
         var _loc11_:TextField = createText(24,16777164,null,"left",0,423);
         addChild(_loc11_);
         if(param1.addScore >= 0)
         {
            _loc11_.text = "积分+" + param1.addScore;
         }
         else
         {
            _loc11_.text = "积分" + param1.addScore;
         }
         _loc11_.x = 940 / 2 - _loc11_.width / 2;
         if(param1.winType == 0 || param1.winType == 1)
         {
            if(param1.winType == 1)
            {
               _loc4_.getBone("mc_up_down0").childArmature.animation.gotoAndPlay("1");
               _loc4_.getBone("mc_up_down1").childArmature.animation.gotoAndPlay("0");
            }
            else
            {
               _loc4_.getBone("mc_up_down0").childArmature.animation.gotoAndPlay("0");
               _loc4_.getBone("mc_up_down1").childArmature.animation.gotoAndPlay("1");
            }
            _loc4_.getBone("mc_up_down0").childArmature.advanceTime(0.033);
            _loc4_.getBone("mc_up_down1").childArmature.advanceTime(0.033);
         }
         else
         {
            _loc4_.getBone("mc_up_down0").visible = false;
            _loc4_.getBone("mc_up_down1").visible = false;
         }
         createDes(param2[0]);
         createDes(param2[1],1);
      }
      
      private function createDes(param1:Object, param2:int = 0) : void
      {
         var _loc6_:String = null;
         var _loc14_:ImageLoader = null;
         var _loc15_:* = null;
         var _loc8_:RoleIconVo = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(param1.charId),"RoleIcon") as RoleIconVo;
         if(_loc8_)
         {
            _loc6_ = AssetsURL.getIconUrl("role/" + _loc8_.pvpRole);
            _loc14_ = new ImageLoader(_loc6_);
            this.addChild(_loc14_);
            _loc14_.x = 41;
            _loc14_.y = 116;
            if(param2 == 1)
            {
               _loc14_.x = 578;
               _loc14_.scaleX = -1;
               _loc14_.x += 320;
            }
         }
         var _loc9_:int = 132;
         if(param2 == 1)
         {
            _loc9_ = 664;
         }
         var _loc3_:TextField = TextManager.createTextField(_loc9_,418,145,27,"center",20,16724736);
         _loc9_ = 116;
         _loc3_.text = Unify.getSimpleString(param1.name);
         _loc9_ = 118;
         if(param2 == 1)
         {
            _loc9_ = 653;
         }
         var _loc10_:TextField = TextManager.createTextMultiline(_loc9_,447,250,150,18);
         _loc10_.text = "";
         var _loc5_:* = 0;
         param1.petPvpSeason.win ||= 0;
         param1.petPvpSeason.fail ||= 0;
         _loc5_ = param1.petPvpSeason.win + param1.petPvpSeason.fail;
         if(_loc5_ > 0)
         {
            _loc5_ = Math.floor(param1.petPvpSeason.win / _loc5_ * 100);
         }
         var _loc11_:Number = 0;
         var _loc12_:Boolean = param1.petPvpSeason.winMax || 0;
         var _loc4_:* = param1.petPvpSeason.score || 0;
         _loc4_ = _loc4_ - param1.addScore;
         _loc11_ = Number(param1.fightPower);
         if(param2 == 1)
         {
            param1.petPvpSeason.total ||= 1;
         }
         var _loc7_:String = "场次：" + (param1.petPvpSeason.total || 0);
         _loc10_.appendText(_loc7_ + "\n");
         _loc10_.appendText("胜率：" + _loc5_ + "%\n");
         _loc10_.appendText("连胜：" + _loc12_ + "\n");
         _loc10_.appendText("积分：" + _loc4_ + "\n");
         var _loc13_:TextField = createText(18,16777164,null,"left",param2 == 0 ? 225 : 754,521);
         if(param1.addScore > 0)
         {
            _loc13_.text = "+" + param1.addScore + "";
         }
         else
         {
            _loc13_.text = param1.addScore + "";
         }
         this.addChild(_loc13_);
         _loc13_.filters = [new GlowFilter(0,1,2,2,4)];
         if(param1.addScore == 0)
         {
            _loc13_.visible = false;
         }
         this.addChild(_loc10_);
         this.addChild(_loc3_);
         _loc8_ = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(param1.charId),"RoleIcon") as RoleIconVo;
         if(_loc8_)
         {
            _loc6_ = AssetsURL.getIconUrl("role/" + _loc8_.pvpRole);
            _loc14_ = new ImageLoader(_loc6_);
            this.addChild(_loc14_);
            this.addChild(_loc14_);
            _loc14_.x = 41;
            _loc14_.y = 116;
            if(param2 == 1)
            {
               _loc14_.x = 578;
               _loc14_.scaleX = -1;
               _loc14_.x += 320;
            }
         }
      }
      
      protected function onBtnCopyCode(param1:MouseEvent) : void
      {
         System.setClipboard(param1.currentTarget.data);
         CreateComponent.createAutoWarnBar("复制成功!");
      }
      
      protected function onbtn_fhdtClick(param1:MouseEvent) : void
      {
         PetBrawlManager.getIns().exit(18);
      }
      
      public function showVideoSettle(param1:Object, param2:Array) : void
      {
         var _loc3_:Armature = f.buildArmature("settle_res");
         addChild(_loc3_.display as Sprite);
         _loc3_.getBone("shenb").childArmature.animation.gotoAndPlay(param1.winType + "");
         _loc3_.getBone("shenb").childArmature.advanceTime(0.033);
         var _loc4_:WButton = new WButton([f.getTextureDisplay("btn_fhdt1"),f.getTextureDisplay("btn_fhdt2"),f.getTextureDisplay("btn_fhdt3")]);
         _loc4_.x = 470;
         _loc4_.y = 494;
         addChild(_loc4_);
         _loc4_.addEventListener("click",onbtn_fhdtClick);
         _loc3_.getBone("mc_up_down0").visible = false;
         _loc3_.getBone("mc_up_down1").visible = false;
         _loc3_.getBone("mc_video_back").visible = false;
         createDes2(param2[0]);
         createDes2(param2[1],1);
      }
      
      private function createDes2(param1:Object, param2:int = 0) : void
      {
         var _loc8_:String = null;
         var _loc7_:ImageLoader = null;
         var _loc6_:* = null;
         var _loc11_:RoleIconVo = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(param1.charId),"RoleIcon") as RoleIconVo;
         if(_loc11_)
         {
            _loc8_ = AssetsURL.getIconUrl("role/" + _loc11_.pvpRole);
            _loc7_ = new ImageLoader(_loc8_);
            this.addChild(_loc7_);
            _loc7_.x = 41;
            _loc7_.y = 116;
            if(param2 == 1)
            {
               _loc7_.x = 578;
               _loc7_.scaleX = -1;
               _loc7_.x += 320;
            }
         }
         var _loc10_:int = 132;
         if(param2 == 1)
         {
            _loc10_ = 664;
         }
         var _loc3_:TextField = TextManager.createTextField(_loc10_,418,145,27,"center",20,16724736);
         _loc10_ = 116;
         _loc3_.text = Unify.getSimpleString(param1.name);
         _loc10_ = 118;
         if(param2 == 1)
         {
            _loc10_ = 653;
         }
         var _loc4_:TextField = TextManager.createTextMultiline(_loc10_,447,250,150,18);
         _loc4_.text = "";
         var _loc5_:Number = 0;
         _loc5_ = Number(param1.fightPower);
         if(!param1.petPvpSeason)
         {
            param1.petPvpSeason = {};
         }
         var _loc9_:String = "场次：" + (param1.petPvpSeason.total || 0);
         _loc4_.appendText(_loc9_ + "\n");
         this.addChild(_loc4_);
         this.addChild(_loc3_);
         _loc11_ = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(param1.charId),"RoleIcon") as RoleIconVo;
         if(_loc11_)
         {
            _loc8_ = AssetsURL.getIconUrl("role/" + _loc11_.pvpRole);
            _loc7_ = new ImageLoader(_loc8_);
            this.addChild(_loc7_);
            this.addChild(_loc7_);
            _loc7_.x = 41;
            _loc7_.y = 116;
            if(param2 == 1)
            {
               _loc7_.x = 578;
               _loc7_.scaleX = -1;
               _loc7_.x += 320;
            }
         }
      }
      
      public function addArmature(param1:Armature, param2:Number, param3:Number) : void
      {
         if(!_playArs)
         {
            _playArs = new Vector.<Armature>();
         }
         _playArs.push(param1);
         param1.display.x = param2;
         param1.display.y = param3;
         this.addChild(param1.display as Sprite);
      }
      
      public function showStateEfect(param1:int) : void
      {
         if(!_playArs)
         {
            _playArs = new Vector.<Armature>();
         }
         var _loc2_:String = "stage_win_effect";
         if(param1 == 0)
         {
            _loc2_ = "stage_same_effect";
         }
         else if(param1 == 2)
         {
            _loc2_ = "stage_lose_effect";
         }
         var _loc3_:Armature = f.buildArmature(_loc2_);
         _loc3_.animation.gotoAndPlay("idle");
         _loc3_.display.x = 940 / 2;
         _loc3_.display.y = 590 / 2;
         this.addChild(_loc3_.display as Sprite);
         _playArs.push(_loc3_);
      }
      
      public function showFuluUseMaxNum(param1:int) : void
      {
         var _loc2_:TextField = createText(16,7221010,null,"left",119,493);
         _loc2_.text = "剩余宝符使用次数：" + param1;
         addChild(_loc2_);
      }
   }
}

