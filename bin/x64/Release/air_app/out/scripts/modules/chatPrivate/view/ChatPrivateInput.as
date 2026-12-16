package modules.chatPrivate.view
{
   import controllers.ClickRoleHead;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import models.GameData;
   import modules.chat.utils.RTF.RichTextField;
   import modules.chat.view.EmotionView;
   import modules.utils.Unify;
   
   public class ChatPrivateInput extends ChatPrivateBasic
   {
      
      protected var background:Sprite;
      
      protected var _text:RichTextField;
      
      private var emotionView:EmotionView;
      
      public function ChatPrivateInput()
      {
         super();
         setTextFormat(_text);
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.moduleName = "chatPrivate";
         mainPanel = getMovieClip("inputPanel");
         this.addChild(mainPanel);
         mainPanel.btn_bq.addEventListener("click",onClick);
         emotionView = new EmotionView();
         _loc1_ = 0;
         while(_loc1_ < emotionView.emotions.length)
         {
            emotionView.emotions[_loc1_].addEventListener("click",onClickEmotion);
            _loc1_++;
         }
         _text = new RichTextField();
         _text.setSize(313,35);
         mainPanel.addChild(_text);
         _text.x = 0;
         _text.y = 0;
         _text.type = "input";
         _text.textfield.maxChars = 100;
         _text.textfield.multiline = false;
         _text.textfield.restrict = "^<>&";
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.addChild(emotionView);
         emotionView.y = mainPanel.y - emotionView.height;
         emotionView.x = emotionView.width;
         emotionView.addEventListener("mouseOver",onMouseOver);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         emotionView.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(checkIsOutSide(emotionView) == false)
         {
            removeEmotionView();
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         if(param1.mouseX > -2 && param1.mouseX < param1.width + 2)
         {
            if(param1.mouseY > -2 && param1.mouseY < param1.height + 2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function removeEmotionView() : void
      {
         emotionView.stage.removeEventListener("mouseMove",onFollowMouse);
         if(this.contains(emotionView))
         {
            this.removeChild(emotionView);
         }
      }
      
      protected function onClickEmotion(param1:MouseEvent) : void
      {
         removeEmotionView();
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _text.append("",[{"src":_loc2_.data}]);
      }
      
      protected function setTextFormat(param1:RichTextField) : void
      {
         var _loc2_:TextFormat = null;
         if(param1)
         {
            _loc2_ = new TextFormat("FZCuYuan-M03S",16,0);
            _loc2_.letterSpacing = 1;
            param1.defaultTextFormat = _loc2_;
            param1.textfield.embedFonts = true;
         }
      }
      
      public function get text() : RichTextField
      {
         return _text;
      }
      
      public function get inputData() : Object
      {
         var _loc4_:XML = text.exportXML();
         var _loc2_:String = _loc4_.toString();
         var _loc1_:Number = product.friendVo.uid;
         var _loc3_:Number = ClickRoleHead.userVo.charId;
         return {
            "charId":_loc3_,
            "targetId":_loc1_,
            "content":_loc2_,
            "uid":GameData.uid,
            "name":Unify.getUseName(-1),
            "contentLength":text.contentLength
         };
      }
      
      public function clear() : void
      {
         text.clear();
      }
   }
}

