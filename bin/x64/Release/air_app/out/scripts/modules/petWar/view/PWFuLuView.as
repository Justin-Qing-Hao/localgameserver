package modules.petWar.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicBagView;
   import modules.petWar.model.PetWarProxy;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PWFuLuView extends BasicBagView
   {
      
      protected var tabbar:McTabBar;
      
      protected var txtTitle:TextField;
      
      protected var bodyMessage:PropMessage;
      
      public function PWFuLuView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initView();
         super.render();
      }
      
      protected function initView() : void
      {
         mainPanel = addMovieClip("petFuLuPanel");
         this.createItem();
         txtTitle = this.createTextField(419,289,90,25,"center",18);
         txtTitle.text = "宝符";
         this.createTitleText(263,510,428,"",1197);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         tabbar.buttonmcs[1].visible = false;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
      }
      
      protected function createItem() : void
      {
         onePageNum = 12;
         propMessage = this.createPropBodyMessage(253,329,onePageNum,6,17,17);
         bodyMessage = this.createPropBodyMessage(253,171,6,6,17);
         var _loc1_:Array = getItemVos();
         this.setItemVosAndPos(_loc1_,478,470);
         this.updateBody();
      }
      
      public function getItemVos() : Array
      {
         var _loc1_:ItemVo = null;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc5_:Array = getBody();
         var _loc4_:IIterator = BagModelManager.getIns().petBtlFuLus.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc1_ = _loc4_.next() as ItemVo;
            _loc3_ = new ItemVo(_loc1_.id,_loc1_.count);
            if(_loc5_.indexOf(_loc3_.id) >= 0)
            {
               _loc3_.count--;
            }
            if(_loc3_.count > 0)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getBody() : Array
      {
         return PetWarProxy.serverData.pet.btlTally;
      }
      
      public function update() : void
      {
         this.updateBody();
         this.itemVos = getItemVos();
         this.updateViewer(recordPage);
      }
      
      protected function updateBody() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         var _loc3_:Array = getBody();
         this.removePropBodyAll(bodyMessage);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(_loc2_ < bodyMessage.propBodys.length)
            {
               _loc1_ = bodyMessage.propBodys[_loc2_];
               _loc1_.addPropByItemVo(new ItemVo(_loc3_[_loc2_],1));
            }
            _loc2_++;
         }
         this.addPropBodyEvent(bodyMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            TipsManager.getIns().removeTips();
            if(_loc2_.parent == propMessage)
            {
               this.clickBodyProp(_loc2_.prop.itemVo,1);
            }
            else
            {
               this.clickBodyProp(_loc2_.prop.itemVo,-1);
            }
         }
      }
      
      protected function clickBodyProp(param1:ItemVo, param2:int) : void
      {
         var _loc3_:Array = getBody();
         if(param2 == 1)
         {
            if(_loc3_.length >= 6)
            {
               this.alert(0,"上阵宝符已满");
               return;
            }
            if(_loc3_.indexOf(param1.id) != -1)
            {
               this.alert(0,"不可上阵同样宝符");
               return;
            }
            _loc3_.push(param1.id);
         }
         else
         {
            _loc3_.splice(_loc3_.indexOf(param1.id),1);
         }
         this.newDispatchEvent("change",{"itemList":_loc3_});
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

