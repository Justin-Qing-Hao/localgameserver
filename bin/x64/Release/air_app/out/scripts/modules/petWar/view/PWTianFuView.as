package modules.petWar.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   
   public class PWTianFuView extends PWFuLuView
   {
      
      public function PWTianFuView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initView();
         super.render();
      }
      
      override protected function initView() : void
      {
         mainPanel = addMovieClip("petTianFuPanel");
         this.createItem();
         txtTitle = this.createTextField(419,298,90,25,"center",18);
         txtTitle.text = "天赋";
         this.createTitleText(242,524,428,"",1198);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         tabbar.buttonmcs[1].visible = false;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
      }
      
      override protected function createItem() : void
      {
         onePageNum = 12;
         propMessage = this.createPropBodyMessage(245,338,onePageNum,6,17,17);
         bodyMessage = this.createPropBodyMessage(433,156,1);
         var _loc1_:Array = getItemVos();
         this.setItemVosAndPos(_loc1_,469,483);
         this.updateBody();
      }
      
      override public function getItemVos() : Array
      {
         var _loc1_:ItemVo = null;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc5_:Array = getBody();
         var _loc4_:IIterator = BagModelManager.getIns().petBtlTianFus.iterator;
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
      
      override protected function clickBodyProp(param1:ItemVo, param2:int) : void
      {
         var _loc3_:Array = getBody();
         if(param2 == 1)
         {
            _loc3_[0] = param1.id;
         }
         else
         {
            _loc3_.splice(_loc3_.indexOf(param1.id),1);
         }
         this.newDispatchEvent("change",{"itemList":_loc3_});
      }
      
      override public function getBody() : Array
      {
         return PetWarProxy.serverData.pet.btlTianFu || [];
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

