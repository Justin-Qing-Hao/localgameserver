package modules.fashion.view
{
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.fashion.model.FashionProxy;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;
   
   public class FashionBaoZhuView extends BasicView implements IClear, IItemVo
   {
      
      protected var panelName:String;
      
      protected var itemCurr:TextItem;
      
      protected var itemBack:TextItem;
      
      protected var maxItem:MaxItem;
      
      protected var txtExp:TextField;
      
      protected var txtMiddle:TextField;
      
      protected var txtBottom:TextField;
      
      protected var pNum:MovieClip;
      
      protected var progress:McProgressBar;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var addExp:int = 0;
      
      protected var canAddItem:Boolean;
      
      protected var oneItemExp:int;
      
      public function FashionBaoZhuView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "baoZhuPanel";
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip(panelName);
         pNum = this.getMc("pNum");
         super.render();
         createView();
      }
      
      protected function createView() : void
      {
         txtExp = createTextField(276,297,162,21,"center",14);
         txtMiddle = createTextField(166,325,373,23,"center",16);
         txtBottom = createTextField(187,495,334,23,"center",16,15553536);
         txtBottom.text = Unify.tip(1159);
         propMessage = createPropBodyMessage(324,352,1);
         itemCurr = new TextItem(0);
         itemBack = new TextItem(1);
         itemCurr.x = 163;
         itemCurr.y = 207;
         itemBack.x = 401;
         itemBack.y = 207;
         this.addChild(itemCurr);
         this.addChild(itemBack);
         progress = this.getMcProgress(this.getMc("progress"));
         createMcNumberBar();
         maxItem = new MaxItem(this.getMc("maxPanel"));
         this.clearData();
      }
      
      protected function createMcNumberBar() : void
      {
         var txt:TextField;
         var numMc:MovieClip;
         var createMcButton:*;
         if(mainPanel["numMc"])
         {
            createMcButton = function(param1:String, param2:MovieClip):McButton
            {
               var _loc3_:McButton = new McButton();
               _loc3_.buttonmc = param2[param1];
               return _loc3_;
            };
            mcNumberBar = new McNumberBar();
            txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
            numMc = mainPanel["numMc"];
            numMc.addChild(txt);
            txt.text = "1";
            mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
            mcNumberBar.addTextItem(txt);
            mcNumberBar.newAddEventListener("change",onTextChange);
         }
      }
      
      protected function onTextChange(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Prop = propMessage.propBodys[0].prop;
         var _loc2_:int = 0;
         if(_loc5_)
         {
            oneItemExp = Number(_loc5_.propVo.attributeV2);
            _loc3_ = mcNumberBar.currentPage;
            _loc4_ = _loc5_.Name;
            _loc2_ = oneItemExp * _loc3_;
            txtMiddle.text = Unify.tip(1158,[_loc3_,_loc4_,_loc2_]);
         }
         else
         {
            txtMiddle.text = "";
         }
         addExp = _loc2_;
         this.updateDate();
      }
      
      public function clearData() : void
      {
         if(pNum)
         {
            pNum.gotoAndStop(Unify.hasP2 ? ClickRoleHead.index + 1 : 3);
            this.removePropBodyAll(propMessage);
            this.resetNumberBar();
            this.updateDate();
            if(maxItem.parent)
            {
               this.removeChild(maxItem);
            }
            if(isMaxLevel)
            {
               this.addChild(maxItem);
            }
         }
      }
      
      private function btnIsGray(param1:Boolean) : void
      {
         this.buttonIsGray(this.getBtn("btnSubmit"),param1);
         this.buttonIsGray(this.getBtn("btnMax"),param1);
      }
      
      private function updateDate() : void
      {
         var _loc1_:int = int(userVo.baoZhu.lv || 0);
         itemCurr.update(_loc1_);
         countExpLevel();
      }
      
      private function countExpLevel() : void
      {
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc13_:int = 0;
         var _loc1_:int = 0;
         var _loc10_:int = bzLevel;
         var _loc8_:int = int(userVo.baoZhu.exp || 0);
         var _loc6_:int = _loc8_ + addExp;
         var _loc4_:Array = FashionProxy.FasExtVo.extractExp;
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc6_ += Number(_loc4_[_loc7_]);
            _loc7_++;
         }
         var _loc3_:int = _loc10_;
         var _loc5_:int = int(_loc4_.length);
         var _loc12_:int = int(_loc4_[_loc10_]);
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc9_ = int(_loc4_[_loc7_]);
            if(_loc6_ >= _loc9_)
            {
               _loc3_ = _loc7_ + 1;
               _loc12_ = int(_loc4_[_loc3_]);
               _loc6_ -= _loc9_;
            }
            _loc7_++;
         }
         var _loc11_:Boolean = false;
         if(_loc3_ >= FashionProxy.FasExtVo.extractLevMax)
         {
            _loc11_ = true;
            _loc3_ = FashionProxy.FasExtVo.extractLevMax;
            txtExp.text = "当前已满级";
            progress.value = 1;
         }
         else
         {
            txtExp.text = _loc6_ + "/" + _loc12_;
            progress.value = _loc6_ / _loc12_;
         }
         if(_loc11_ == true && canAddItem)
         {
            canAddItem = false;
            _loc6_ = int(userVo.baoZhu.exp || 0);
            _loc7_ = 0;
            while(_loc7_ < _loc10_)
            {
               _loc6_ += Number(FashionProxy.FasExtVo.extractExp[_loc7_]);
               _loc7_++;
            }
            _loc2_ = FashionProxy.FasExtVo.extractLevMax - 1;
            _loc13_ = 0;
            _loc7_ = 0;
            while(_loc7_ <= _loc2_)
            {
               _loc13_ += Number(FashionProxy.FasExtVo.extractExp[_loc7_]);
               _loc7_++;
            }
            _loc1_ = Math.ceil((_loc13_ - _loc6_) / oneItemExp);
            mcNumberBar.totalPage = _loc1_;
            mcNumberBar.setCurrentPageAndUpdatePage(_loc1_);
         }
         itemBack.update(_loc3_);
      }
      
      public function get itemVo() : ItemVo
      {
         return null;
      }
      
      public function get bzLevel() : int
      {
         return userVo.baoZhu.lv || 0;
      }
      
      public function get isMaxLevel() : Boolean
      {
         return bzLevel >= FashionProxy.FasExtVo.extractLevMax;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         var _loc2_:Boolean = false;
         if(isMaxLevel)
         {
            this.alert(0,"已经满级");
            return;
         }
         canAddItem = true;
         var _loc3_:Array = FashionProxy.FasExtVo.joinItem;
         if(_loc3_.indexOf(String(param1.id)) >= 0)
         {
            this.removePropBodyAll(propMessage);
            propMessage.propBodys[0].addPropByItemVo(new ItemVo(param1.id,1));
            this.addPropBodyEvent(propMessage);
            mcNumberBar.totalPage = BagModelManager.getIns().getItemNumById(param1.id);
            mcNumberBar.setCurrentPageAndUpdatePage(1);
            this.btnIsGray(false);
         }
         else
         {
            this.alert(1160,"此道具不可用于强化");
         }
      }
      
      public function setNumberMax() : void
      {
         mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
      }
      
      public function get param() : Object
      {
         return {
            "index":ClickRoleHead.index,
            "itemId":propMessage.propBodys[0].prop.ID,
            "num":mcNumberBar.currentPage
         };
      }
      
      protected function resetNumberBar() : void
      {
         mcNumberBar.totalPage = 1;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         this.btnIsGray(true);
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         param1.removeProp();
         resetNumberBar();
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
            itemCurr.removeFromParent(true);
            itemCurr = null;
            if(itemBack)
            {
               itemBack.removeFromParent(true);
               itemBack = null;
            }
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.fashion.model.FashionProxy;
import modules.utils.Unify;

class TextItem extends BasicView
{
   
   public var txtName:TextField;
   
   public var txtAtt1:TextField;
   
   public var txtAtt2:TextField;
   
   public var type:int = 0;
   
   public function TextItem(param1:int)
   {
      super();
      this.type = param1;
      txtName = createTextField(0,0,138,25,"center",18);
      txtAtt1 = createTextField(2,32,133,21,"center",14);
      txtAtt2 = createTextField(2,57,133,21,"center",14);
   }
   
   public function update(param1:int) : void
   {
      setText(param1);
   }
   
   protected function setText(param1:int) : void
   {
      if(param1 >= FashionProxy.FasExtVo.extractLevMax)
      {
         param1 = FashionProxy.FasExtVo.extractLevMax;
      }
      var _loc2_:Array = FashionProxy.FasExtVo.basicAtt;
      var _loc3_:Array = FashionProxy.FasExtVo.suitAtt;
      txtName.text = "宝珠等级Lv." + param1;
      txtAtt1.text = "时装属性加成：" + Unify.round(Number(_loc2_[param1]) * 100) + "%";
      txtAtt2.text = "套装属性加成：" + Unify.round(Number(_loc3_[param1]) * 100) + "%";
   }
}

class MaxItem extends TextItem
{
   
   public var txtMax:TextField;
   
   public function MaxItem(param1:MovieClip)
   {
      super(1);
      txtMax = createTextField(28,196,334,23,"center",20);
      txtMax.text = Unify.tip(1162);
      setText(FashionProxy.FasExtVo.extractLevMax);
      this.addChild(param1);
      param1.addChild(txtName);
      param1.addChild(txtAtt1);
      param1.addChild(txtAtt2);
      param1.addChild(txtMax);
      txtName.x = 145;
      txtAtt1.x = txtAtt2.x = 130;
      txtName.y = 5;
      txtAtt1.y = 37;
      txtAtt2.y = 62;
   }
}
