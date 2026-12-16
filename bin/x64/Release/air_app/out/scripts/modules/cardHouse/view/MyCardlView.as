package modules.cardHouse.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.CardHouseManager;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.cardHouse.model.CardItemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class MyCardlView extends BasicViewNumPageNextPrev
   {
      
      private var tabbar:McTabBar;
      
      private var moreMcBtn:McMoreButton;
      
      private var txtMoney:TextField;
      
      private var items:Array = [];
      
      private var bm:BagModelManager = BagModelManager.getIns();
      
      private var cardItems:Array;
      
      public function MyCardlView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("cardPanel");
         super.render();
         this.tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"]);
         this.tabbar.tabbarIndex = 0;
         moreMcBtn = createMcMoreButton("btn_gx");
         moreMcBtn.currentPage = 1;
         this.txtMoney = this.createTextField(41,560,153,25,"left",18);
         this.createItem();
         this.updateMoney();
         this.setData();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,-20,0,69,118);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function refreshData() : void
      {
         cardItems = CardHouseManager.getIns().getCardData(tabbar.tabbarIndex,moreMcBtn.currentPage);
         updateViewer(current);
         updateMoney();
      }
      
      protected function setData() : void
      {
         if(tabbar && moreMcBtn)
         {
            cardItems = CardHouseManager.getIns().getCardData(tabbar.tabbarIndex,moreMcBtn.currentPage);
            total = cardItems.length;
            this.textColor = 16777215;
            this.showList();
         }
      }
      
      private function showList() : void
      {
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(460,556);
            }
         }
         updateNextPage();
      }
      
      override protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage;
            super.updateNextPage();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:CardItemVo = null;
         var _loc3_:Item = null;
         param1--;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc4_ = _loc5_ + listNum * param1;
            _loc2_ = cardItems[_loc4_];
            if(_loc2_)
            {
               _loc3_ = items[_loc5_];
               _loc3_.setData(_loc2_);
               _loc3_.visible = true;
            }
            _loc5_++;
         }
         var _loc6_:TextField = this.getChildByName("localCardEmpty");
         if(!_loc6_)
         {
            _loc6_ = this.createTextField(60,250,820,90,"center",18,16777215);
            _loc6_.name = "localCardEmpty";
            _loc6_.multiline = true;
            _loc6_.wordWrap = true;
            _loc6_.text = "此分类暂无已拥有的招妖幡。\n取消“已拥有”可查看全部；获得对应道具后激活。";
         }
         _loc6_.visible = this.cardItems.length == 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage = 1;
         }
         setData();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         moreMcBtn.currentPage = 1 - moreMcBtn.currentPage;
         setData();
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = "仙魄：" + Unify.fairyMoney;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.ExtractConsumeVo;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.cardHouse.model.CardItemVo;
import modules.utils.IconLoad;
import modules.utils.prop.PropColor;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;
import org.moon.sun.McProgressBar;

class Item extends BasicView implements IData
{
   
   private var mcBtn:McMoreButton;
   
   private var cardItemVo:CardItemVo;
   
   private var isActivate:int;
   
   private var progress:McProgressBar;
   
   private var txtLevel:TextField;
   
   private var txtNumber:TextField;
   
   private var txtName:TextField;
   
   private var txtExp:TextField;
   
   private var txtMoney:TextField;
   
   private var iconLoad:IconLoad;
   
   private var iconContainer:MovieClip;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("cardItem");
      this.addChild(this.mainPanel);
      this.createText();
      this.mcBtn = this.createMcMoreButton("btn");
      this.progress = this.getMcProgress(mainPanel["progress"]);
      this.progress.value = 0;
      iconLoad = new IconLoad();
      iconContainer = mainPanel["iconContainer"];
      iconContainer.addChild(iconLoad);
      iconContainer.addEventListener("mouseOver",onOver);
   }
   
   private function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().ShowObjectTips(cardItemVo,iconContainer);
   }
   
   private function createText() : void
   {
      this.txtLevel = this.createTextField(23,22,40,23,"left",16,16777215);
      this.txtNumber = this.createTextField(136,25,24,23,"center",16,16777215);
      this.txtName = this.createTextField(43,107,99,23,"center",16,16763904,true);
      this.txtExp = this.createTextField(43,128,99,20,"center",14,16777215);
      this.txtMoney = this.createTextField(43,147,99,23,"center",16,16777215);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      this.cardItemVo = param1 as CardItemVo;
      this.txtName.text = cardItemVo.cardVo.name;
      this.txtName.textColor = PropColor.getColorType(cardItemVo.cardVo.quality).color;
      this.mcBtn.buttonmc.visible = true;
      this.imageIsGray(this,false);
      this.mcBtn.buttonIsEnabled(true);
      this.txtMoney.text = "";
      iconLoad.loadByResource(cardItemVo.cardVo.resourcesId,"icon1");
      var _loc4_:ExtractConsumeVo = new ExtractConsumeVo(cardItemVo.cardVo);
      this.txtNumber.text = cardItemVo.cardVo.token + "";
      this.txtLevel.text = cardItemVo.cardVo.level + "阶";
      if(_loc4_.hasMoney("fairyMoney"))
      {
         this.txtMoney.text = "仙魄:" + _loc4_.getMoney("fairyMoney");
      }
      if(cardItemVo.cardItemVo)
      {
         isActivate = 2;
         mcBtn.currentPage = 1;
         _loc2_ = int(cardItemVo.propItemVo ? cardItemVo.propItemVo.count : 0);
         if(cardItemVo.cardNextVo)
         {
            _loc4_ = new ExtractConsumeVo(cardItemVo.cardNextVo);
            _loc3_ = _loc4_.getItemNumber();
            this.progress.value = _loc2_ / _loc3_;
            this.txtExp.text = _loc2_ + "/" + _loc3_;
            if(_loc4_.hasMoney("fairyMoney"))
            {
               this.txtMoney.text = "仙魄:" + _loc4_.getMoney("fairyMoney");
            }
            if(_loc2_ < _loc3_)
            {
               this.mcBtn.buttonIsEnabled(false);
            }
         }
         else
         {
            this.progress.value = 1;
            this.txtExp.text = "满级";
            this.mcBtn.buttonmc.visible = false;
         }
      }
      else if(cardItemVo.propItemVo)
      {
         isActivate = 1;
         mcBtn.currentPage = 0;
         this.txtExp.text = cardItemVo.propItemVo.count + "/1";
         this.progress.value = cardItemVo.propItemVo.count / 1;
      }
      else
      {
         this.mcBtn.buttonmc.visible = false;
         this.txtExp.text = "1/0";
         this.progress.value = 0;
         this.imageIsGray(this,true);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"cardId":cardItemVo.cardVo.originalCardId});
   }
   
   override public function dispose() : void
   {
      if(iconLoad)
      {
         iconContainer.removeEventListener("mouseOver",onOver);
         iconLoad.removeFromParent(true);
         removeMcBtnEvent(mcBtn);
         mcBtn.dispose();
         progress.dispose();
         iconLoad = null;
         mcBtn = null;
         progress = null;
      }
      super.dispose();
   }
}
