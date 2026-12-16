package modules.refine.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquExtractItemVo;
   import models.vo.refine.EquExtractVo;
   import modules.basic.BasicBagView;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McProgressRectBar;
   
   public class ExtractView extends AbcRefineView
   {
      
      private var txtLevel0:TextField;
      
      private var txtAttr0:TextField;
      
      private var txtLevel1:TextField;
      
      private var txtAttr1:TextField;
      
      private var txtExp:TextField;
      
      private var txtTip:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      private var bagView:BasicBagView;
      
      private var progress:McProgressBar;
      
      private var equExtractVo:EquExtractVo;
      
      private var addExp:int;
      
      private var oneItemExp:int;
      
      private var canAddItem:Boolean;
      
      private var extractMax:MovieClip;
      
      private var currPage:int = -1;
      
      public function ExtractView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("extractPanel");
         super.render();
         progress = new McProgressRectBar();
         progress.progressmc = this.getMc("progress");
         progress.value = 0;
         extractMax = this.getMc("extractMax");
         this.createProp();
         this.createMcNumberBar();
         this.createBagView();
         this.createText();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(811);
      }
      
      private function createText() : void
      {
         txtLevel0 = this.createTextField(127,231,136,25,"center",18);
         txtAttr0 = this.createTextField(142,267,136,25,"center",18);
         txtLevel1 = this.createTextField(350,231,136,25,"center",18);
         txtAttr1 = this.createTextField(368,266,136,25,"center",18);
         txtExp = this.createTextField(256,307,136,21,"center",14);
         txtTip = this.createTextField(178,342,288,23,"center",16);
      }
      
      private function createBagView() : void
      {
         bagView = new BasicBagView();
         bagView.move(538,152);
         bagView.newAddEventListener("event-click",onBagToView);
         this.addChild(bagView);
         bagView.createBag(20,4);
         this.updateBag();
      }
      
      private function onBagToView(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = null;
         var _loc5_:ItemVo = null;
         canAddItem = true;
         var _loc4_:int = int(itemVo.extract.level || 0);
         var _loc3_:int = this.equExtractVo.extractLevMax;
         if(_loc4_ < _loc3_)
         {
            this.removePBEvent(_loc2_);
            _loc2_ = propMessage.propBodys[1];
            _loc5_ = param1.data as ItemVo;
            _loc2_.addPropByItemVo(new ItemVo(_loc5_.id,0));
            mcNumberBar.totalPage = _loc5_.count;
            mcNumberBar.setCurrentPageAndUpdatePage(1);
            this.setButton(true);
            this.addPBEvent(_loc2_);
         }
         else
         {
            this.alertMaxTips();
         }
      }
      
      public function alertMaxTips() : void
      {
         var _loc1_:String = this.levelMaxName;
         var _loc2_:String = Unify.tip(810,_loc1_ == "-1" ? null : _loc1_);
         if(itemVo.extract.level < this.equExtractVo.extractLevMax)
         {
            this.alert(0,_loc2_);
         }
         else
         {
            this.alert(1007);
         }
      }
      
      private function setButton(param1:Boolean) : void
      {
         mcNumberBar.visible = param1;
         this.getBtn("btnMax").visible = param1;
         this.buttonIsGray(this.getBtn("btnSumbit"),!param1);
      }
      
      public function setPropMax() : void
      {
         mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
      }
      
      public function updateBag() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Number = NaN;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc4_:Array = Unify.vos("EquExtractItem");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = Number(_loc4_[_loc5_].id);
            _loc3_ = BagModelManager.getIns().commonItems.getItemById(_loc1_);
            if(_loc3_)
            {
               _loc2_.push(_loc3_);
            }
            _loc5_++;
         }
         bagView.setItemVosAndPos(_loc2_,134,326);
         if(currPage > 0)
         {
            bagView.updateCurrPage(currPage);
            currPage = -1;
         }
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         mcNumberBar.move(210,439);
         mcNumberBar.createMaterialSkin();
         mcNumberBar.newAddEventListener("change",onChange);
         this.addChild(mcNumberBar);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc5_:EquExtractItemVo = null;
         if(propMessage.propBodys[1].prop)
         {
            _loc2_ = Number(param1.data);
            _loc4_ = propMessage.propBodys[1].prop.ID;
            _loc3_ = propMessage.propBodys[1].prop.Name;
            _loc5_ = Unify.vo(_loc4_,"EquExtractItem");
            oneItemExp = _loc5_.addExp;
            addExp = _loc5_.addExp * _loc2_;
            txtTip.text = Unify.tip(808,[_loc2_,_loc3_,addExp]);
            this.countExpLevel();
         }
      }
      
      private function countExpLevel() : void
      {
         var _loc12_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = int(itemVo.extract.level || 0);
         var _loc10_:int = (itemVo.extract.exp || 0) + addExp;
         _loc12_ = 0;
         while(_loc12_ < _loc3_)
         {
            _loc10_ += Number(this.equExtractVo.extractExp[_loc12_]);
            _loc12_++;
         }
         var _loc7_:int = _loc3_;
         var _loc8_:Array = this.equExtractVo.extractExp;
         var _loc9_:int = int(_loc8_.length);
         var _loc6_:int = int(_loc8_[_loc3_]);
         _loc12_ = 0;
         while(_loc12_ < _loc9_)
         {
            _loc2_ = int(_loc8_[_loc12_]);
            if(_loc10_ >= _loc2_)
            {
               _loc7_ = _loc12_ + 1;
               _loc6_ = int(_loc8_[_loc7_]);
               _loc10_ -= _loc2_;
            }
            _loc12_++;
         }
         var _loc5_:Boolean = false;
         if(_loc7_ >= equExtractVo.extractLevMax)
         {
            _loc5_ = true;
            _loc7_ = equExtractVo.extractLevMax;
            txtExp.text = "当前已满级";
            progress.value = 1;
         }
         else
         {
            txtExp.text = _loc10_ + "/" + _loc6_;
            progress.value = _loc10_ / _loc6_;
         }
         if(_loc5_ == true && canAddItem)
         {
            canAddItem = false;
            _loc10_ = int(itemVo.extract.exp);
            _loc12_ = 0;
            while(_loc12_ < _loc3_)
            {
               _loc10_ += Number(this.equExtractVo.extractExp[_loc12_]);
               _loc12_++;
            }
            _loc4_ = this.equExtractVo.extractLevMax - 1;
            _loc11_ = 0;
            _loc12_ = 0;
            while(_loc12_ <= _loc4_)
            {
               _loc11_ += Number(this.equExtractVo.extractExp[_loc12_]);
               _loc12_++;
            }
            _loc1_ = Math.ceil((_loc11_ - _loc10_) / oneItemExp);
            mcNumberBar.totalPage = _loc1_;
            mcNumberBar.setCurrentPageAndUpdatePage(_loc1_);
         }
         txtLevel1.text = "精炼等级" + _loc7_;
         txtAttr1.text = "所有宝石加成" + Math.round(equExtractVo.atk[_loc7_] * 100) + "%";
      }
      
      private function createProp() : void
      {
         onePageNum = 2;
         propMessage = createPropBodyMessage(287,143,onePageNum,1,0,168);
      }
      
      override protected function showProp() : void
      {
         if(itemVo == null)
         {
            return;
         }
         this.removePropBodyAll(propMessage);
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.addPropByItemVo(itemVo);
         this.addPropBodyEvent(propMessage);
         this.setTextExp();
         this.updateBag();
         this.removeProp(null);
         this.checkMaxLevel();
      }
      
      private function setTextExp() : void
      {
         var _loc3_:int = int(itemVo.extract.level || 0);
         var _loc2_:int = int(itemVo.extract.exp || 0);
         var _loc5_:EquExtractVo = Unify.vo(itemVo.configVo.equExtractId,"EquExtract");
         var _loc1_:int = int(_loc5_.extractExp[_loc3_]);
         txtLevel0.text = "精炼等级" + _loc3_;
         txtLevel1.text = "精炼等级" + _loc3_;
         txtAttr0.text = "所有宝石加成" + Math.round(_loc5_.atk[_loc3_] * 100) + "%";
         txtAttr1.text = "所有宝石加成" + Math.round(_loc5_.atk[_loc3_] * 100) + "%";
         txtExp.text = _loc2_ + "/" + _loc1_;
         var _loc4_:Number = _loc2_ / _loc1_;
         progress.value = _loc4_;
         this.equExtractVo = _loc5_;
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            _loc3_ = _loc2_.prop.itemVo;
            if(_loc2_.prop.propVo)
            {
               TipsManager.getIns().removeTips();
               this.removeProp(_loc2_);
            }
         }
         else if(_loc2_.prop && param1.type == "mouseOver")
         {
            showTipsManager(_loc2_);
         }
      }
      
      protected function removeProp(param1:PropBody) : void
      {
         if(param1)
         {
            this.removePBEvent(param1);
            param1.removeProp();
         }
         this.txtTip.text = "";
         this.setButton(false);
         this.addExp = 0;
         this.countExpLevel();
      }
      
      public function get param() : Object
      {
         var _loc1_:int = propMessage.propBodys[1].prop.ID;
         return {
            "entityId":itemVo.entityId,
            "itemId":_loc1_,
            "count":mcNumberBar.currentPage
         };
      }
      
      public function getMaxMoreExp() : int
      {
         var _loc5_:int = 0;
         currPage = bagView.currPage;
         var _loc1_:int = int(itemVo.extract.level || 0);
         var _loc4_:int = (itemVo.extract.exp || 0) + addExp;
         var _loc2_:int = this.equExtractVo.extractLevMax - 1;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ <= _loc2_)
         {
            _loc6_ += Number(this.equExtractVo.extractExp[_loc5_]);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc1_)
         {
            _loc4_ += Number(this.equExtractVo.extractExp[_loc5_]);
            _loc5_++;
         }
         return int(_loc4_ - _loc6_);
      }
      
      protected function checkMaxLevel() : void
      {
         extractMax.visible = isMaxLevel;
         this.addChild(extractMax);
      }
      
      public function get isMaxLevel() : Boolean
      {
         var _loc1_:int = int(itemVo.extract.level || 0);
         var _loc2_:int = this.equExtractVo.extractLevMax;
         return _loc1_ == _loc2_;
      }
      
      public function get levelMaxName() : String
      {
         var _loc2_:String = "-1";
         var _loc1_:int = int(this.equExtractVo.dungeonId[this.equExtractVo.extractLevMax]);
         if(_loc1_ > 0)
         {
            _loc2_ = ItemVoManager.getIns().getLevelConfigName(_loc1_);
         }
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         txtLevel0 = null;
         txtAttr0 = null;
         txtLevel1 = null;
         txtAttr1 = null;
         txtExp = null;
         txtTip = null;
         equExtractVo = null;
         if(mcNumberBar)
         {
            mcNumberBar.removeFromParent(true);
            bagView.removeFromParent(true);
            progress.dispose();
         }
         mcNumberBar = null;
         bagView = null;
         progress = null;
         super.dispose();
      }
   }
}

