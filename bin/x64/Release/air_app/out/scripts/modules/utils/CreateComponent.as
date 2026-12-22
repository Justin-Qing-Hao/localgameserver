package modules.utils
{
   import modules.abc.RoleHeadView;
   import flash.geom.Point;
   import com.greensock.TweenMax;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.SecondPasswordManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import org.moon.AutoWarnBar;
   import org.moon.ListBar;
   import org.moon.ScrollBar;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McPassword;
   import org.moon.sun.McScrollTextBar;
   import org.moon.sun.McTabBar;
   import org.moon.utils.Scale9Image;
   
   public class CreateComponent
   {
      public static function createTwoHead(param1:DisplayObjectContainer, param2:Function, param3:Point = null, param4:Point = null) : void
      {
         if(param3 == null && param4 == null)
         {
            param3 = new Point(10,200);
            param4 = new Point(10,315);
         }
         var _loc5_:RoleHeadView = new RoleHeadView(param3,param4);
         _loc5_.newAddEventListener("change",param2);
         _loc5_.selectIndex = 0;
         param1.addChild(_loc5_);
      }
      
      public static var autoWarnBar:AutoWarnBar;
      
      public static var loadAni:IconLoad;
      
      public static var autoWarnBars:Array = [];
      
      public static var moduleTopLayer:Sprite = new Sprite();
      
      public function CreateComponent()
      {
         super();
      }
      
      public static function createWarnBar(param1:String = "有事说事", param2:int = -1, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false, param6:Function = null) : WarnBar
      {
         var bar:WarnBar;
         var proxy:RequestProxy;
         var str:String = param1;
         var id:int = param2;
         var isShowTips:Boolean = param3;
         var isFight:Boolean = param4;
         var isShowTick:Boolean = param5;
         var secPassFail:Function = param6;
         if(id > 0)
         {
            str = ItemVoManager.getIns().getTipsContentById(id);
         }
         bar = new WarnBar();
         if(str.split("<font color=").length >= 2)
         {
            bar.label = str;
         }
         else
         {
            bar.label = TipsManager.common(str);
         }
         bar.isShowTips = isShowTips;
         bar.isShowTick = isShowTick;
         if(isFight)
         {
            bar.renderComplete = (function():*
            {
               var complete:Function;
               return complete = function():void
               {
                  bar.setSureSkin(MaterialManager.getIns().getMovieClip("warn_button_fight"));
               };
            })();
         }
         moduleTopLayer.addChild(bar);
         if(SecondPasswordManager.getIns().isNeedInputPassword)
         {
            if(str.indexOf("点券") > 0)
            {
               bar.removeFromParent();
               proxy = new RequestProxy();
               proxy.sendMessage("scene.userHandler.canUseTicket",(function():*
               {
                  var succeed:Function;
                  return succeed = function(param1:Object):void
                  {
                     moduleTopLayer.addChild(bar);
                  };
               })(),null,(function():*
               {
                  var fail:Function;
                  return fail = function(param1:Object):void
                  {
                  };
               })(),function(param1:Object = null):void
               {
                  if(param1 && (param1.code != 200 || param1.error))
                  {
                     secPassFail && secPassFail();
                  }
                  else if(!param1)
                  {
                     secPassFail && secPassFail();
                  }
               });
            }
         }
         return bar;
      }
      
      public static function closeAutoWarnBar() : void
      {
         var _loc2_:AutoWarnBar = null;
         var _loc3_:int = 0;
         var _loc1_:DisplayObject = null;
         if(autoWarnBar)
         {
            autoWarnBar.removeFromParent(true);
            autoWarnBar = null;
         }
         while(autoWarnBars.length > 0)
         {
            _loc2_ = autoWarnBars.shift();
            _loc2_.removeFromParent(true);
         }
         _loc3_ = 0;
         while(_loc3_ < moduleTopLayer.numChildren)
         {
            _loc1_ = moduleTopLayer.getChildAt(_loc3_);
            if(_loc1_ as WarnBar)
            {
               moduleTopLayer.removeChild(_loc1_);
            }
            _loc3_++;
         }
      }
      
      public static function createAutoWarnBar(param1:String = "有事说事", param2:int = 3, param3:int = -1, param4:Boolean = false, param5:int = 0) : void
      {
         var viewer:AutoWarnBar;
         var len:int;
         var i:int;
         var v:AutoWarnBar;
         var str:String = param1;
         var time:int = param2;
         var id:int = param3;
         var isHasBg:Boolean = param4;
         var oy:int = param5;
         if(autoWarnBars.length > 10)
         {
            return;
         }
         if(id > 0)
         {
            str = ItemVoManager.getIns().getTipsContentById(id);
         }
         else
         {
            str = str == null ? "服务器繁忙请稍候再试（如多次出现请刷新游戏）" : str;
         }
         if(str != null)
         {
            if(str.indexOf("斗宠擂台缺少赛程") >= 0)
            {
               return;
            }
         }
         viewer = new AutoWarnBar();
         if(str.split("<font color=").length >= 2)
         {
            viewer.label = str;
         }
         else
         {
            viewer.label = TipsManager.common(str);
         }
         viewer.start(time);
         if(isHasBg)
         {
            viewer.addScreenWall();
         }
         viewer.y += oy;
         moduleTopLayer.addChild(viewer);
         if(time == -1)
         {
            autoWarnBar = viewer;
            return;
         }
         autoWarnBars.push(viewer);
         len = autoWarnBars.length - 1;
         i = len;
         while(i >= 0)
         {
            v = autoWarnBars[i];
            v.y = oy - v.height * (len - i);
            i = i - 1;
         }
         setTimeout(function():void
         {
            var _loc1_:AutoWarnBar = autoWarnBars.shift();
            if(_loc1_)
            {
               _loc1_.start(time - 2);
            }
         },1500);
      }
      
      public static function createPassword(param1:String) : McPassword
      {
         var _loc2_:McPassword = new McPassword(param1);
         moduleTopLayer.addChild(_loc2_);
         return _loc2_;
      }
      
      public static function createTopAutoWarnBar(param1:String = "有事说事", param2:int = 3, param3:int = -1, param4:Boolean = false, param5:int = 0) : DisplayObject
      {
         var _loc6_:String = param1;
         if(param3 > 0)
         {
            _loc6_ = ItemVoManager.getIns().getTipsContentById(param3);
         }
         else if(_loc6_ == null)
         {
            _loc6_ = "服务器繁忙请稍候再试（如多次出现请刷新游戏）";
         }
         if(_loc6_ != null)
         {
            if(_loc6_.indexOf("斗宠擂台缺少赛程") >= 0)
            {
               return null;
            }
         }
         createAutoWarnBar(param1,param2,param3,param4,param5);
         return moduleTopLayer.getChildAt(moduleTopLayer.numChildren - 1);
      }
      
      public static function createMask(param1:int = 3) : void
      {
         closeAutoWarnBar();
         autoWarnBar = new AutoWarnBar();
         autoWarnBar.start(param1);
         autoWarnBar.addScreenWall();
         moduleTopLayer.addChild(autoWarnBar);
         autoWarnBar.hideTextBg();
      }
      
      public static function displayObjectGrey(param1:DisplayObject) : void
      {
         var _loc2_:Array = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
         var _loc3_:ColorMatrixFilter = new ColorMatrixFilter(_loc2_);
         param1.filters = [_loc3_];
      }
      
      public static function createSimpleNpcDialog(param1:String, param2:Function, param3:int) : MovieClip
      {
         var d:TextFormat;
         var bd:BitmapData;
         var b:Bitmap;
         var content:String = param1;
         var okFunc:Function = param2;
         var mcbtnFrame:int = param3;
         var ca:Class = AssetManager.getIns().getClass("ui","mc_npcdialog");
         var mc:MovieClip = new ca();
         var t:TextField = new TextField();
         t.embedFonts = true;
         d = mc.txt_message.defaultTextFormat;
         t.defaultTextFormat = d;
         mc.txt_message.visible = false;
         t.x = mc.txt_message.x;
         t.y = mc.txt_message.y;
         t.width = mc.txt_message.width;
         t.height = mc.txt_message.height;
         t.multiline = true;
         t.wordWrap = true;
         mc.addChild(t);
         t.filters = mc.txt_message.filters;
         t.selectable = false;
         t.text = content;
         mc.removeChild(mc.txt_message);
         moduleTopLayer.addChild(mc);
         mc.x = 940 / 2;
         mc.y = 590 / 2;
         mc.mcbtn.gotoAndStop(mcbtnFrame);
         mc.mcbtn.mouseEnabled = false;
         mc.btn_close.addEventListener("click",(function():*
         {
            var e:Function;
            return e = function(param1:MouseEvent):void
            {
               mc.parent.removeChild(mc);
               GameData.stage.focus = null;
            };
         })());
         mc.btn_ok.addEventListener("click",(function():*
         {
            var e:Function;
            return e = function(param1:MouseEvent):void
            {
               mc.parent.removeChild(mc);
               okFunc.call();
               GameData.stage.focus = null;
            };
         })());
         bd = new BitmapData(1,1,true,0);
         bd.setPixel32(0,0,0);
         b = new Bitmap(bd);
         b.width = b.height = 2000;
         b.x -= 1000;
         b.y -= 1000;
         mc.addChild(b);
         return mc;
      }
      
      public static function createVarText(param1:MovieClip, param2:String = "left", param3:String = "16", param4:String = "0X5F1E05") : void
      {
         var _loc5_:String = null;
         var _loc8_:int = 0;
         var _loc7_:TextField = null;
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               trace("private var " + _loc5_ + ":TextField;");
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               param3 = _loc7_.defaultTextFormat.size + "";
               param4 = "0X" + _loc7_.textColor.toString(16);
               trace(_loc5_ + "=createTextField(" + _loc7_.x + "," + _loc7_.y + "," + _loc7_.width + "," + _loc7_.height + ",\'" + param2 + "\'," + param3 + "," + param4 + ");");
            }
            _loc8_++;
         }
         var _loc6_:String = "";
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               _loc6_ += _loc5_ + ".text=";
            }
            _loc8_++;
         }
         _loc6_ += "\'8888\'";
         trace(_loc6_);
      }
      
      public static function createTwoProfession(param1:int, param2:int) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc5_:McTabBar = new McTabBar();
         var _loc7_:Array = [];
         _loc7_.push(MaterialManager.getIns().getClass("btn_profession"));
         _loc7_.push(MaterialManager.getIns().getClass("btn_profession"));
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc4_ = new _loc7_[_loc6_]();
            _loc3_ = new McButton();
            _loc4_.x = param1 + _loc6_ * (_loc4_.width + 6);
            _loc4_.y = param2;
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.tabbarIndex = 0;
         return _loc5_;
      }
      
      public static function createScroll(param1:Sprite = null, param2:int = 0, param3:int = 0, param4:int = 100, param5:int = 100, param6:TextField = null, param7:Boolean = true) : ScrollBar
      {
         var _loc8_:ScrollBar = null;
         if(param6)
         {
            _loc8_ = new McScrollTextBar();
         }
         else
         {
            _loc8_ = new ScrollBar();
         }
         _loc8_.setSkin("scroll-up-over",getBitmap("scroll-up-over",param7));
         _loc8_.setSkin("scroll-up-down",getBitmap("scroll-up-over",param7));
         _loc8_.setSkin("scroll-up-up",getBitmap("scroll-up-up",param7));
         _loc8_.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
         _loc8_.setSkin("scroll-bar-down",getScale9Image("scroll-bar-over"));
         _loc8_.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
         _loc8_.setSkin("scroll-down-over",getBitmap("scroll-down-over",param7));
         _loc8_.setSkin("scroll-down-down",getBitmap("scroll-down-over",param7));
         _loc8_.setSkin("scroll-down-up",getBitmap("scroll-down-up",param7));
         if(param6)
         {
            _loc8_.setSize(param4,param5);
            McScrollTextBar(_loc8_).scrollTextTarget = param6;
            _loc8_.x = param6.x + param6.width;
            _loc8_.y = param6.y;
         }
         else
         {
            _loc8_.setSize(param4,param5);
            _loc8_.x = param2;
            _loc8_.y = param3;
            _loc8_.scrollTarget = param1;
         }
         return _loc8_;
      }
      
      public static function getBitmap(param1:String, param2:Boolean = true) : Bitmap
      {
         var _loc5_:Class = null;
         var _loc3_:BitmapData = null;
         var _loc6_:Sprite = null;
         var _loc4_:Bitmap = null;
         if(param2 == true)
         {
            _loc5_ = AssetManager.getIns().getClass("material",param1);
            _loc3_ = new _loc5_();
            return new Bitmap(_loc3_);
         }
         _loc6_ = BasicUI.getRect(20,1);
         _loc4_ = new Bitmap(BasicUI.getBitmapData(_loc6_));
         _loc4_.alpha = 0;
         return _loc4_;
      }
      
      public static function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      public static function getFightNumber(param1:Number, param2:Number, param3:Sprite) : NumberCom
      {
         var _loc4_:NumberCom = new NumberCom();
         _loc4_.x = param1;
         _loc4_.y = param2;
         param3.addChild(_loc4_);
         _loc4_.setTextures(MaterialManager.getIns().getClass("fight_number"));
         _loc4_.intervel = -3;
         return _loc4_;
      }
      
      public static function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         var _loc3_:RoleLoad = new RoleLoad();
         param1.addChild(_loc3_);
         var _loc4_:int = Unify.getRoleIdChange(param2);
         _loc3_.setIdAndName(_loc4_,"head");
         return _loc3_;
      }
      
      public static function getPetHead(param1:DisplayObjectContainer, param2:int, param3:int = 1) : RoleLoad
      {
         var _loc4_:RoleLoad = new RoleLoad();
         param1.addChild(_loc4_);
         _loc4_.setPetId(param2,1,param3);
         return _loc4_;
      }
      
      public static function getPetHeadByResourceId(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         var _loc3_:RoleLoad = new RoleLoad();
         param1.addChild(_loc3_);
         _loc3_.addLoadByResourceId(param2);
         return _loc3_;
      }
      
      public static function getMonsterHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         var _loc3_:RoleLoad = new RoleLoad();
         param1.addChild(_loc3_);
         _loc3_.setMonsterId(param2);
         return _loc3_;
      }
      
      public static function createListBar(param1:ListBar, param2:Array, param3:Function, param4:MovieClip, param5:Number, param6:Number) : ListBar
      {
         if(param1)
         {
            param1.newRemoveEventListener("change",param3);
            param1.dispose();
            param1.removeFromParent();
            param1 = null;
         }
         if(param2.length > 0)
         {
            param1 = new ListBar();
            param1.setSkin("list-open-movieclip",param4);
            param1.data = param2;
            param1.setSize(150,24);
            param1.newAddEventListener("change",param3);
            param1.x = param5;
            param1.y = param6;
         }
         return param1;
      }
      
      public static function createMcNumberBar(param1:MovieClip) : McNumberBar
      {
         var mcNumberBar:McNumberBar;
         var txt:TextField;
         var createMcButton:*;
         var numMc:MovieClip = param1;
         if(numMc)
         {
            createMcButton = function(param1:String, param2:MovieClip):McButton
            {
               var _loc3_:McButton = new McButton();
               _loc3_.buttonmc = param2[param1];
               return _loc3_;
            };
            mcNumberBar = new McNumberBar();
            txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
            numMc.addChild(txt);
            txt.text = "1";
            mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
            mcNumberBar.addTextItem(txt);
            return mcNumberBar;
         }
         return null;
      }
      
      public static function createRedPointBtn(param1:String, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0) : McMoreButton
      {
         var name:String = param1;
         var father:DisplayObjectContainer = param2;
         var x:Number = param3;
         var y:Number = param4;
         var button:McMoreButton = new McMoreButton();
         var btnmc:MovieClip = MaterialManager.getIns().getMovieClip("redPointBtn");
         var data:Object = Unify.getServerData(name);
         if(father)
         {
            father.addChild(btnmc);
         }
         btnmc.x = x;
         btnmc.y = y;
         button.buttonmc = btnmc;
         button.addEvent();
         button.gotoBtn(data.noRed ? 0 : 1);
         button.newAddEventListener("event-down",function(param1:MoonEvent):void
         {
            var _loc2_:int = 1 - button.currentPage;
            button.currentPage = _loc2_;
            Unify.setServerData(name,{"noRed":1 - _loc2_});
            Unify.sendNotification("UPDATE_RED");
         });
         return button;
      }
      
      public static function createImageButton(param1:Array, param2:Function) : void
      {
         var urls:Array = param1;
         var callBack:Function = param2;
         var loadUrl:* = function():void
         {
            var _loc1_:String = null;
            if(urls.length > 0)
            {
               _loc1_ = AssetsURL.getIconUrl(urls.shift());
               AssetManager.getIns().loadAsset(_loc1_,"pic",onComplete);
            }
            else
            {
               callBack(button);
            }
         };
         var onComplete:* = function(... rest):void
         {
            var _loc2_:AssetItem = rest[0];
            _loc2_.bitmap.smoothing = true;
            var _loc3_:BitmapData = _loc2_.bitmap.bitmapData;
            if(num == 0)
            {
               button.setSkin("button-up",_loc3_);
            }
            else if(num == 1)
            {
               button.setSkin("button-over",_loc3_);
            }
            else if(num == 2)
            {
               button.setSkin("button-down",_loc3_);
            }
            num = num + 1;
            loadUrl();
         };
         var button:BasicButton = new BasicButton();
         var num:int = 0;
         loadUrl();
      }
      
      public static function addLoadAnimation() : void
      {
         if(!loadAni)
         {
            loadAni = new IconLoad();
            loadAni.addLoadAnimation(470,295,1.5);
         }
         GameData.stage.addChild(loadAni);
         TweenMax.killTweensOf(loadAni,true);
         TweenMax.to(loadAni,6,{"rotation":720});
      }
      
      public static function removeLoadAnimation() : void
      {
         if(loadAni)
         {
            loadAni.removeFromParent();
         }
      }
   }
}

