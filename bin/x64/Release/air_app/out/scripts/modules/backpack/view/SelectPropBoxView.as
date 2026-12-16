package modules.backpack.view
{
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class SelectPropBoxView extends BasicView
   {
      
      private var itemVo:ItemVo;
      
      private var mcNumberBar:McNumberBar;
      
      private var mcNumberBar2:McNumberBar;
      
      private var onePageNum:int = 5;
      
      private var itemIds:Array = [];
      
      private var itemNums:Array = [];
      
      private var currPage:int = 0;
      
      private var light:MovieClip;
      
      private var userChoose:int = -1;
      
      private var txtName:TextField;
      
      private var totalPage:int = 1;
      
      private var selPropBody:PropBody;
      
      public function SelectPropBoxView()
      {
         super();
      }
      
      override protected function render() : void
      {
         tipType = "mall";
         mainPanel = addMovieClipAt("selectPropBox");
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.gotoAndStop(2);
         txtName = this.createTextField(406,361,158,25,"center",18);
         super.render();
      }
      
      public function onMaxClick() : void
      {
         mcNumberBar2.setCurrentPageAndUpdatePage(totalPage);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:RewardVo = null;
         if(propMessage == null)
         {
            propMessage = this.createPropBodyMessage(306,238,5,5,16);
            this.createMcNumberBar();
            this.createMcNumberBar2();
         }
         selPropBody = null;
         itemVo = param1 as ItemVo;
         totalPage = itemVo.count;
         var _loc3_:PropVo = ItemVoManager.getIns().getConfigVoById(itemVo.id) as PropVo;
         var _loc4_:Array = _loc3_.attributeV1.split(";");
         itemIds.length = 0;
         itemNums.length = 0;
         for each(var _loc2_:int in _loc4_)
         {
            _loc5_ = Unify.vo(_loc2_,"Reward") as RewardVo;
            itemIds = itemIds.concat(_loc5_.itemIds);
            itemNums = itemNums.concat(_loc5_.itemNums);
         }
         mcNumberBar.setTotalPageUpdate(itemIds.length,onePageNum);
         mcNumberBar.reset();
         mcNumberBar2.setTotalPageUpdate(totalPage,1);
         mcNumberBar2.reset();
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         currPage = int(param1.data) - 1;
         this.updateItem();
         this.selectProp();
      }
      
      private function createMcNumberBar2() : void
      {
         mcNumberBar2 = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar2.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar2.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar2.addTextItem(_loc2_);
         mcNumberBar2.setCurrentPageAndUpdatePage(totalPage);
         mcNumberBar2.newAddEventListener("change",onChange2);
      }
      
      private function onChange2(param1:MoonEvent) : void
      {
         updateNumShow();
      }
      
      private function updateItem() : void
      {
         var _loc5_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc5_];
            _loc3_.removeIcon();
            _loc4_ = _loc5_ + currPage * onePageNum;
            if(_loc4_ < itemIds.length)
            {
               _loc1_ = int(itemIds[_loc4_]);
               _loc2_ = int(itemNums[_loc4_]);
               _loc3_.data = _loc4_;
               _loc3_.addPropByItemVo(new ItemVo(_loc1_,_loc2_));
               this.setShopLabel(_loc3_);
            }
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      private function setShopLabel(param1:PropBody) : void
      {
         var _loc5_:Object = null;
         var _loc3_:String = null;
         var _loc2_:MovieClip = null;
         var _loc4_:Prop = param1.prop;
         if(_loc4_)
         {
            _loc5_ = {
               "type_name":"",
               "sell_subType":_loc4_.ID,
               "type_value":0
            };
            if(_loc4_.propType == 1030)
            {
               _loc5_.type_name = "wing";
            }
            if(_loc4_.propType == 1046)
            {
               _loc5_.type_name = "halo";
            }
            _loc3_ = ShopMallManager.getIns().isCanBuy(_loc5_,false);
            if(_loc3_ == "noBuy")
            {
               _loc2_ = MaterialManager.getIns().getMovieClip("shopLabel");
               _loc2_.name = "shopLabel";
               _loc2_.gotoAndStop(10);
               param1.addIcon(_loc2_,-5,-5);
            }
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            if(param1.type == "mouseOver")
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
            }
            else
            {
               userChoose = int(_loc2_.data);
               this.addSelect(_loc2_);
            }
         }
      }
      
      protected function addSelect(param1:PropBody) : void
      {
         if(param1.prop)
         {
            if(param1.data == userChoose)
            {
               propMessage.addChild(light);
               light.x = param1.x;
               light.y = param1.y;
               selPropBody = param1;
               updateNumShow();
            }
         }
      }
      
      private function updateNumShow() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         if(selPropBody)
         {
            _loc1_ = selPropBody.prop.itemVo.count * mcNumberBar2.currentPage;
            _loc2_ = selPropBody.prop.Name + "x" + _loc1_;
            txtName.htmlText = "你已选择" + TipsManager.selectColor(_loc2_,"#FF4526");
         }
      }
      
      protected function selectProp() : void
      {
         if(propMessage.contains(light))
         {
            propMessage.removeChild(light);
         }
         for each(var _loc1_:PropBody in propMessage.propBodys)
         {
            this.addSelect(_loc1_);
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         super.removeFromParent(param1);
         if(txtName)
         {
            txtName.text = "";
            userChoose = -1;
         }
      }
      
      public function get selectIndex() : int
      {
         return userChoose;
      }
      
      public function get param() : Object
      {
         var _loc1_:int = mcNumberBar2.currentPage;
         return {
            "count":_loc1_,
            "id":itemVo.id,
            "userChoose":userChoose
         };
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            this.removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

