package modules.cbw
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Quad;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.StringUtil;
   import com.ywxgame.models.manager.CardHouseManager;
   import com.ywxgame.utils.StringFilter;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CardConfigVO;
   import models.configs.LandformConfigVo;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.proxys.CardProxy;
   import models.proxys.LandFormProxy;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.ModulesBase;
   import modules.cardHouse.model.BattleItemVo;
   import modules.cardHouse.model.CardItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class CbwEditerViewer extends ModulesBase
   {
      
      private var _cardIcons:Array = [];
      
      private var data:Object;
      
      private var _kuans:Array = [];
      
      private var _currentCardCopy:CbwCardCopy;
      
      private var pkuanbgC:Class;
      
      private var _btn_back:*;
      
      private var _btn_save:*;
      
      private var _btn_preview:SimpleButton;
      
      private var _cardItemBgs:Array;
      
      private var editData:Array;
      
      private var _landFromConfigVo:LandformConfigVo;
      
      private var _bottomTool:CbwEditerTool;
      
      private var assets:Vector.<AssetVO>;
      
      private var _ass2:AssetItem;
      
      private var tokens:Object;
      
      private var txtname:TextField;
      
      private var carditemvos:Array;
      
      private var _landcombox:Landcombox;
      
      private var olduserLayout:Object;
      
      private var _saveBackExit:Boolean;
      
      private var txtstrength:TextField;
      
      private var _saveBackReEdit:Boolean;
      
      private var _saveBackPreview:Boolean;
      
      private var strength:int;
      
      public function CbwEditerViewer(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:Object = null)
      {
         this.assets = param1;
         this.data = param5;
         this.olduserLayout = this.data.userLayout.concat();
         super(param1,param2,param3,param4);
      }
      
      override protected function loadAsset(param1:Vector.<AssetVO>) : void
      {
         this.addLoadingBar();
         super.loadAsset(param1);
      }
      
      override protected function drawUI() : void
      {
         var _loc8_:int = 0;
         var _loc12_:MovieClip = null;
         var _loc14_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:CardItemVo = null;
         var _loc11_:int = 0;
         super.drawUI();
         _ass = AssetManager.getIns().getAsset(this.assets[0].url);
         _ass2 = AssetManager.getIns().getAsset(this.assets[1].url);
         this._landFromConfigVo = LandFormProxy.getConfigById(this.data.landformId);
         var _loc13_:Object = _ass2.getClass("bg");
         var _loc1_:MovieClip = MovieClip(new _loc13_());
         _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
         addChild(_loc1_);
         _loc13_ = _ass.getClass("kbg");
         addChild(new Bitmap(new _loc13_()));
         _loc13_ = _ass.getClass("textinputbg");
         var _loc2_:Bitmap = new Bitmap(new _loc13_());
         _loc2_.x = 940 / 2 - _loc2_.width / 2;
         _loc2_.y = 4;
         addChild(_loc2_);
         txtname = this.createTextField(320,5,300,"center",22,16777215);
         txtname.maxChars = 6;
         txtname.text = this.data.name;
         this.addChild(txtname);
         txtname.selectable = true;
         txtname.mouseEnabled = true;
         txtname.type = "input";
         txtname.filters = [new GlowFilter(0,1,2,2,4)];
         txtname.addEventListener("change",onTextChange);
         txtstrength = this.createTextField(405,38,130,"center",16,16777215);
         txtstrength.text = "守备强度：0";
         txtstrength.filters = [new GlowFilter(0,1,2,2,4)];
         this.addChild(txtstrength);
         pkuanbgC = _ass.getClass("pkuanbg") as Class;
         _loc13_ = _ass.getClass("pitembg");
         var _loc9_:Number = 39;
         var _loc5_:Number = 65;
         this._cardItemBgs = [];
         _loc8_ = 0;
         while(_loc8_ < this.data.layout.waveLayout.length)
         {
            _loc12_ = MovieClip(new _loc13_());
            _loc12_.mouseChildren = _loc12_.mouseEnabled = false;
            addChild(_loc12_);
            _loc12_.y = _loc5_;
            _loc12_.x = _loc9_;
            _loc5_ += 78;
            _loc12_.mcWave.gotoAndStop(_loc8_ + 1);
            _loc12_["wave"] = _loc8_ + 1;
            _loc12_.txt_token.text = getTokenValue(_loc12_["wave"],0);
            this._cardItemBgs[_loc8_] = _loc12_;
            _loc8_++;
         }
         _loc13_ = _ass.getClass("btn_yl");
         _btn_preview = new _loc13_();
         this.addChild(_btn_preview);
         _loc13_ = _ass.getClass("btn_bc");
         _btn_save = new _loc13_();
         _loc13_ = _ass.getClass("btn_fh");
         _btn_back = new _loc13_();
         this.addChild(_btn_save);
         _btn_save.x = 581;
         _btn_save.y = 26;
         _btn_preview.x = 690;
         _btn_preview.y = _btn_save.y;
         _btn_back.x = 797;
         _btn_back.y = _btn_save.y;
         _btn_preview.addEventListener("click",onPreview);
         _btn_back.addEventListener("click",onBack);
         _btn_save.addEventListener("click",onSave);
         this.addChild(_btn_back);
         var _loc4_:Array = this.data.layout.waveLayout;
         _loc14_ = 0;
         while(_loc14_ < _loc4_.length)
         {
            buildLayout(_loc4_[_loc14_],_loc14_);
            _loc14_++;
         }
         carditemvos = CardHouseManager.getIns().ownAllCardData;
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < carditemvos.length)
         {
            _loc7_ = carditemvos[_loc6_];
            _loc3_.push({
               "card":_loc7_.cardVo.id,
               "entityId":_loc7_.cardItemVo.entityId,
               "cardItemVo":_loc7_
            });
            _loc6_++;
         }
         _bottomTool = new CbwEditerTool(this,0,470,{
            "data":_loc3_,
            "ass":this._ass
         });
         this.addChild(_bottomTool);
         _landcombox = new Landcombox(this._ass,this._landFromConfigVo.name);
         this.parent.addChild(this._landcombox);
         this._landcombox.x = 49;
         this._landcombox.y = 27;
         this._landcombox.selectedItem = this.data.landformId;
         this._landcombox.addEventListener("change",onListChange);
         var _loc10_:Array = this.data.userLayout;
         if(_loc10_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               addCardToKuan(this._kuans[_loc10_[_loc11_].id - 1],null,_loc10_[_loc11_],"");
               _loc11_++;
            }
         }
         updateAllWaveToken();
      }
      
      protected function onListChange(param1:Event) : void
      {
         ApplicationFacade.getInstance().sendNotification(Const.NF_SHOW_LOADING_WAIT);
         var _loc3_:LandformConfigVo = LandFormProxy.getConfigById(this._landcombox.selectedItem as Number);
         var _loc2_:String = AssetsURL.getMapURL(LevelModelManager.getIns().getLevelByID(_loc3_.dungeon).mapURL + ".swf");
         AssetManager.getIns().loadAsset(_loc2_,"swf",this.onMapLoadComplete);
      }
      
      private function onMapLoadComplete(... rest) : void
      {
         ApplicationFacade.getInstance().sendNotification(Const.NF_HIDE_LOADING_WAIT);
         this._landFromConfigVo = LandFormProxy.getConfigById(this._landcombox.selectedItem as int);
         var _loc4_:AssetItem = rest[0];
         _ass2 = AssetManager.getIns().getAsset(_loc4_.url);
         this.removeChildAt(0);
         var _loc3_:Object = _ass2.getClass("bg");
         var _loc2_:MovieClip = MovieClip(new _loc3_());
         this.addChildAt(_loc2_,0);
         this.updateAllWaveToken();
      }
      
      protected function onTextChange(param1:Event) : void
      {
         if(StringFilter.containsFilter(txtname.text))
         {
            CreateComponent.createAutoWarnBar("有敏感字符！");
         }
      }
      
      private function getTokenValue(param1:int, param2:int) : String
      {
         return param2 + "/" + this._landFromConfigVo.tokenMaxNum[param1 - 1];
      }
      
      public function addCardToKuan(param1:*, param2:CbwCard, param3:Object, param4:String) : void
      {
         var _loc5_:CardConfigVO = null;
         if(param1 && param3)
         {
            _loc5_ = CardProxy.getConfigById(param3.card);
            if(param1.cardType == 3)
            {
               if(_loc5_.cardType != 3)
               {
                  return;
               }
            }
            else if(param1.cardType == 1 || param1.cardType == 2)
            {
               if(_loc5_.cardType == 3)
               {
                  return;
               }
            }
         }
         var _loc6_:Class = this._ass.getClass("ptemp") as Class;
         if(!param2)
         {
            param2 = new CbwCardCopy(_loc6_,param3);
         }
         if(param1["card"] && param1["card"] != param2)
         {
            param1["card"].removeEventListener("doubleClick",onCopyDoubleClick);
            param1["card"].removeEventListener("mouseDown",onCopyMouseDown);
            param1["card"].Destroy();
         }
         if(param2.mc["kuan"])
         {
            param2.mc["kuan"]["card"] = null;
         }
         param2.x = param1.x;
         param2.y = param1.y;
         param2.doubleClickEnabled = true;
         param2.mouseChildren = false;
         param2.SetInKuan(true);
         param2.addEventListener("mouseDown",this.onCopyMouseDown);
         param2.addEventListener("doubleClick",this.onCopyDoubleClick);
         param1["card"] = param2;
         param2.mc["kuan"] = param1;
         this._cardIcons.unshift(new CardIconView(AssetsURL.getIconUrl(ResourceManager.getIns().getResourceByID(param2.config.resourcesId).icon1),null,AssetsURL.getIconUrl("card/test.png")));
         param2.mc.mc_icon.addChild(_cardIcons[0]);
         this.addChild(param2);
         this.updateAllWaveToken();
      }
      
      private function buildLayout(param1:Array, param2:int) : void
      {
         var _loc9_:int = 0;
         var _loc5_:* = undefined;
         var _loc11_:Number = Number(this.data.layout.left.sx);
         var _loc8_:Number = Number(this.data.layout.left.sy);
         var _loc10_:Number = _loc11_;
         var _loc7_:Number = _loc8_ + this.data.layout.left.vgap * param2;
         var _loc6_:Number = Number(this.data.layout.left.hgap);
         var _loc3_:Number = Number(this.data.layout.left.vgap);
         var _loc4_:String = "left";
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc5_ = new pkuanbgC();
            this.addChild(_loc5_);
            _loc5_.x = _loc10_;
            _loc5_.y = _loc7_;
            _loc10_ += _loc6_;
            _loc5_.card = null;
            _loc5_.gotoAndStop(1);
            if(_loc9_ + 1 == this.data.layout.left.count)
            {
               _loc4_ = "right";
               _loc10_ = _loc11_ = Number(this.data.layout.right.sx);
               _loc6_ = Number(this.data.layout.right.hgap);
            }
            this._kuans.push(_loc5_);
            _loc5_["cardType"] = 2;
            _loc5_["wave"] = param2 + 1;
            _loc5_.id = this._kuans.length;
            if(param1[_loc9_] == 3)
            {
               _loc5_["cardType"] = 3;
               _loc5_.gotoAndStop(2);
            }
            _loc9_++;
         }
      }
      
      public function gotoCardBound(param1:CbwCard, param2:String) : DisplayObject
      {
         var _loc5_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc3_:Rectangle = null;
         _loc5_ = 0;
         while(_loc5_ < this._kuans.length)
         {
            _loc4_ = this._kuans[_loc5_];
            _loc3_ = _loc4_.getBounds(this);
            if(param1 && _loc3_.contains(Input.mousePosition.x,Input.mousePosition.y))
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      protected function onCopyMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:CbwCardCopy = param1.currentTarget as CbwCardCopy;
         _loc2_.parent.setChildIndex(_loc2_,_loc2_.parent.numChildren - 1);
         _loc2_.startDrag();
         this._currentCardCopy = _loc2_;
         if(this.tokens[_loc2_.mc["kuan"]["wave"]])
         {
            var _loc3_:* = _loc2_.mc["kuan"]["wave"];
            var _loc4_:Number = this.tokens[_loc3_] - _loc2_.config.token;
            this.tokens[_loc3_] = _loc4_;
         }
         GameFrame.stage.addEventListener("mouseUp",onCopyMouseUp);
         GameFrame.stage.addEventListener("releaseOutside",onCopyMouseUp);
      }
      
      protected function onCopyDoubleClick(param1:MouseEvent) : void
      {
         var _loc2_:CbwCardCopy = param1.currentTarget as CbwCardCopy;
         _loc2_.removeEventListener("doubleClick",onCopyDoubleClick);
         _loc2_.removeEventListener("mouseDown",onCopyMouseDown);
         var _loc3_:* = _loc2_.mc["kuan"];
         if(_loc3_)
         {
            _loc3_["card"] = null;
         }
         _loc2_.Destroy();
         this._currentCardCopy = null;
         this.updateAllWaveToken();
      }
      
      protected function onCopyMouseUp(param1:MouseEvent) : void
      {
         var kuan:DisplayObject;
         var cardcopy:CbwCardCopy;
         var event:MouseEvent = param1;
         if(this._currentCardCopy)
         {
            this._currentCardCopy.stopDrag();
            kuan = gotoCardBound(this._currentCardCopy,"");
            if(kuan && kuan["cardType"] != this._currentCardCopy.cardType)
            {
               if(kuan["cardType"] == 3 && this._currentCardCopy.cardType != 3 || kuan["cardType"] == 2 && this._currentCardCopy.cardType == 3)
               {
                  kuan = this._currentCardCopy.mc["kuan"];
               }
            }
            if(kuan)
            {
               if(!getCanPutByWaveToken(kuan,this._currentCardCopy.config.token))
               {
                  kuan = null;
               }
            }
            if(!kuan)
            {
               cardcopy = this._currentCardCopy;
               TweenLite.to(this._currentCardCopy,0.3,{
                  "alpha":0,
                  "scaleX":0,
                  "scaleY":0,
                  "ease":Quad.easeOut,
                  "onComplete":function():void
                  {
                     cardcopy.removeEventListener("doubleClick",onCopyDoubleClick);
                     cardcopy.removeEventListener("mouseDown",onCopyMouseDown);
                     cardcopy.Destroy();
                  }
               });
               this._currentCardCopy.mc["kuan"]["card"] = null;
            }
            else
            {
               addCardToKuan(kuan,this._currentCardCopy,null,"");
            }
            this._currentCardCopy = null;
         }
         this.removeStageEvents();
         this.updateAllWaveToken();
      }
      
      public function getCanPutByWaveToken(param1:*, param2:int) : Boolean
      {
         var _loc4_:int = param1["wave"] - 1;
         var _loc3_:int = int(this.tokens[_loc4_ + 1]);
         if(param1.card && param1.card.config)
         {
            _loc3_ -= param1.card.config.token;
         }
         if(_loc3_ + param2 > this._landFromConfigVo.tokenMaxNum[_loc4_])
         {
            CreateComponent.createAutoWarnBar("令牌数超出");
            return false;
         }
         return true;
      }
      
      private function updateAllWaveToken() : void
      {
         var _loc11_:int = 0;
         var _loc8_:* = undefined;
         var _loc6_:* = undefined;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Number = NaN;
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:* = undefined;
         tokens = {};
         var _loc9_:Object = {};
         strength = 0;
         _loc11_ = 0;
         while(_loc11_ < this._kuans.length)
         {
            _loc8_ = this._kuans[_loc11_].id;
            _loc6_ = this._kuans[_loc11_].card;
            _loc10_ = int(this._kuans[_loc11_].id);
            _loc5_ = int(this._kuans[_loc11_].wave);
            if(_loc6_)
            {
               _loc1_ = Number(_loc6_.data.card);
               _loc4_ = _loc6_.data.entityId;
               if(!_loc9_.hasOwnProperty(_loc4_))
               {
                  _loc9_[_loc4_] = 0;
               }
               _loc9_[_loc4_]++;
               _loc3_ = CardProxy.getConfigById(_loc1_).token;
               strength += CardProxy.getConfigById(_loc1_).token * CardProxy.getConfigById(_loc1_).level;
               if(!tokens.hasOwnProperty(_loc5_))
               {
                  tokens[_loc5_] = 0;
               }
               var _loc12_:int = _loc5_;
               var _loc13_:Number = tokens[_loc12_] + _loc3_;
               tokens[_loc12_] = _loc13_;
            }
            _loc11_++;
         }
         _loc7_ = 0;
         while(_loc7_ < this.data.layout.waveLayout.length)
         {
            _loc2_ = this._cardItemBgs[_loc7_];
            _loc2_.txt_token.text = getTokenValue(_loc2_["wave"],tokens[_loc2_["wave"]]);
            if(tokens[_loc2_["wave"]] > this._landFromConfigVo.tokenMaxNum[_loc2_["wave"] - 1])
            {
               TextField(_loc2_.txt_token).textColor = 16711680;
            }
            else
            {
               TextField(_loc2_.txt_token).textColor = 16764006;
            }
            _loc7_++;
         }
         txtstrength.text = "守备强度：" + strength;
         this.data.userdata.defensive = strength;
         this._bottomTool.UpdateUseCardNum(_loc9_);
         _loc9_ = null;
      }
      
      private function removeStageEvents() : void
      {
         GameFrame.stage.removeEventListener("mouseUp",onCopyMouseUp);
         GameFrame.stage.removeEventListener("releaseOutside",onCopyMouseUp);
      }
      
      override public function Destroy() : void
      {
         var _loc3_:int = 0;
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._kuans.length)
         {
            _loc1_ = this._kuans[_loc3_].card;
            if(_loc1_)
            {
               _loc1_.removeEventListener("mouseDown",this.onCopyMouseDown);
               _loc1_.removeEventListener("doubleClick",this.onCopyDoubleClick);
            }
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _cardIcons.length)
         {
            _cardIcons[_loc2_].Destroy();
            _loc2_++;
         }
         _cardIcons.length = 0;
         if(this._landcombox && this._landcombox.parent && this._landcombox.parent.contains(this._landcombox))
         {
            this._landcombox.parent.removeChild(this._landcombox);
         }
         this._bottomTool.Destroy();
         this._bottomTool = null;
         this.removeStageEvents();
         super.Destroy();
      }
      
      private function onPreview(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:LandformConfigVo = LandFormProxy.getConfigById(this.data.landformId);
         var _loc4_:int = _loc5_.dungeon;
         refreshData();
         var _loc2_:Boolean = true;
         var _loc6_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < editData.length)
         {
            if(_loc2_ == false && editData[_loc3_].length != 0)
            {
               CreateComponent.createAutoWarnBar("第" + _loc3_ + "波不能为空！");
               return;
            }
            if(editData[_loc3_].length == 0)
            {
               _loc2_ = false;
               _loc6_++;
            }
            _loc3_++;
         }
         if(_loc6_ >= editData.length)
         {
            CreateComponent.createAutoWarnBar("至少需要一波");
            return;
         }
         if(this.getNeedSave())
         {
            this._saveBackPreview = true;
            this.onSave(null);
         }
         else
         {
            this.data.userdata.ul = this.editData;
            CommandModelManager.goToPreviewCbw(_loc4_,this.data,true);
            ApplicationFacade.getInstance().removeMediator("CbwEditerViewerMediator");
         }
      }
      
      private function onBack(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:WarnBar = null;
         _loc2_ = this.getNeedSave();
         if(_loc2_)
         {
            _loc3_ = CreateComponent.createWarnBar(ItemVoManager.getIns().getTipsContentById(308));
            _loc3_.newAddEventListener("sure",onWarn);
            _loc3_.newAddEventListener("cancel",onWarn);
         }
         else
         {
            this.exit();
         }
      }
      
      private function getNeedSave() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         refreshData();
         if(this.olduserLayout.length != this.data.userLayout.length)
         {
            _loc1_ = true;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < this.olduserLayout.length)
            {
               if(this.olduserLayout[_loc2_].id != this.data.userLayout[_loc2_].id || this.olduserLayout[_loc2_].card != this.data.userLayout[_loc2_].card)
               {
                  _loc1_ = true;
                  break;
               }
               _loc2_++;
            }
         }
         if(this.data.name != txtname.text)
         {
            _loc1_ = true;
         }
         if(this.data.landformId != this._landcombox.selectedItem)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      private function exit() : void
      {
         ApplicationFacade.getInstance().removeMediator("CbwEditerViewerMediator");
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"cardHouse");
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:Array = _loc3_.data;
         if(param1.type == "sure")
         {
            if(canSave())
            {
               this._saveBackExit = true;
               this.onSave(null);
            }
         }
         else
         {
            this.exit();
         }
      }
      
      private function canSave() : Boolean
      {
         if(StringFilter.containsFilter(txtname.text))
         {
            CreateComponent.createAutoWarnBar("有敏感字符！");
         }
         if(StringUtil.isWhitespace(txtname.text))
         {
            CreateComponent.createAutoWarnBar("不能为空！");
            return false;
         }
         return true;
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         var prevhas:Boolean;
         var emptyCount:int;
         var j:int;
         var data:Object;
         var e:MouseEvent = param1;
         var checkCallBack:* = function(param1:*):void
         {
            var _loc2_:RequestVO = null;
            if(param1)
            {
               _loc2_ = new RequestVO("scene.cardHandler.saveLandform",data,null,onSaveBack);
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
            }
            else
            {
               Unify.alert(865);
            }
         };
         if(!canSave())
         {
            return;
         }
         refreshData();
         prevhas = true;
         emptyCount = 0;
         j = 0;
         while(j < editData.length)
         {
            if(prevhas == false && editData[j].length != 0)
            {
               CreateComponent.createAutoWarnBar("第" + j + "波不能为空！");
               return;
            }
            if(editData[j].length == 0)
            {
               prevhas = false;
               emptyCount = emptyCount + 1;
            }
            j = j + 1;
         }
         if(emptyCount >= editData.length)
         {
            CreateComponent.createAutoWarnBar("至少需要一波");
            return;
         }
         if(getNeedSave() == false)
         {
            if(this._saveBackReEdit == false)
            {
               CreateComponent.createAutoWarnBar("保存成功!");
            }
            return;
         }
         data = {
            "boothId":this.data.boothId,
            "userdata":{
               "landformId":this._landcombox.selectedItem,
               "ul":editData,
               "name":txtname.text
            }
         };
         Open4399Filter.getIns().checkString(data.userdata,checkCallBack);
      }
      
      private function refreshData() : void
      {
         var _loc11_:int = 0;
         var _loc8_:* = undefined;
         var _loc5_:* = undefined;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Number = NaN;
         var _loc3_:String = null;
         var _loc9_:Boolean = false;
         var _loc7_:int = 0;
         var _loc6_:CardItemVo = null;
         var _loc2_:CardItemVo = null;
         editData = [];
         this.data.userLayout = [];
         _loc11_ = 0;
         while(_loc11_ < this._kuans.length)
         {
            _loc8_ = this._kuans[_loc11_].id;
            _loc5_ = this._kuans[_loc11_].card;
            _loc10_ = int(this._kuans[_loc11_].id);
            _loc4_ = int(this._kuans[_loc11_].wave);
            _loc4_ = _loc4_ - 1;
            if(!editData[_loc4_])
            {
               editData[_loc4_] = [];
            }
            if(_loc5_)
            {
               _loc1_ = Number(this._kuans[_loc11_].card.data.card);
               _loc3_ = this._kuans[_loc11_].card.data.entityId;
               _loc9_ = false;
               _loc7_ = 0;
               while(_loc7_ < carditemvos.length)
               {
                  _loc6_ = carditemvos[_loc7_];
                  if(_loc6_.cardVo.id == _loc1_)
                  {
                     _loc9_ = true;
                     break;
                  }
                  _loc7_++;
               }
               if(!_loc9_)
               {
                  _loc2_ = CardHouseManager.getIns().getcardItemVo(Number(_loc3_));
                  if(_loc2_)
                  {
                     _loc1_ = _loc2_.cardItemVo.id;
                  }
               }
               _loc8_ += "->" + _loc1_;
               trace(_loc8_);
               editData[_loc4_].push([_loc10_,_loc1_,_loc3_]);
               this.data.userLayout.push({
                  "id":_loc10_,
                  "card":_loc1_,
                  "entityid":_loc3_
               });
            }
            _loc11_++;
         }
      }
      
      private function onSaveBack(param1:Object) : void
      {
         var _loc2_:BattleItemVo = null;
         if(this.Deleted)
         {
            return;
         }
         this.mouseEnabled = this.mouseChildren = true;
         if(param1.code == 200)
         {
            this.data.landformId = this._landcombox.selectedItem;
            this.data.name = this.txtname.text;
            this.olduserLayout = this.data.userLayout.concat();
            CardHouseManager.getIns().saveUserData(param1.boothData);
            _loc2_ = CardHouseManager.getIns().getBattleItemVoBy(param1.boothData.id);
            if(this._saveBackReEdit)
            {
               this.exit();
               ApplicationFacade.getInstance().sendNotification("CMD_CreateCbwEditer",{
                  "landformId":_loc2_.userdata.landformId,
                  "boothId":_loc2_.userdata.boothId,
                  "userdata":_loc2_.userdata
               });
            }
            else if(this._saveBackPreview)
            {
               this.data.userdata.ul = this.editData;
               CommandModelManager.goToPreviewCbw(this._landFromConfigVo.dungeon,{"userdata":this.data.userdata},true);
               ApplicationFacade.getInstance().removeMediator("CbwEditerViewerMediator");
            }
            else
            {
               CreateComponent.createAutoWarnBar("保存成功!");
            }
         }
         if(_saveBackExit)
         {
            this.exit();
         }
         this._saveBackExit = false;
         this._saveBackReEdit = false;
         this._saveBackPreview = false;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.multiline = false;
         _loc8_.wordWrap = false;
         _loc8_.height = 30;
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
   }
}

