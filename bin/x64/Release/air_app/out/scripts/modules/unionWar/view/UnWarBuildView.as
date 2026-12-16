package modules.unionWar.view
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.engine.managers.ManModelManager;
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
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.ObjectTypeConfigVO;
   import models.managers.ModelManager;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   
   public class UnWarBuildView extends UnWarViewBase
   {
      
      private var _list:Sprite;
      
      private var _txt_kanxi:TextField;
      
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
      
      private const ResistDict:Array = [{
         "id":1,
         "name":"光"
      },{
         "id":2,
         "name":"暗"
      },{
         "id":3,
         "name":"水"
      },{
         "id":4,
         "name":"火"
      },{
         "id":5,
         "name":"木"
      },{
         "id":6,
         "name":"土"
      },{
         "id":7,
         "name":"风"
      },{
         "id":8,
         "name":"雷"
      }];
      
      private var _ctype:ObjectTypeConfigVO;
      
      public function UnWarBuildView(param1:AssetItem, param2:Object, param3:Object)
      {
         super(param1);
         this.currData = param2;
         this.cfg = param3;
         handUpgrade = {
            "type":1,
            "fortId":param3.id
         };
         handResist = {
            "type":2,
            "fortId":param3.id
         };
         handReset = {
            "type":4,
            "fortId":param3.id
         };
         handBoss = {
            "type":3,
            "fortId":param3.id,
            "pos":-1,
            "boss":-1
         };
         init();
      }
      
      public function get fortCfg() : Object
      {
         return UnionWarManager.getIns().getUnionWarFortById(currData.attr);
      }
      
      public function get resouceDes() : String
      {
         if(!_ctype)
         {
            _ctype = ModelManager.getIns().getObjectTypeVOById(75);
         }
         return _ctype.describe + "消耗：";
      }
      
      private function init() : void
      {
         var _loc2_:Bitmap = getBitmap("maskbg");
         _loc2_.width = 940;
         _loc2_.height = 590;
         this.addChild(_loc2_);
         _loc2_ = getBitmap("js_bg");
         _loc2_.x = 143;
         _loc2_.y = 113;
         addChild(_loc2_);
         _loc2_ = getBitmap("js_title2");
         _loc2_.x = 313;
         _loc2_.y = 176;
         addChild(_loc2_);
         var _loc4_:SimpleButton = getSimpleButton("btn_close");
         _loc4_.name = "btn_close";
         _loc4_.addEventListener("click",onBtnClick);
         _loc4_.x = 723;
         _loc4_.y = 126;
         this.addChild(_loc4_);
         var _loc7_:SimpleButton = getSimpleButton("btn_xiala");
         _loc7_.name = "btn_xiala";
         _loc7_.addEventListener("click",this.onBtnClick);
         _loc7_.x = 551;
         _loc7_.y = 194;
         addChild(_loc7_);
         var _loc1_:SimpleButton = getSimpleButton("btn_upgrade");
         _loc1_.name = "btn_upgrade";
         _loc1_.addEventListener("click",this.onBtnClick);
         _loc1_.x = 204;
         _loc1_.y = 386;
         addChild(_loc1_);
         var _loc6_:SimpleButton = getSimpleButton("btn_js_rest");
         _loc6_.name = "btn_js_rest";
         _loc6_.addEventListener("click",this.onBtnClick);
         _loc6_.x = 651;
         _loc6_.y = 441;
         addChild(_loc6_);
         var _loc5_:String = this.cfg.name;
         var _loc3_:TextField = createTextField(370,180,200,1,"left",18,5251584,false,0,_loc5_);
         this.addChild(_loc3_);
         _loc3_ = createTextField(443,180,100,1,"right",18,5251584,false,0,"抗性：");
         this.addChild(_loc3_);
         this._txt_kanxi = _loc3_;
         this._txt_kanxi.text = "抗性：" + ResistDict[currData.attr - 1].name;
         leftItem();
         rightItem();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_sel_close":
               this.selDispose();
               break;
            case "btn_upgrade":
               UnionWarManager.getIns().setLeagueWarBuildInfo(handUpgrade,this.onServerUpgrade);
               break;
            case "btn_save":
               _loc2_ = Math.random() * unionWarVo.helpVo.exploreDungeonId2.length;
               _loc2_ = int(unionWarVo.helpVo.exploreDungeonId2[_loc2_]);
               UnionWarManager.getIns().exploreLeagueWar(2,_loc2_,null);
               break;
            case "btn_js_rest":
               UnionWarManager.getIns().setLeagueWarBuildInfo(handReset,this.onServerReset);
               break;
            case "js_item0":
               showSelect(0);
               break;
            case "js_item1":
               showSelect(1);
               break;
            case "js_item2":
               showSelect(2);
               break;
            case "btn_xiala":
               showList();
               break;
            case "btn_js_sel0":
               setBoss(0);
               break;
            case "btn_js_sel1":
               setBoss(1);
               break;
            case "btn_js_sel2":
               setBoss(2);
               break;
            case "btn_js_sel_removeboss0":
               delBoss(0);
               break;
            case "btn_js_sel_removeboss1":
               delBoss(1);
               break;
            case "btn_js_sel_removeboss2":
               delBoss(2);
         }
      }
      
      private function leftItem() : void
      {
         var _loc1_:Bitmap = null;
         var _loc5_:int = 0;
         _lef = new Sprite();
         this.addChild(_lef);
         var _loc4_:int = 15;
         _lef.scaleX = _lef.scaleY = 0.65;
         _lef.x = 250;
         _lef.y = 265 + _loc4_;
         var _loc3_:Bitmap = new Bitmap();
         _loc3_.name = "js_resistIcon";
         _lef.addChild(_loc3_);
         _loc1_ = getBitmap("js_itembg3");
         _lef.addChild(_loc1_);
         _loc1_.x = -_loc1_.width / 2;
         _loc1_.y = 35;
         _loc1_.smoothing = true;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc1_ = getBitmap("icon_star");
            _loc1_.name = "icon_star" + _loc5_;
            _loc1_.smoothing = true;
            _lef.addChild(_loc1_);
            _loc1_.x = -53 + _loc5_ * 22;
            _loc1_.y = 62;
            _loc5_++;
         }
         _loc1_ = getBitmap("icon_arrow");
         _loc1_.name = "icon_arrow";
         this.addChild(_loc1_);
         _loc1_.x = 238;
         _loc1_.y = 329 + _loc4_;
         _loc1_.smoothing = true;
         var _loc2_:TextField = createTextField(197,287 + _loc4_,100,22,"center",12,16776890);
         _loc2_.text = this.cfg.name;
         this.addChild(_loc2_);
         _loc2_ = createTextField(205,325 + _loc4_,55,22,"left",16);
         _loc2_.name = "js_left_lv0";
         _loc2_.text = "Lv.0";
         this.addChild(_loc2_);
         _loc2_.x = 234;
         _loc2_.y = 325 + _loc4_;
         _loc2_ = createTextField(205,325,55,22,"left",16);
         _loc2_.name = "js_left_lv1";
         _loc2_.text = "Lv.1";
         this.addChild(_loc2_);
         _loc2_.x = 200;
         _loc2_.y = 325 + _loc4_;
         _loc2_ = createTextField(205,325,55,22,"left",16);
         _loc2_.name = "js_left_lv2";
         _loc2_.text = "Lv.2";
         this.addChild(_loc2_);
         _loc2_.x = 262;
         _loc2_.y = 325 + _loc4_;
         _loc2_ = createTextField(174,346 + _loc4_,150,22,"center",14);
         _loc2_.name = "js_left_consume";
         _loc2_.text = resouceDes;
         this.addChild(_loc2_);
         updaeLeftItem();
         updateResistIcon(null);
      }
      
      private function updaeLeftItem() : void
      {
         var _loc2_:Bitmap = null;
         var _loc8_:int = 0;
         var _loc6_:int = int(this.currData.score);
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc2_ = _lef.getChildByName("icon_star" + _loc8_) as Bitmap;
            _loc2_.visible = _loc8_ < _loc6_;
            _loc8_++;
         }
         var _loc7_:Object = UnionWarManager.getIns().getUnionWarFortById(currData.attr);
         var _loc5_:Array = _loc7_.fortLev.split(";");
         var _loc1_:int = int(_loc5_[_loc5_.length - 1]);
         var _loc3_:DisplayObject = getChildByName("js_left_lv1");
         _loc3_.text = "Lv." + this.currData.lv;
         _loc3_.visible = currData.lv < _loc1_;
         _loc3_ = getChildByName("js_left_lv2");
         _loc3_.text = "Lv." + (this.currData.lv + 1);
         _loc3_.visible = currData.lv < _loc1_;
         var _loc4_:int = int(_loc7_.levelConsume.split(";")[this.currData.lv]);
         _loc3_ = getChildByName("js_left_consume");
         _loc3_.text = resouceDes + _loc4_;
         _loc3_.visible = currData.lv < _loc1_;
         _loc3_ = getChildByName("js_left_lv0");
         _loc3_.text = "Lv." + _loc1_;
         _loc3_.visible = currData.lv >= _loc1_;
         getChildByName("icon_arrow").visible = currData.lv < _loc1_;
      }
      
      private function updateResistIcon(param1:Object) : void
      {
         var response:Object = param1;
         var bp2:Bitmap = _lef.getChildByName("js_resistIcon") as Bitmap;
         var url:String = AssetsURL.getIconUrl("unionWar/resist_icon_" + currData.attr + ".png");
         AssetManager.getIns().loadAsset(url,"pic",function(... rest):void
         {
            bp2.bitmapData = AssetItem(rest[0]).bitmap.bitmapData.clone();
            bp2.x = -bp2.width / 2;
            bp2.y = -bp2.height / 2;
            bp2.smoothing = true;
         });
      }
      
      private function onServerUpgrade(param1:Object) : void
      {
         if(param1.code != 200)
         {
            this._txt_kanxi.text = "抗性：" + ResistDict[currData.attr - 1].name;
         }
         else
         {
            this.updateData(param1);
            updaeLeftItem();
            updateResistIcon(null);
            EventManager.emit("evt_buildingChangeLv",{
               "cfg":this.cfg,
               "data":currData
            });
         }
      }
      
      private function onServerChangeBoss(param1:Object) : void
      {
         if(param1.code != 200)
         {
            return;
         }
         this.updateData(param1);
         cleanAsset(_selSprite);
         if(_selSprite && this.contains(_selSprite))
         {
            removeChild(_selSprite);
         }
         this.updateRightItem();
         EventManager.emit("evt_buildingChangeBoss",{
            "cfg":this.cfg,
            "data":currData
         });
      }
      
      private function onServerReset(param1:Object) : void
      {
         this.updateData(param1);
         this._txt_kanxi.text = "抗性：" + ResistDict[currData.attr - 1].name;
         onServerUpgrade(param1);
         onServerChangeBoss(param1);
      }
      
      private function updateData(param1:Object) : void
      {
         for(var _loc2_ in this.currData)
         {
            if(param1.leagueWar.holdInfo.hasOwnProperty(_loc2_))
            {
               this.currData[_loc2_] = param1.leagueWar.holdInfo[_loc2_];
            }
         }
      }
      
      private function rightItem() : void
      {
         var _loc9_:int = 0;
         var _loc5_:Sprite = null;
         var _loc7_:String = null;
         var _loc1_:Bitmap = null;
         var _loc8_:Sprite = null;
         var _loc2_:SimpleButton = null;
         var _loc3_:TextField = createTextField(193,430,350,1,"center",18,5251584);
         var _loc6_:TextFormat = _loc3_.defaultTextFormat;
         _loc6_.align = "center";
         _loc3_.defaultTextFormat = _loc6_;
         _loc3_.text = ItemVoManager.getIns().getTipsContentById(1239) || "";
         this.addChild(_loc3_);
         var _loc4_:int = 25;
         _loc9_ = 0;
         while(_loc9_ < 3)
         {
            _loc5_ = new Sprite();
            this.addChild(_loc5_);
            _rightItems.push(_loc5_);
            _loc7_ = "js_itembg2";
            if(_loc9_ == 2)
            {
               _loc7_ = "js_itembg21";
            }
            _loc1_ = getBitmap(_loc7_);
            _loc1_.x = -_loc1_.width / 2;
            _loc1_.y = -_loc1_.height / 2;
            _loc5_.addChild(_loc1_);
            _loc1_ = getBitmap("js_itembg+");
            _loc1_.x = -_loc1_.width / 2;
            _loc1_.y = -_loc1_.height / 2;
            _loc5_.addChild(_loc1_);
            _loc5_.x = 415 + _loc9_ * 132;
            _loc5_.y = 300 + _loc4_;
            _loc8_ = createButton(_loc1_.x,_loc1_.y,_loc1_.width,_loc1_.height,_loc9_);
            _loc8_.addEventListener("click",this.onBtnClick);
            _loc8_.name = "js_item" + _loc9_;
            _itemButtons.push(_loc8_);
            _loc1_ = new Bitmap();
            _loc1_.name = "icon_boss";
            _loc5_.addChild(_loc1_);
            _loc5_.addChild(_loc8_);
            if(_loc9_ == 2)
            {
               _loc1_ = getBitmap("js_itembg22");
               _loc1_.x = -_loc1_.width / 2;
               _loc1_.y = -70;
               _loc5_.addChild(_loc1_);
            }
            _loc3_ = createTextField(-70,60,140,22,"center",18,5251584);
            _loc3_.name = "txt_boss";
            if(this.currData.bossIds[_loc9_])
            {
               _loc3_.text = ManModelManager.getIns().getManById(this.currData.bossIds[_loc9_]).name;
            }
            _loc5_.addChild(_loc3_);
            _loc5_.addChild(_loc3_);
            _loc2_ = getSimpleButton("btn_js_sel_removeboss");
            _loc2_.name = "btn_js_sel_removeboss" + _loc9_;
            _loc5_.addChild(_loc2_);
            _loc2_.x = 34;
            _loc2_.y = -41;
            _loc2_.addEventListener("click",this.onBtnClick);
            _loc9_++;
         }
         updateRightItem();
      }
      
      private function updateRightItem() : void
      {
         var item:Sprite;
         var bp2:Bitmap;
         var btn:SimpleButton;
         var t:TextField;
         var fortCfg:Object;
         var monsterstr:String;
         var monsterArr:Array;
         var icon_Posstr:String;
         var icon_PosArr:Array;
         var bossInd:int;
         var url:String;
         var i:int = 0;
         while(i < 3)
         {
            item = _rightItems[i];
            bp2 = item.getChildByName("icon_boss") as Bitmap;
            btn = item.getChildByName("btn_js_sel_removeboss" + i) as SimpleButton;
            t = item.getChildByName("txt_boss") as TextField;
            if(this.currData.bossIds[i])
            {
               t.text = ManModelManager.getIns().getManById(this.currData.bossIds[i]).name;
               fortCfg = UnionWarManager.getIns().getUnionWarFortById(currData.attr);
               monsterstr = fortCfg["monster_Pos" + (i + 1)];
               monsterArr = monsterstr.split(";");
               icon_Posstr = fortCfg["icon_Pos" + (i + 1)] || "";
               icon_PosArr = icon_Posstr.split(";");
               bossInd = monsterArr.indexOf("" + this.currData.bossIds[i]);
               url = getBossIcon(icon_PosArr[bossInd]);
               AssetManager.getIns().loadAsset(url,"pic",function(... rest):void
               {
                  bp2 = rest[0].param;
                  bp2.bitmapData = AssetItem(rest[0]).bitmap.bitmapData.clone();
                  bp2.x = -bp2.width / 2;
                  bp2.y = -bp2.height / 2;
                  bp2.smoothing = true;
               },null,0,0,bp2);
               btn.visible = true;
            }
            else
            {
               t.text = "";
               if(bp2.bitmapData)
               {
                  bp2.bitmapData.dispose();
               }
               btn.visible = false;
            }
            i = i + 1;
         }
      }
      
      private function createButton(param1:int, param2:int, param3:int, param4:int, param5:int) : Sprite
      {
         var _loc6_:Sprite = new Sprite();
         _loc6_.buttonMode = true;
         _loc6_.graphics.beginFill(0,0);
         _loc6_.graphics.drawRect(param1,param2,param3,param4);
         _loc6_.graphics.endFill();
         return _loc6_;
      }
      
      private function showList() : void
      {
         var p1:*;
         var self:UnWarBuildView;
         var i:int;
         var item:*;
         var mc:MovieButton;
         var label:TextField;
         if(_list)
         {
            _list.visible = true;
            return;
         }
         _list = new Sprite();
         addChild(_list);
         _list.x = 500;
         _list.y = 208;
         stage.addEventListener("mouseDown",onStateMouseDown);
         p1 = MaterialManager.getIns().getClass("list_button_select");
         self = this;
         i = 0;
         while(i < ResistDict.length)
         {
            item = new p1();
            item.name = "list_button_select";
            item.width = 60;
            mc = new MovieButton(item,function(param1:*):void
            {
               self._list.visible = false;
               self.currSelectData = param1;
               self._txt_kanxi.text = "抗性：" + param1.name;
               self.setResist(param1);
            },true);
            mc.enabled = true;
            mc.data = ResistDict[i];
            item.y = i * item.height;
            _list.addChild(item);
            label = this.createTextField(0,0,60,30,"center",16,6233605);
            label.text = ResistDict[i].name;
            label.y = i * item.height;
            _list.addChild(label);
            i = i + 1;
         }
      }
      
      protected function onStateMouseDown(param1:MouseEvent) : void
      {
         if(param1.target.name == "list_button_select")
         {
            return;
         }
         _list.visible = false;
      }
      
      public function setResist(param1:*) : void
      {
         handResist.attr = param1.id;
         UnionWarManager.getIns().setLeagueWarBuildInfo(handResist,this.onServerUpgrade);
      }
      
      public function setBoss(param1:int) : void
      {
         var _loc3_:Object = UnionWarManager.getIns().getUnionWarFortById(currData.attr);
         var _loc2_:String = _loc3_["monster_Pos" + (handBoss.pos + 1)];
         handBoss.boss = _loc2_.split(";")[param1];
         UnionWarManager.getIns().setLeagueWarBuildInfo(handBoss,this.onServerChangeBoss);
      }
      
      public function delBoss(param1:int) : void
      {
         handBoss.pos = param1;
         handBoss.boss = 0;
         this.currData.bossIds[0] = 0;
         UnionWarManager.getIns().setLeagueWarBuildInfo(handBoss,this.onServerChangeBoss);
      }
      
      private function showSelect(param1:int) : void
      {
         var bp:Bitmap;
         var btn:SimpleButton;
         var fortCfg:Object;
         var monsterstr:String;
         var monsterArr:Array;
         var icon_Posstr:String;
         var icon_PosArr:Array;
         var c:int;
         var i:int;
         var item:Sprite;
         var bp2:Bitmap;
         var url:String;
         var t:TextField;
         var pos:int = param1;
         if(_selSprite)
         {
            cleanAsset(_selSprite);
            if(this.contains(_selSprite))
            {
               removeChild(_selSprite);
            }
         }
         handBoss.pos = pos;
         _selSprite = new Sprite();
         addChild(_selSprite);
         bp = getBitmap("maskbg");
         bp.width = 940;
         bp.height = 590;
         _selSprite.addChild(bp);
         bp = getBitmap("js_sel_bg");
         bp.x = 167;
         bp.y = 163;
         _selSprite.addChild(bp);
         btn = getSimpleButton("btn_close");
         btn.name = "btn_sel_close";
         btn.addEventListener("click",onBtnClick);
         btn.x = 716;
         btn.y = 179;
         _selSprite.addChild(btn);
         fortCfg = UnionWarManager.getIns().getUnionWarFortById(currData.attr);
         monsterstr = fortCfg["monster_Pos" + (handBoss.pos + 1)];
         monsterArr = monsterstr.split(";");
         icon_Posstr = fortCfg["icon_Pos" + (handBoss.pos + 1)] || "";
         icon_PosArr = icon_Posstr.split(";");
         c = int(fortCfg["consume_Pos" + (handBoss.pos + 1)]);
         i = 0;
         while(i < monsterArr.length)
         {
            monsterArr[i] = Number(monsterArr[i]);
            item = new Sprite();
            _selSprite.addChild(item);
            bp = getBitmap("js_itembg2");
            bp.x = -bp.width / 2;
            bp.y = -bp.height / 2;
            item.addChild(bp);
            item.x = 323 + i * 145 + (3 - monsterArr.length) * 145 / 2;
            item.y = 295;
            bp2 = new Bitmap();
            url = getBossIcon(icon_PosArr[i]);
            AssetManager.getIns().loadAsset(url,"pic",function(... rest):void
            {
               var _loc2_:Bitmap = rest[0].param;
               _loc2_.bitmapData = AssetItem(rest[0]).bitmap.bitmapData.clone();
               _loc2_.x = -_loc2_.width / 2;
               _loc2_.y = -_loc2_.height / 2;
               _loc2_.smoothing = true;
            },null,0,0,bp2,function():void
            {
            });
            item.addChild(bp2);
            t = createTextField(-70,57,140,22,"center",18,5251584);
            t.text = ManModelManager.getIns().getManById(monsterArr[i]).name;
            item.addChild(t);
            t = createTextField(-70,80,140,22,"center",14);
            t.text = resouceDes + c;
            item.addChild(t);
            btn = getSimpleButton("btn_js_sel");
            btn.name = "btn_js_sel" + i;
            btn.addEventListener("click",onBtnClick);
            btn.x = -58;
            btn.y = 109;
            item.addChild(btn);
            i = i + 1;
         }
      }
      
      private function getBossIcon(param1:String) : String
      {
         return AssetsURL.getIconUrl("boss/" + param1);
      }
      
      public function selDispose() : void
      {
         cleanAsset(this._selSprite);
         this.removeChild(_selSprite);
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Sprite = null;
         if(stage)
         {
            stage.removeEventListener("mouseDown",onStateMouseDown);
         }
         super.destroy();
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

