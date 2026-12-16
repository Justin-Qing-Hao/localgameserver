package modules.unionWar.view
{
   import com.greensock.TweenLite;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.TransFormUtils;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.ObjectTypeConfigVO;
   import models.managers.ModelManager;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import viewers.component.Drag;
   
   public class UnWarMapView extends UnWarViewBase
   {
      
      private var camps:Array;
      
      private var _hold:Sprite;
      
      private var currLoads:Array = [];
      
      private var _drag:Drag;
      
      private var mapWidth:Number;
      
      private const map2X:Number = 2794;
      
      private var _items:Array = [];
      
      private var _tweenT:int;
      
      private var _assItems:Array = [];
      
      private var _isEdit:Boolean;
      
      private var currMapScale:Number = 1;
      
      private var mapHeight:Number;
      
      private var isDrag:Boolean;
      
      private var data:Object;
      
      private var _itemsAlpha:Array = [];
      
      private var currAlpha:Array = [];
      
      private var a:int = 0;
      
      private var f:int = 0;
      
      private var f2:int = 0;
      
      private var _ctype:ObjectTypeConfigVO;
      
      private var _itemHold:Sprite;
      
      private var _fogHold:Sprite;
      
      public function UnWarMapView(param1:AssetItem, param2:Object)
      {
         var _loc12_:int = 0;
         var _loc11_:Bitmap = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         super(param1);
         this.data = param2;
         this._isEdit = this.data.leagueWar.state == 2;
         SimpleTextLog.getIns().log("this._isEdit=" + this._isEdit,"state=" + this.data.leagueWar.state);
         var _loc10_:Array = unionWarVo.helpVo.mapBackground;
         init();
         _hold = new Sprite();
         addChild(_hold);
         _hold.addChild(new Sprite());
         _hold.addChild(new Sprite());
         _itemHold = new Sprite();
         _hold.addChild(_itemHold);
         _fogHold = new Sprite();
         _hold.addChild(_fogHold);
         camps = [unionWarVo.myCamp,unionWarVo.enemyCamp];
         currLoads.push(AssetsURL.getIconUrl("unionWar/th_bg.png"));
         _loc12_ = 0;
         while(_loc12_ < _loc10_.length)
         {
            if(camps.indexOf(_loc12_ + 1) > -1)
            {
               currLoads.push(AssetsURL.getIconUrl("unionWar/th_" + _loc10_[_loc12_]));
               AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/th_" + _loc10_[_loc12_]),"pic",onc,null,0,0,_loc12_ + 1);
            }
            _loc12_++;
         }
         AssetManager.getIns().loadAsset(currLoads[0],"pic",onc,null,0,0,0);
         var _loc9_:Bitmap = getBitmap("map_top");
         addChild(_loc9_);
         _loc9_.x = 940 / 2 - _loc9_.width / 2;
         _loc9_ = getBitmap("map_jifen_bg");
         _loc9_.x = 48;
         _loc9_.y = 11;
         addChild(_loc9_);
         _loc9_ = getBitmap("map_bottom_bg");
         _loc9_.x = 0;
         _loc9_.y = 505;
         addChild(_loc9_);
         var _loc3_:Bitmap = new Bitmap();
         addChild(_loc3_);
         _loc3_.x = 9;
         _loc3_.y = 7;
         var _loc5_:int = int(camps[0]);
         AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/camp" + _loc5_ + ".png"),"pic",onIconLoadComplete,null,0,0,_loc3_);
         var _loc8_:TextField = createTextField(0,0,200,1,"left",18,16777215);
         _loc8_.name = "txt_campScore";
         _loc8_.text = "阵营积分：" + param2.leagueWar.myInfo.score;
         _loc8_.x = 70;
         _loc8_.y = 14;
         this.addChild(_loc8_);
         _loc8_.filters = [new GlowFilter(0,1,4,4,4)];
         _loc8_ = createTextField(0,0,200,1,"left",18,16777215);
         _loc8_.name = "txt_personHuoYue";
         _loc8_.text = "个人活跃：" + param2.leagueWar.myInfo.userInfo.active;
         _loc8_.x = 70;
         _loc8_.y = 36;
         this.addChild(_loc8_);
         _loc8_.filters = [new GlowFilter(0,1,4,4,4)];
         if(this.data.leagueWar.state == 3)
         {
            _loc9_ = getBitmap("map_jifen_bg");
            _loc9_.x = 853;
            _loc9_.y = 11;
            _loc9_.scaleX = -1;
            addChild(_loc9_);
            _loc11_ = new Bitmap();
            addChild(_loc11_);
            _loc11_.x = 833;
            _loc11_.y = 7;
            _loc4_ = int(camps[1]);
            AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/camp" + _loc4_ + ".png"),"pic",onIconLoadComplete,null,0,0,_loc11_);
            _loc8_ = createTextField(626,14,200,1,"right",18,16777215);
            _loc8_.name = "txt_campEnemyScore";
            _loc8_.text = "阵营积分：" + param2.leagueWar.enemyInfo.enemyScore;
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4)];
         }
         SimpleTextLog.getIns().log("unionWarVo.isBuildState()",unionWarVo.isBuildState());
         SimpleTextLog.getIns().log("unionWarVo.isExploreSate()",unionWarVo.isExploreSate());
         if(unionWarVo.isExploreSate())
         {
            _loc8_ = createTextField(16,559,200,1,"left",18,16774580);
            _loc8_.name = "txt_resource";
            _loc8_.text = "" + this.resouceDes + "：" + param2.leagueWar.myInfo.resource + "/" + (param2.leagueWar.myInfo.allRes || "allRes");
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            _loc8_.visible = this._isEdit;
            if(param2.leagueWar.myInfo.staff[0])
            {
               _loc8_ = createTextField(240,536,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[0],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            if(param2.leagueWar.myInfo.staff[1])
            {
               _loc8_ = createTextField(240,559,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[1],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            _loc8_ = createTextField(614,536,200,1,"center",18,16777215);
            _loc8_.text = ItemVoManager.getIns().getTipsContentById(1237) || "";
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
         }
         else if(unionWarVo.isBuildState())
         {
            _loc8_ = createTextField(16,536,200,1,"left",18,16774580);
            _loc8_.text = "统帅：" + Unify.getSimpleString(param2.leagueWar.myInfo.leaderName,6);
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            if(!param2.leagueWar.myInfo.hasOwnProperty("staff"))
            {
               throw new NullError("leagueWar.myInfo找不到 staff");
            }
            if(param2.leagueWar.myInfo.staff[0])
            {
               _loc8_ = createTextField(240,536,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[0],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            if(param2.leagueWar.myInfo.staff[1])
            {
               _loc8_ = createTextField(240,559,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[1],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            _loc8_ = createTextField(16,559,200,1,"left",18,16774580);
            _loc8_.name = "txt_resource";
            _loc8_.text = "" + this.resouceDes + "：" + param2.leagueWar.myInfo.resource + "/" + (param2.leagueWar.myInfo.allRes || "allRes");
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            _loc8_.visible = this._isEdit;
            _loc8_ = createTextField(614,536,200,1,"center",18,16777215);
            _loc8_.text = ItemVoManager.getIns().getTipsContentById(1228) || "";
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
         }
         else
         {
            _loc8_ = createTextField(16,536,200,1,"left",18,16774580);
            _loc8_.text = "统帅：" + Unify.getSimpleString(param2.leagueWar.myInfo.leaderName,6);
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            if(param2.leagueWar.myInfo.staff[0])
            {
               _loc8_ = createTextField(240,536,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[0],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            if(param2.leagueWar.myInfo.staff[1])
            {
               _loc8_ = createTextField(240,559,200,1,"left",18,16774580);
               _loc8_.text = "参谋：" + Unify.getSimpleString(param2.leagueWar.myInfo.staffName[1],6);
               this.addChild(_loc8_);
               _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
            }
            _loc8_ = createTextField(614,536,200,1,"center",18,16777215);
            _loc7_ = 0;
            try
            {
               _loc7_ = int(this.data.leagueWar.myInfo.userInfo.copyNum);
            }
            catch(error:Error)
            {
            }
            _loc8_.text = ItemVoManager.getIns().getTipIdAndReplace(1238,"num",_loc7_);
            this.addChild(_loc8_);
            _loc8_.filters = [new GlowFilter(0,1,4,4,4.4)];
         }
         var _loc6_:SimpleButton = getSimpleButton("btn_close");
         _loc6_.name = "btn_close";
         _loc6_.addEventListener("click",onBtnClick);
         _loc6_.x = 898;
         _loc6_.y = 6;
         this.addChild(_loc6_);
         EventManager.on("evt_UnWarMapItemClick",this.evt_UnWarMapItemClick);
         EventManager.on("evt_refreshResourceScore",this.evt_refreshResourceScore);
         this.addEventListener("enterFrame",this.one);
      }
      
      private function get myInfo() : Object
      {
         return data.leagueWar.myInfo;
      }
      
      private function get myHoldInfo() : Object
      {
         return myInfo.holdInfo;
      }
      
      private function get enemyInfo() : Object
      {
         return data.leagueWar.enemyInfo;
      }
      
      private function get enemyHoldInfo() : Object
      {
         return enemyInfo.holdInfo || {};
      }
      
      private function evt_refreshResourceScore() : void
      {
         var _loc1_:TextField = getChildByName("txt_resource") as TextField;
         if(_loc1_)
         {
            _loc1_.text = "" + this.resouceDes + "：" + data.leagueWar.myInfo.resource + "/" + (data.leagueWar.myInfo.allRes || "allRes");
         }
         _loc1_ = getChildByName("txt_campScore") as TextField;
         if(_loc1_)
         {
            _loc1_.text = "阵营积分：" + data.leagueWar.myInfo.score;
         }
      }
      
      public function get resouceDes() : String
      {
         if(!_ctype)
         {
            _ctype = ModelManager.getIns().getObjectTypeVOById(75);
         }
         return _ctype.describe;
      }
      
      protected function one(param1:Event) : void
      {
         f = f + 1;
         if(_itemsAlpha.length > 0 && f2 == 0)
         {
            f2 = f;
         }
         var _loc3_:int = f - f2;
         if(_itemsAlpha[0] && _itemsAlpha[0].display.alpha >= 1)
         {
            _itemsAlpha[0].display.alpha = 1;
            _itemsAlpha.shift();
         }
         var _loc2_:int = 0;
         while(_loc3_ > 0 && _itemsAlpha.length > 0)
         {
            if(f2 == 0)
            {
               f2 = f;
            }
            if(_itemsAlpha[_loc2_])
            {
               _itemsAlpha[_loc2_].display.alpha = Math.min(1,_itemsAlpha[_loc2_].display.alpha + 0.3);
            }
            _loc2_++;
            if(--_loc3_ <= 0)
            {
               break;
            }
         }
      }
      
      private function onIconLoadComplete(... rest) : void
      {
         if(_deleted)
         {
            return;
         }
         var _loc3_:AssetItem = rest[0];
         _assItems.push(_loc3_);
         var _loc2_:Bitmap = _loc3_.param as Bitmap;
         _loc2_.bitmapData = _loc3_.bitmap.bitmapData.clone();
      }
      
      private function evt_UnWarMapItemClick(param1:Object) : void
      {
         var self:UnWarMapView;
         var cfg:Object;
         var camp:int;
         var str:String;
         var w:WarnBar;
         var showDel:Boolean;
         var param:Object = param1;
         if(this.isDrag)
         {
            return;
         }
         self = this;
         cfg = param.cfg;
         camp = int(param.camp);
         SimpleTextLog.getIns().log("是否在建设中=" + this._isEdit);
         if(!_isEdit)
         {
            if(camp == unionWarVo.enemyCamp || GameData.isDebug)
            {
               if(cfg.type == 1)
               {
                  UnionWarManager.getIns().getLeagueWarFortInfo(cfg.id,function(param1:Object):void
                  {
                     if(param1.code == 200)
                     {
                        param1.leagueWar.holdInfo.camp = self.camps[1];
                        self.addChild(new UnWarChallengeView(self._ass,param1.leagueWar.holdInfo,cfg));
                     }
                  });
               }
               else if(cfg.type == 2)
               {
                  1226;
                  str = ItemVoManager.getIns().getTipIdAndReplace(1226,"num",cfg.name);
                  w = CreateComponent.createWarnBar(str);
                  w.backFunction = function():void
                  {
                     UnionWarManager.getIns().fightSmall(cfg.id,function(param1:Object):void
                     {
                        if(param1.hasOwnProperty("dungeonId"))
                        {
                        }
                     });
                  };
               }
               else if(cfg.type == 3)
               {
               }
            }
         }
         else
         {
            if(camp == unionWarVo.enemyCamp)
            {
               return;
            }
            if(unionWarVo.isExploreSate())
            {
               if(cfg.type != 1)
               {
                  if(cfg.type != 2)
                  {
                     if(cfg.type == 3)
                     {
                        addChild(new UnWarTanSuoView(_ass,this.data.leagueWar.myInfo.userInfo));
                     }
                  }
               }
               return;
            }
            if(unionWarVo.isBuildState())
            {
               if(cfg.type == 1)
               {
                  showDel = unionWarVo.isLeader() || unionWarVo.isManager();
                  if(!showDel)
                  {
                     CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(1240));
                     return;
                  }
               }
               else if(cfg.type == 2)
               {
                  CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(1241));
                  return;
               }
            }
            if(cfg.type == 1)
            {
               UnionWarManager.getIns().getLeagueWarFortInfo(cfg.id,function(param1:Object):void
               {
                  if(param1.code == 200)
                  {
                     param1.leagueWar.holdInfo.camp = self.camps[1];
                     self.addChild(new UnWarBuildView(self._ass,param1.leagueWar.holdInfo,cfg));
                  }
               });
            }
            else if(cfg.type != 2)
            {
               if(cfg.type == 3)
               {
                  CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(1244));
               }
            }
         }
      }
      
      protected function onc(... rest) : void
      {
         var _loc4_:Matrix = null;
         if(_deleted)
         {
            return;
         }
         var _loc5_:AssetItem = rest[0];
         _assItems.push(_loc5_);
         var _loc2_:Bitmap = _loc5_.bitmap;
         if(_loc5_.param == camps[0])
         {
            _loc2_ = new Bitmap(_loc2_.bitmapData.clone());
            _loc2_.name = "bg" + camps[0];
            Sprite(_hold.getChildAt(1)).addChild(_loc2_);
            _loc2_.scaleX = _loc2_.scaleY = 10;
            _loc2_.x = 0;
         }
         else if(_loc5_.param == camps[1])
         {
            _loc2_ = new Bitmap(_loc2_.bitmapData.clone());
            Sprite(_hold.getChildAt(1)).addChild(_loc2_);
            _loc2_.name = "bg" + camps[1];
            _loc2_.scaleX = -10;
            _loc2_.scaleY = 10;
            _loc2_.x = 2794 + _loc2_.width;
         }
         else if(_loc5_.param == 0)
         {
            _loc2_ = new Bitmap(_loc2_.bitmapData.clone());
            _loc2_.name = "bg0";
            _loc2_.scaleX = _loc2_.scaleY = 20;
            Sprite(_hold.getChildAt(0)).addChildAt(_loc2_,0);
            _loc2_.x = 1776;
         }
         var _loc3_:int = currLoads.indexOf(_loc5_.url);
         if(_loc3_ > -1)
         {
            currLoads.splice(_loc3_,1);
         }
         if(currLoads.length == 0)
         {
            this.mapWidth = _hold.width;
            this.mapHeight = _hold.height;
            _drag = new Drag(this._hold,this._hold.width,this._hold.height);
            EventManager.on("onDragEnd",this.onDragEnd);
            EventManager.on("onDragMoving",this.onDragMoving);
            GameData.stage.addEventListener("mouseWheel",this.onMouseWheel);
            _loc4_ = UnionWarManager.getIns().mapMatrix.clone();
            if(this.data.leagueWar.state == 3)
            {
               if(_loc4_.tx == _loc4_.ty && _loc4_.tx == 0 && _loc4_.a == 1 && _loc4_.d == 1)
               {
                  _loc4_.tx = -1496;
                  _loc4_.ty = -148;
                  _loc4_.a = _loc4_.d = 0.5;
               }
            }
            else if(_loc4_.tx == _loc4_.ty && _loc4_.tx == 0 && _loc4_.a == 1 && _loc4_.d == 1)
            {
               _loc4_.tx = -216;
               _loc4_.ty = -141;
               _loc4_.a = _loc4_.d = 0.5;
            }
            this._hold.transform.matrix = _loc4_;
            this.currMapScale = _loc4_.a;
            _drag.setMaxWidthAndHeight(this.mapWidth * currMapScale,this.mapHeight * currMapScale);
            load2();
            if(this.data.leagueWar.state != 3)
            {
               buildFog();
            }
         }
      }
      
      private function buildFog() : void
      {
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc5_:Matrix = null;
         var _loc3_:BitmapData = getBitmap("fog1").bitmapData;
         var _loc2_:Bitmap = new Bitmap(new BitmapData(this.mapWidth / 2,this.mapHeight,true,0));
         _fogHold.addChild(_loc2_);
         _loc2_.x = this.mapWidth / 2;
         var _loc6_:Object = UnionWarManager.getIns().getUnionWarFortPosById(0);
         var _loc1_:int = 10;
         var _loc8_:int = 10;
         _loc9_ = 0;
         while(_loc9_ < _loc1_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc8_)
            {
               _loc4_ = _loc3_;
               _loc5_ = new Matrix();
               _loc5_.a = 2 + Math.random();
               _loc5_.d = 2 + Math.random();
               _loc5_.tx = _loc9_ * 300;
               _loc5_.ty = _loc7_ * 200;
               _loc2_.bitmapData.draw(_loc4_,_loc5_);
               _loc7_++;
            }
            _loc9_++;
         }
         _loc3_.dispose();
      }
      
      private function load2() : void
      {
         var _loc5_:String = null;
         var _loc1_:String = null;
         var _loc6_:int = 0;
         var _loc3_:Object = UnionWarManager.getIns().getUnionWarFortPosById(0);
         var _loc4_:Array = [];
         for each(var _loc2_:Object in _loc3_)
         {
            if(!_loc2_.iconArr)
            {
               _loc2_.iconArr = _loc2_.icon1.split(";");
            }
            if(!_loc2_.posArr)
            {
               _loc2_.posArr = _loc2_.pos.split(",");
               _loc2_.posArr[0] = int(_loc2_.posArr[0]);
               _loc2_.posArr[1] = int(_loc2_.posArr[1]);
            }
            _loc5_ = AssetsURL.getIconUrl("unionWar/" + _loc2_.iconArr[camps[0] - 1]);
            _loc1_ = AssetsURL.getIconUrl("unionWar/" + _loc2_.iconArr[camps[1] - 1]);
            _loc4_.push({
               "url":_loc5_,
               "data":_loc2_,
               "camp":camps[0]
            });
            _loc4_.push({
               "url":_loc1_,
               "data":_loc2_,
               "camp":camps[1]
            });
            currLoads.push(_loc5_);
            currLoads.push(_loc1_);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            AssetManager.getIns().loadAsset(_loc4_[_loc6_].url,"pic",onc2,null,0,0,_loc4_[_loc6_]);
            _loc6_++;
         }
      }
      
      protected function onc2(... rest) : void
      {
         var _loc7_:UnWarMapItem = null;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:Bitmap = null;
         if(_deleted)
         {
            return;
         }
         var _loc8_:AssetItem = rest[0];
         _assItems.push(_loc8_);
         var _loc4_:Bitmap = _loc8_.bitmap;
         if(_loc8_.param.camp == camps[0])
         {
            _loc6_ = myHoldInfo[_loc8_.param.data.id];
            if(!_loc6_)
            {
               if(myInfo.smallFort)
               {
                  _loc6_ = myInfo.smallFort[_loc8_.param.data.id];
               }
            }
            _loc7_ = new UnWarMapItem(this._isEdit,_loc8_.param,_loc6_,_loc4_.bitmapData.clone(),1,this._ass);
            _items.push(_loc7_);
            _itemsAlpha.push(_loc7_);
            _itemHold.addChild(_loc7_.display);
            _loc7_.display.x = _loc7_.cfg.posArr[0];
            _loc7_.display.y = _loc7_.cfg.posArr[1];
            if(_loc8_.param.data.type == 3 && unionWarVo.isExploreSate())
            {
               _loc3_ = 0;
               try
               {
                  _loc3_ = int(this.data.leagueWar.myInfo.userInfo.copyNum);
               }
               catch(error:Error)
               {
               }
               if(_loc3_ > 0)
               {
                  _loc2_ = getBitmap("map_item_can_ts");
                  _loc2_.x = _loc7_.display.x + _loc4_.width / 2;
                  _loc2_.y = _loc7_.display.y;
                  _itemHold.addChild(_loc2_);
               }
            }
         }
         else if(_loc8_.param.camp == camps[1])
         {
            _loc6_ = enemyHoldInfo[_loc8_.param.data.id];
            if(!_loc6_)
            {
               if(enemyInfo.smallFort)
               {
                  _loc6_ = enemyInfo.smallFort[_loc8_.param.data.id];
               }
            }
            _loc7_ = new UnWarMapItem(this._isEdit,_loc8_.param,_loc6_,_loc4_.bitmapData.clone(),-1,this._ass);
            _items.push(_loc7_);
            _itemsAlpha.push(_loc7_);
            _itemHold.addChild(_loc7_.display);
            _loc7_.display.x = this.mapWidth - _loc7_.cfg.posArr[0] - _loc4_.bitmapData.width;
            _loc7_.display.y = _loc7_.cfg.posArr[1];
         }
         _loc7_.display.alpha = 0;
         var _loc5_:int = currLoads.indexOf(_loc8_.url);
         if(_loc5_ > -1)
         {
            currLoads.splice(_loc5_,1);
         }
         if(currLoads.length == 0)
         {
            load3();
         }
      }
      
      private function load3() : void
      {
         var _loc2_:int = 0;
         currLoads.push(AssetsURL.getIconUrl("unionWar/bg.png"));
         AssetManager.getIns().loadAsset(currLoads[0],"pic",onc3,null,0,0,0);
         var _loc1_:Array = unionWarVo.helpVo.mapBackground;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(camps.indexOf(_loc2_ + 1) > -1)
            {
               currLoads.push(AssetsURL.getIconUrl("unionWar/" + _loc1_[_loc2_]));
               AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/" + _loc1_[_loc2_]),"pic",onc3,null,0,0,_loc2_ + 1);
            }
            _loc2_++;
         }
      }
      
      private function onc3(... rest) : void
      {
         var _loc2_:Bitmap = null;
         var _loc7_:Number = NaN;
         if(_deleted)
         {
            return;
         }
         var _loc6_:AssetItem = rest[0];
         _assItems.push(_loc6_);
         var _loc4_:Bitmap = _loc6_.bitmap;
         var _loc3_:Number = 2;
         if(_loc6_.param == camps[0])
         {
            _loc2_ = Sprite(_hold.getChildAt(1)).getChildByName("bg" + camps[0]) as Bitmap;
            _loc7_ = _loc2_.x;
            TweenLite.to(_loc2_,_loc3_,{
               "alpha":0,
               "onComplete":tweenc
            });
            _loc2_ = new Bitmap(_loc4_.bitmapData.clone());
            Sprite(_hold.getChildAt(0)).addChild(_loc2_);
            _loc2_.scaleX = _loc2_.scaleY = 1;
         }
         else if(_loc6_.param == camps[1])
         {
            _loc2_ = Sprite(_hold.getChildAt(1)).getChildByName("bg" + camps[1]) as Bitmap;
            _loc7_ = _loc2_.x;
            TweenLite.to(_loc2_,_loc3_,{
               "alpha":0,
               "onComplete":tweenc
            });
            _loc2_ = new Bitmap(_loc4_.bitmapData.clone());
            Sprite(_hold.getChildAt(0)).addChild(_loc2_);
            _loc2_.scaleX = -1;
            _loc2_.scaleY = 1;
            _loc2_.x = _loc7_;
         }
         else if(_loc6_.param == 0)
         {
            _loc2_ = Sprite(_hold.getChildAt(0)).getChildByName("bg0") as Bitmap;
            _loc7_ = _loc2_.x;
            TweenLite.to(_loc2_,_loc3_,{
               "alpha":0,
               "onComplete":tweenc
            });
            _loc2_ = new Bitmap(_loc4_.bitmapData.clone(),"auto",true);
            Sprite(_hold.getChildAt(0)).addChildAt(_loc2_,0);
            _loc2_.scaleX = _loc2_.scaleY = 2;
            _loc2_.x = _loc7_;
         }
         var _loc5_:int = currLoads.indexOf(_loc6_.url);
         if(_loc5_ > -1)
         {
            currLoads.splice(_loc5_,1);
         }
         if(currLoads.length == 0)
         {
         }
      }
      
      private function tweenc() : void
      {
         _tweenT = _tweenT + 1;
         if(_tweenT >= 3)
         {
         }
      }
      
      private function init() : void
      {
         var _loc1_:Bitmap = getBitmap("maskbg");
         _loc1_.width = 940;
         _loc1_.height = 590;
         this.addChild(_loc1_);
         EventManager.on("evt_closeUnionWar",this.evt_closeUnionWar);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:* = param1.currentTarget.name;
         if("btn_close" === _loc2_)
         {
            this.destroy();
         }
      }
      
      private function onDragEnd(param1:Array) : void
      {
         this.isDrag = false;
         UnionWarManager.getIns().saveMapViewSate(_hold.transform.matrix.clone());
      }
      
      private function onDragMoving(param1:* = null) : void
      {
         this.isDrag = true;
      }
      
      protected function onMouseWheel(param1:MouseEvent) : void
      {
         if(param1.delta > 0)
         {
            currMapScale += 0.1;
            if(currMapScale > 1)
            {
               currMapScale = 1;
            }
         }
         else
         {
            currMapScale -= 0.1;
            if(currMapScale < 0.5)
            {
               currMapScale = 0.5;
            }
         }
         _drag.setMaxWidthAndHeight(this.mapWidth * currMapScale,this.mapHeight * currMapScale);
         var _loc2_:Point = new Point((param1.stageX - _hold.x) / _hold.width,(param1.stageY - _hold.y) / _hold.height);
         TransFormUtils.scale(this._hold,currMapScale,currMapScale,_loc2_);
         this._drag.checkRange(_hold.x,_hold.y);
         UnionWarManager.getIns().saveMapViewSate(_hold.transform.matrix.clone());
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function evt_closeUnionWar() : void
      {
         this.destroy();
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         super.destroy();
         if(_drag)
         {
            _drag.destroy();
            EventManager.off("onDragEnd",this.onDragEnd);
            EventManager.off("onDragMoving",this.onDragMoving);
         }
         EventManager.off("evt_UnWarMapItemClick",this.evt_UnWarMapItemClick);
         EventManager.off("evt_closeUnionWar",this.evt_closeUnionWar);
         EventManager.off("evt_refreshResourceScore",this.evt_refreshResourceScore);
         GameData.stage.removeEventListener("mouseWheel",this.onMouseWheel);
         this.removeEventListener("enterFrame",this.one);
         _loc1_ = 0;
         while(_loc1_ < _assItems.length)
         {
            AssetItem(_assItems[_loc1_]).destory();
            _loc1_++;
         }
         _assItems = null;
         _loc1_ = 0;
         while(_loc1_ < _items.length)
         {
            _items[_loc1_].destroy();
            _loc1_++;
         }
         _items = null;
      }
   }
}

