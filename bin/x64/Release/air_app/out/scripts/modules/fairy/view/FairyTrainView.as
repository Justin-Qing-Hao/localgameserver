package modules.fairy.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.FairyManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.fairy.FairyTrainHelperVo;
   import models.vo.fairy.FairyTrainVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar2;
   import org.moon.sun.McTabButton;
   
   public class FairyTrainView extends BasicView
   {
      
      private var tipEvent:TipEvent;
      
      private var atk:McProgressBar;
      
      private var critical:McProgressBar;
      
      private var hit:McProgressBar;
      
      private var lucky:McProgressBar;
      
      private var data:Object;
      
      private var txtValue:TextField;
      
      private var txtTip:TextField;
      
      private var txts:Array = ["攻击","暴击","命中","幸运"];
      
      private var attrs:Array = ["atk","critical","hit","lucky"];
      
      private var effects:Object = {};
      
      private var btnRandom:McButton;
      
      private var btnFast:McButton;
      
      private var btnAdd:McButton;
      
      private var btnRemove:McButton;
      
      private var tabbar:McTabBar2;
      
      private var helpVo:FairyTrainHelperVo;
      
      private var vo:FairyTrainVo;
      
      private var selectIndex:int;
      
      private var addRemoveBgs:Array;
      
      public function FairyTrainView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("trainPanel");
         super.render();
         helpVo = ItemVoManager.getIns().fairyTrainHelperVo;
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btnHelp",448);
         txtValue = this.createTextField(337,148,270,25,"center",18);
         txtTip = this.createTextField(364,463,212,25,"center",18);
         this.createEffectText();
         atk = this.getMcProgress(mainPanel["atk"]);
         critical = this.getMcProgress(mainPanel["critical"]);
         hit = this.getMcProgress(mainPanel["hit"]);
         lucky = this.getMcProgress(mainPanel["lucky"]);
         this.propMessage = this.createPropBodyMessage(473,332,2,2,105);
         this.propMessage.setCenterRank(1);
         this.btnRandom = this.createBtn("btnRandom");
         this.btnAdd = this.createBtn("btnAdd");
         this.btnRemove = this.createBtn("btnRemove");
         this.btnFast = this.createBtn("btnFast");
         this.btnRandom.data.text = "随机培养";
         this.btnFast.data.text = "一键培养";
         this.tabbar = this.getMcTabBar2(["btn_1","btn_2","btn_3","btn_4"]);
         this.addRemoveBgs = [mainPanel["addRemoveBg1"],mainPanel["addRemoveBg2"]];
      }
      
      private function createEffectText() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:TextField = null;
         _loc3_ = 0;
         while(_loc3_ < attrs.length)
         {
            _loc2_ = attrs[_loc3_];
            _loc1_ = TextManager.createTextField(615,0,32,23,"center",16,0,true);
            this.addChild(_loc1_);
            if(_loc2_ == "atk")
            {
               _loc1_.y = 184;
            }
            else if(_loc2_ == "critical")
            {
               _loc1_.y = 216;
            }
            else if(_loc2_ == "hit")
            {
               _loc1_.y = 249;
            }
            else if(_loc2_ == "lucky")
            {
               _loc1_.y = 280;
            }
            effects[_loc2_] = _loc1_;
            _loc3_++;
         }
      }
      
      protected function getMcTabBar2(param1:Array, param2:MovieClip = null) : McTabBar2
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McTabButton = null;
         if(param2 == null)
         {
            param2 = mainPanel;
         }
         var _loc5_:McTabBar2 = new McTabBar2();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param2[param1[_loc6_]];
            _loc3_ = new McTabButton();
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange);
         return _loc5_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         selectIndex = int(param1.dataType);
         select(selectIndex);
      }
      
      private function select(param1:int) : void
      {
         var _loc5_:Object = null;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:String = null;
         var _loc13_:String = null;
         var _loc3_:String = null;
         var _loc9_:int = 0;
         var _loc10_:ConsumeVo = null;
         var _loc6_:ItemVo = null;
         var _loc12_:PropBody = null;
         Unify.hide(btnRandom.buttonmc,btnAdd.buttonmc,btnRemove.buttonmc,btnFast.buttonmc);
         Unify.hide(addRemoveBgs);
         if(param1 == 0)
         {
            _loc11_ = 453;
            Unify.show(btnRandom.buttonmc);
            Unify.show(btnFast.buttonmc);
            _loc5_ = {
               "consume_type":helpVo.type_random,
               "consume_subType":helpVo.subType_random,
               "consume_count":helpVo.count_random
            };
         }
         else
         {
            _loc11_ = 454;
            Unify.show(btnAdd.buttonmc,btnRemove.buttonmc);
            Unify.show(addRemoveBgs);
            _loc2_ = tabbar.tabbarIndex;
            btnAdd.data.text = "培养" + txts[_loc2_];
            btnRemove.data.text = "削减" + txts[_loc2_];
            _loc8_ = helpVo.type_fix_0 + ";" + helpVo.type_fix_1;
            _loc13_ = helpVo.subType_fix_0 + ";" + helpVo.subType_fix_1;
            _loc3_ = helpVo.count_fix_0 + ";" + helpVo.count_fix_1;
            _loc5_ = {
               "consume_type":_loc8_,
               "consume_subType":_loc13_,
               "consume_count":_loc3_
            };
         }
         var _loc14_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc5_);
         var _loc7_:int = int(_loc14_.length);
         this.removePropBodyAll(propMessage);
         this.propMessage.setCenterRank(_loc7_);
         var _loc4_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc10_ = _loc14_[_loc9_];
            _loc6_ = new ItemVo(_loc10_.id,0);
            _loc12_ = this.propMessage.propBodys[_loc9_];
            _loc12_.addPropByItemVo(_loc6_);
            _loc12_.addFenShu(_loc10_.numFormat,_loc10_.colorItem);
            _loc12_.data = _loc10_.hasItem;
            _loc9_++;
         }
         this.addPropBodyEvent(propMessage);
         txtTip.text = ItemVoManager.getIns().getTipsContentById(_loc11_);
      }
      
      private function createBtn(param1:String) : McButton
      {
         var _loc2_:McButton = this.createMcButton(param1);
         var _loc3_:TextField = this.createTextField(12,6,76,25,"center",18);
         _loc2_.data = _loc3_;
         _loc2_.buttonmc.addChild(_loc3_);
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc3_:McButton = param1.currentTarget as McButton;
         if(_loc3_ == btnRandom || _loc3_ == btnAdd)
         {
            _loc7_ = 0;
         }
         else if(_loc3_ == btnRemove)
         {
            _loc7_ = 1;
         }
         if(!this.propMessage.propBodys[_loc7_].data)
         {
            alert(0,"道具不足");
            return;
         }
         var _loc4_:Object = {
            "entityId":data.itemVo.entityId,
            "attr":attrs[tabbar.tabbarIndex]
         };
         switch(_loc3_)
         {
            case btnFast:
               _loc6_ = -2;
               break;
            case btnRandom:
               _loc6_ = -1;
               break;
            case btnAdd:
               _loc6_ = 0;
               break;
            case btnRemove:
               _loc6_ = 1;
         }
         var _loc5_:ItemVo = data.itemVo.train;
         if(_loc6_ == 1)
         {
            if(_loc5_[_loc4_.attr] == 0)
            {
               alert(458);
               return;
            }
         }
         else if(_loc6_ == 0)
         {
            if(_loc5_[_loc4_.attr] == vo[_loc4_.attr])
            {
               alert(456);
               return;
            }
            if(curr == vo.trainMax)
            {
               alert(457);
               return;
            }
         }
         else if(_loc6_ == -1)
         {
            if(curr == vo.trainMax)
            {
               alert(457);
               return;
            }
         }
         else if(_loc6_ == -2)
         {
            if(curr == vo.trainMax)
            {
               alert(457);
               return;
            }
            _loc2_ = this.btnFast.data.text;
            _loc2_ = _loc2_ == "一键培养" ? "取消" : "一键培养";
            this.btnFast.data.text = _loc2_;
            if(_loc2_ == "取消")
            {
               this.stage.addChild(this.btnFast.buttonmc);
            }
            else
            {
               setBtnRandom();
            }
            _loc4_["text"] = _loc2_;
         }
         _loc4_["type"] = _loc6_;
         this.newDispatchEvent("event-click",_loc4_,_loc6_);
      }
      
      public function setBtnRandom() : void
      {
         this.btnFast.data.text = "一键培养";
         mainPanel.addChild(this.btnFast.buttonmc);
      }
      
      public function get isTrainMax() : Boolean
      {
         return curr == vo.trainMax;
      }
      
      public function get hasProp() : Boolean
      {
         return this.propMessage.propBodys[0].data;
      }
      
      private function get curr() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:ItemVo = data.itemVo.train;
         _loc3_ = 0;
         while(_loc3_ < attrs.length)
         {
            _loc1_ += _loc2_[attrs[_loc3_]];
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
      }
      
      public function update() : void
      {
         if(data)
         {
            updateTrainByItem(data.itemVo);
            if(tabbar)
            {
               this.select(selectIndex);
            }
         }
      }
      
      public function updateTrain(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:String = null;
         var _loc4_:String = null;
         this.updateTrainByItem(data.itemVo);
         this.select(selectIndex);
         clearEffectText();
         for(var _loc5_:String in param1.attrAdd)
         {
            _loc2_ = Number(param1.attrAdd[_loc5_]);
            _loc3_ = _loc2_ > 0 ? "#66FF00" : "#FF0000";
            _loc4_ = (_loc2_ > 0 ? "+" : "") + _loc2_;
            effects[_loc5_].htmlText = TipsManager.selectColor(_loc4_,_loc3_);
         }
      }
      
      private function updateTrainByItem(param1:ItemVo) : void
      {
         var _loc3_:int = param1.step;
         var _loc2_:ItemVo = param1.train;
         vo = ItemVoManager.getIns().getConfigVoById(_loc3_,"FairyTrain") as FairyTrainVo;
         atk.value = _loc2_.atk / vo.atk;
         critical.value = _loc2_.critical / vo.critical;
         hit.value = _loc2_.hit / vo.hit;
         lucky.value = _loc2_.lucky / vo.lucky;
         atk.setText(_loc2_.atk + "/" + vo.atk);
         critical.setText(_loc2_.critical + "/" + vo.critical);
         hit.setText(_loc2_.hit + "/" + vo.hit);
         lucky.setText(_loc2_.lucky + "/" + vo.lucky);
         txtValue.text = FairyManager.getIns().updateTrainByItem(param1);
      }
      
      private function clearEffectText() : void
      {
         for(var _loc1_:String in effects)
         {
            effects[_loc1_].text = "";
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         clearEffectText();
         super.removeFromParent(param1);
         if(tabbar)
         {
            selectIndex = 0;
            select(selectIndex);
            tabbar.reset();
         }
      }
      
      override public function dispose() : void
      {
         if(tipEvent)
         {
            tipEvent.dispose();
            atk.dispose();
            critical.dispose();
            hit.dispose();
            lucky.dispose();
            btnRandom.dispose();
            btnAdd.dispose();
            btnRemove.dispose();
            tabbar.dispose();
            tipEvent = null;
         }
         super.dispose();
      }
   }
}

