package modules.unionWar.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.system.System;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   
   public class UnWarChallengeView extends UnWarViewBase
   {
      
      private var _list:Sprite;
      
      public var currSelectData:*;
      
      private var _lef:Sprite;
      
      private var _right:Sprite;
      
      private var cfg:Object;
      
      private var _itemButtons:Array = [];
      
      private var handUpgrade:Object;
      
      private var handResist:Object;
      
      private var handReset:Object;
      
      private var handBoss:Object;
      
      private var _selSprite:Sprite;
      
      private var currResist:int;
      
      private var currData:Object;
      
      private var _rightItems:Array = [];
      
      private var _log:Object;
      
      private var reportId:String;
      
      private var _hold:Sprite;
      
      public function UnWarChallengeView(param1:AssetItem, param2:Object, param3:Object)
      {
         super(param1);
         this.currData = param2;
         this.cfg = param3;
         init();
      }
      
      public function get log() : Object
      {
         if(!this._log)
         {
            this._log = this.currData.log || [];
            this._log = this._log[0];
         }
         return _log;
      }
      
      public function get fortCfg() : Object
      {
         return UnionWarManager.getIns().getUnionWarFortById(currData.attr);
      }
      
      private function init() : void
      {
         var sp:Sprite;
         var bp2:Bitmap;
         var url:String;
         var offset:Array;
         var la:TextField;
         var btn:SimpleButton;
         var t:TextField;
         var bp:Bitmap = getBitmap("maskbg");
         bp.width = 940;
         bp.height = 590;
         this.addChild(bp);
         bp = getBitmap("tz_bg1");
         bp.x = 164;
         bp.y = 120;
         addChild(bp);
         bp = getBitmap("tz_title");
         bp.x = 440;
         bp.y = 136;
         addChild(bp);
         bp = getBitmap("tz_titile_bg");
         bp.x = 454;
         bp.y = 187;
         addChild(bp);
         sp = new Sprite();
         addChild(sp);
         sp.x = 280;
         sp.y = 278;
         bp2 = new Bitmap();
         sp.addChild(bp2);
         url = AssetsURL.getIconUrl("unionWar/" + cfg.iconArr[this.currData.camp - 1]);
         AssetManager.getIns().loadAsset(url,"pic",function(... rest):void
         {
            bp2.bitmapData = AssetItem(rest[0]).bitmap.bitmapData.clone();
            bp2.smoothing = true;
            sp.x += -bp2.width / 2;
            sp.y += -bp2.height / 2;
         });
         if(typeof cfg.titleLabelOffset == "string")
         {
            offset = cfg.titleLabelOffset.split(",");
            cfg.titleLabelOffset = offset;
            cfg.titleLabelOffset[0] = int(cfg.titleLabelOffset[0]);
            cfg.titleLabelOffset[1] = int(cfg.titleLabelOffset[1]);
         }
         la = createTextField(cfg.titleLabelOffset[0],cfg.titleLabelOffset[1],142,1,"center",15,3487029);
         la.text = this.cfg.name;
         sp.addChild(la);
         la.filters = [new GlowFilter(16777215,1,4,4,4)];
         btn = getSimpleButton("btn_close");
         btn.name = "btn_close";
         btn.addEventListener("click",onBtnClick);
         btn.x = 723;
         btn.y = 126;
         this.addChild(btn);
         this._hold = new Sprite();
         this.addChild(this._hold);
         this.updateItem();
         t = createTextField(217,415,300,1,"left",14,6233605,false,0,ItemVoManager.getIns().getTipsContentById(1227) || "");
         this.addChild(t);
         EventManager.on("evt_closeUnionWar",this.evt_closeUnionWar);
      }
      
      private function updateItem() : void
      {
         var _loc3_:SimpleButton = null;
         var _loc4_:TextField = null;
         var _loc2_:Array = null;
         cleanAsset(this._hold);
         var _loc5_:SimpleButton = getSimpleButton("btn_hf");
         _loc5_.name = "btn_hf";
         _loc5_.addEventListener("click",this.onBtnClick);
         _loc5_.x = 579;
         _loc5_.y = 275;
         this._hold.addChild(_loc5_);
         _loc5_.visible = this.log ? true : false;
         var _loc6_:SimpleButton = getSimpleButton("btn_copy");
         _loc6_.name = "btn_copy";
         _loc6_.addEventListener("click",this.onBtnClick);
         _loc6_.x = 653;
         _loc6_.y = 275;
         this._hold.addChild(_loc6_);
         _loc6_.visible = this.log ? true : false;
         var _loc8_:SimpleButton = getSimpleButton("btn_tz");
         _loc8_.name = "btn_tz";
         _loc8_.addEventListener("click",this.onBtnClick);
         _loc8_.x = 412;
         _loc8_.y = 362;
         this._hold.addChild(_loc8_);
         var _loc7_:Boolean = unionWarVo.isLeader() || unionWarVo.isManager();
         _loc7_ = _loc7_ && this.log;
         if(_loc7_)
         {
            _loc3_ = getSimpleButton("btn_del");
            _loc3_.name = "btn_del";
            _loc3_.addEventListener("click",this.onBtnClick);
            _loc3_.x = 562;
            _loc3_.y = 362;
            this._hold.addChild(_loc3_);
         }
         else
         {
            _loc8_.x = 487;
         }
         _loc4_ = createTextField(466,188,160,1,"center",20,6497024,false,0,cfg.name);
         this._hold.addChild(_loc4_);
         if(this.log)
         {
            _loc2_ = this.log[1].split(";");
            reportId = _loc2_[5];
         }
         else
         {
            this._log = [];
            this._log[0] = 0;
            _loc2_ = [];
            _loc2_[1] = "";
            _loc2_[2] = "无";
            reportId = "无";
         }
         var _loc1_:String = "【" + _loc2_[1] + "】";
         _loc4_ = createTextField(364,224,300,1,"left",18,6233605,false,0,"盟员名称：" + _loc2_[2] + _loc1_);
         this._hold.addChild(_loc4_);
         _loc4_ = createTextField(364,250,300,1,"left",18,6233605,false,0,"挑战积分：" + this.log[0]);
         this._hold.addChild(_loc4_);
         _loc4_ = createTextField(364,276,300,1,"left",18,6233605,false,0,"回放码：" + reportId);
         this._hold.addChild(_loc4_);
         _loc4_ = createTextField(364,302,300,1,"left",18,6233605,false,0,"需要战力：" + this.cfg.powerMin);
         this._hold.addChild(_loc4_);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var copyId:int;
         var str:String;
         var w:WarnBar;
         var self:UnWarChallengeView;
         var event:MouseEvent = param1;
         switch(event.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_tz":
               if(this.cfg.type == 1)
               {
                  UnionWarManager.getIns().fightBig(this.cfg.id,null);
               }
               break;
            case "btn_copy":
               System.setClipboard(this.reportId);
               CreateComponent.createAutoWarnBar("复制成功!");
               break;
            case "btn_hf":
               UnionWarManager.getIns().playVideo(this.reportId);
               break;
            case "btn_del":
               1248;
               str = ItemVoManager.getIns().getTipsContentById(1248);
               w = CreateComponent.createWarnBar(str);
               self = this;
               w.backFunction = function():void
               {
                  UnionWarManager.getIns().delReport(self.cfg.id,self.onServerDelReport);
               };
               break;
            case "xx":
            case "xx":
         }
      }
      
      private function onServerDelReport(param1:Object) : void
      {
         if(param1 && param1.code == 200)
         {
            this._log = null;
            for(var _loc2_:String in param1.leagueWar.holdInfo)
            {
               this.currData[_loc2_] = param1.leagueWar.holdInfo[_loc2_];
            }
            updateItem();
         }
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
         var _loc2_:int = 0;
         var _loc1_:Sprite = null;
         super.destroy();
         EventManager.off("evt_closeUnionWar",this.evt_closeUnionWar);
         var _loc3_:int = int(_itemButtons.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc1_ = _itemButtons[_loc2_];
            _loc1_.graphics.clear();
            _loc1_.removeEventListener("click",this.onBtnClick);
            _loc2_++;
         }
         _itemButtons.length = 0;
         _itemButtons = null;
      }
   }
}

