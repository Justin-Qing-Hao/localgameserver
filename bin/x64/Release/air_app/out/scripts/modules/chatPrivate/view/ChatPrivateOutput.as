package modules.chatPrivate.view
{
   import com.ywxgame.utils.StringFilter;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.chat.utils.RTF.RichTextField;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.ManHead;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.basic.BasicUI;
   import org.moon.utils.Scale9Image;
   
   public class ChatPrivateOutput extends ChatPrivateInput
   {
      
      private var background1:Scale9Image;
      
      private var scrollBar:ScrollBar;
      
      public var txt:TextField;
      
      private var frontsColor:Array = new Array("#00FF00","#FFFF00","#00FF00","#FF0000");
      
      private var container:Sprite;
      
      private var icon:IconLoad;
      
      private var txtHeight:Number = 5;
      
      private const TXT_WIDTH:int = 385;
      
      private const TXT_HEIGHT:int = 250;
      
      private var headWidth:int = 36;
      
      private var txtName:TextField;
      
      public function ChatPrivateOutput()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chatPrivate";
         background1 = new Scale9Image(getMovieClip("outputPanel"));
         this.addChild(background1);
         txtName = createTextField(10,-30,242,25,"left",18);
         container = new Sprite();
         container.graphics.drawRect(0,0,385,250);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,393,0,385,250,null,false);
         scrollBar.isAutoBottom = true;
         this.addChild(scrollBar);
      }
      
      override public function update() : void
      {
         var _loc1_:String = product.friendVo.name;
         txtName.text = Unify.getSimpleString(_loc1_,6);
      }
      
      protected function getThinBitmap() : Bitmap
      {
         var _loc2_:Sprite = BasicUI.getRect(20,1);
         var _loc1_:Bitmap = new Bitmap(BasicUI.getBitmapData(_loc2_));
         _loc1_.alpha = 0.1;
         return _loc1_;
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      private function refreshData(param1:String) : String
      {
         return StringFilter.filterChatContent(param1);
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc9_:Scale9Image = null;
         var _loc3_:Sprite = new Sprite();
         container.addChild(_loc3_);
         var _loc2_:RichTextField = new RichTextField();
         _loc2_.setSize(295,60);
         _loc3_.addChild(_loc2_);
         _loc2_.html = true;
         setTextFormat(_loc2_);
         var _loc5_:String = frontsColor[0];
         if(param1.uid == GameData.uid)
         {
            _loc5_ = frontsColor[1];
         }
         var _loc7_:XML = new XML(refreshData(param1.content));
         _loc2_.importXML(_loc7_);
         _loc2_.message2 = param1.uid + "\n" + "私聊" + "\n" + param1.name + "\n" + _loc2_.textfield.text;
         var _loc6_:Number = _loc2_.textfield.textWidth + 20;
         var _loc10_:Number;
         var _loc4_:Number = _loc10_ = _loc2_.textfield.textHeight + 20;
         var _loc8_:IconLoad = createHead(param1.charId);
         _loc3_.addChild(_loc8_);
         if(param1.uid == GameData.uid)
         {
            _loc9_ = new Scale9Image(getBitmap("my_bg"));
            _loc3_.x = 385 - _loc6_;
            _loc8_.x = _loc6_ - _loc8_.width - 2;
            _loc9_.x = _loc2_.x = -(headWidth + 4);
            _loc2_.x += 6;
         }
         else
         {
            _loc9_ = new Scale9Image(getBitmap("friend_bg"));
            _loc9_.x = _loc2_.x = headWidth + 4;
            _loc2_.x += 6;
            _loc2_.callBack2 = onClickText;
         }
         _loc9_.y = _loc2_.y;
         _loc2_.y += 7;
         _loc9_.width = _loc6_;
         _loc9_.height = _loc10_;
         _loc2_.setSize(295,_loc9_.height);
         _loc3_.addChildAt(_loc9_,0);
         _loc3_.y = txtHeight;
         txtHeight = _loc3_.y + _loc4_ + 10;
         delete param1["content"];
      }
      
      private function onClickText(param1:Object) : void
      {
         var data:Object = param1;
         var txt:RichTextField = data as RichTextField;
         var message:String = txt.message2;
         var report:Object = {
            "messages":[message],
            "message":message
         };
         MenuManager.getIns().lookPersonMenu(this,["举报"]);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               var _loc2_:RequestProxy = new RequestProxy();
               _loc2_.openModule("reportMessage",{
                  "type":2,
                  "data":report
               });
            };
         })();
      }
      
      private function createHead(param1:Number) : IconLoad
      {
         var _loc2_:ManHead = new ManHead();
         _loc2_.scaleX = _loc2_.scaleY = 0.6;
         CreateComponent.getRoleHead(_loc2_,param1);
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         scrollBar.removeFromParent(true);
         scrollBar = null;
         background1 = null;
      }
   }
}

