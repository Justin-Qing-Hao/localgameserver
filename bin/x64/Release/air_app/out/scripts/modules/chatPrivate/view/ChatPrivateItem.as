package modules.chatPrivate.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.ManHead;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ChatPrivateItem extends ChatPrivateBasic
   {
      
      private var removeBtn:McButton;
      
      private var itemBtn:McButton;
      
      private var nameTxt:TextField;
      
      private var numTxt:TextField;
      
      private var _index:int = -1;
      
      private var _messages:Array = [];
      
      private var head:IconLoad;
      
      private var headWidth:int = 36;
      
      private var red:Sprite;
      
      public function ChatPrivateItem()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chatPrivate";
         mainPanel = getMovieClip("chatItem");
         this.addChild(mainPanel);
         itemBtn = createMcButton("btn_item");
         removeBtn = createMcButton("btn_remove");
         itemBtn.newRemoveEventListener("event-down",onMoonHandler);
         itemBtn.newAddEventListener("event-up",onMoonHandler);
         this.addEventListener("mouseOver",onMouseOver);
         nameTxt = createTextField(3,8,140,22,"left",16,0,false);
         numTxt = createTextField(142,11,21,19,"center",12,16777215,false);
         red = BasicUI.getCircle(4,16711680,40,5);
         showNum();
         showNumX(0);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_ == itemBtn)
         {
            this.newDispatchEvent("event-click",this);
         }
         else
         {
            this.newDispatchEvent("change",this);
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.stage.addEventListener("mouseMove",onMouseMove);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         if(this.mouseX < 0 || this.mouseY < 0 || this.mouseX > this.width || this.mouseY > this.height)
         {
            onMouseOut();
         }
         else
         {
            showNumX(1);
         }
      }
      
      protected function onMouseOut() : void
      {
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onMouseMove);
            showNumX(0);
         }
      }
      
      private function showNumX(param1:int = 0) : void
      {
         removeBtn.buttonmc.alpha = param1;
      }
      
      override public function update() : void
      {
         var _loc1_:String = product.friendVo.name;
         nameTxt.text = Unify.getSimpleString(_loc1_,6);
         head = createHead(product.friendVo.charId);
         mainPanel.addChild(head);
         head.x = head.y = 3;
         nameTxt.x = headWidth + 6;
      }
      
      private function createHead(param1:Number) : IconLoad
      {
         var _loc2_:ManHead = new ManHead();
         _loc2_.scaleX = _loc2_.scaleY = 0.6;
         CreateComponent.getRoleHead(_loc2_,param1);
         return _loc2_;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public function get p() : ChatPrivateProduct
      {
         return product;
      }
      
      public function removeBtnEvent() : void
      {
         if(itemBtn.isButtonModel == true)
         {
            itemBtn.isButtonModel = false;
            itemBtn.removeEvent();
            itemBtn.buttonmc.gotoAndStop(3);
         }
      }
      
      public function addBtnEvent() : void
      {
         if(itemBtn.isButtonModel == false)
         {
            itemBtn.isButtonModel = true;
            itemBtn.removeEvent();
            itemBtn.addEvent();
            itemBtn.buttonmc.gotoAndStop(1);
         }
      }
      
      public function hasNext() : Boolean
      {
         return _messages.length > 0;
      }
      
      public function getNext() : Object
      {
         var _loc1_:Object = {"content":_messages.splice(0,1)[0]};
         _loc1_.name = product.friendVo.name;
         _loc1_.uid = product.friendVo.uid;
         _loc1_.charId = product.friendVo.charId;
         showNum();
         return _loc1_;
      }
      
      public function push(param1:Object) : void
      {
         _messages.push(param1);
         showNum();
      }
      
      private function showNum() : void
      {
         if(_messages.length > 0)
         {
            this.addChild(red);
         }
         else if(this.contains(red))
         {
            this.removeChild(red);
         }
      }
      
      override public function dispose() : void
      {
      }
   }
}

