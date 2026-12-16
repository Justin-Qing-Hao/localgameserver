package modules.addFriend.view
{
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class FriendRequestView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array;
      
      private var datas:Array = [];
      
      public function FriendRequestView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("friendRequest");
         super.render();
         listNum = 6;
         createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this,177,177 + _loc2_ * 45,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
         var _loc2_:Item = param1.currentTarget as Item;
         datas.splice(datas.indexOf(_loc2_.data),1);
         updateViewer(current);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         total = datas.length;
         showList();
      }
      
      private function showList() : void
      {
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,460);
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
         var _loc3_:Item = null;
         var _loc2_:int = param1;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc4_ = _loc5_ + (param1 - 1) * listNum;
            if(_loc4_ < datas.length)
            {
               _loc3_ = items[_loc5_];
               _loc3_.visible = true;
               _loc3_.setData(datas[_loc4_]);
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.Sprite;
import flash.events.MouseEvent;
import modules.basic.BasicListItem;
import modules.utils.CreateComponent;
import modules.utils.ManHead;
import org.moon.basic.BasicUI;

class Item extends BasicListItem
{
   
   private var head:ManHead;
   
   public var uid:Number;
   
   public var data:Object;
   
   public function Item(param1:Sprite, param2:Number, param3:Number, param4:String = null)
   {
      super(param1,param2,param3,param4);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("friendItem");
      txtName = createTextField(38,11,116,25,"left",18,0);
      txtLevel = createTextField(205,11,58,25,"center",18);
      txtFight = createTextField(302,11,113,25,"center",18);
      head = new ManHead();
      head.size = 36;
      head.x = 0;
      head.y = 4.5;
      head.scaleX = head.scaleY = 0.6;
      mask = BasicUI.getCircle(18,0,head.x + 18,head.y + 18);
      this.addChild(mask);
      this.addChild(head);
      head.mask = mask;
      getBtn("btnSure").addEventListener("click",onClick);
      getBtn("btnCancel").addEventListener("click",onClick);
   }
   
   override public function setData(param1:Object) : void
   {
      this.data = param1;
      var _loc2_:Object = JSON.parse(String(param1));
      setName(_loc2_.name);
      txtLevel.text = _loc2_.level;
      txtFight.text = _loc2_.power;
      uid = _loc2_.uid;
      CreateComponent.getRoleHead(head,_loc2_.charId);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "targetId":uid,
         "isAgree":0
      };
      if(param1.currentTarget.name == "btnSure")
      {
         _loc2_.isAgree = 1;
      }
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   override public function dispose() : void
   {
      if(head)
      {
         head.removeFromParent(true);
         head = null;
         getBtn("btnSure").removeEventListener("click",onClick);
         getBtn("btnCancel").removeEventListener("click",onClick);
      }
      super.dispose();
   }
}
