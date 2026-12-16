package modules.mall.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class SeekItemView extends BasicView
   {
      
      private var txtInput:TextField;
      
      private var btnSeek:SimpleButton;
      
      private var btnAllShow:SimpleButton;
      
      private var prevName:String = "";
      
      public var clickType:int = 0;
      
      public function SeekItemView(param1:MovieClip)
      {
         super();
         this.mainPanel = param1;
         txtInput = TextManager.createInputTextField(1,2,111,25,"none",18);
         txtInput.maxChars = 6;
         mainPanel.addChild(txtInput);
         btnSeek = mainPanel["btn_seek"];
         btnAllShow = mainPanel["btn_allShow"];
         btnSeek.addEventListener("click",onClick);
         btnAllShow.addEventListener("click",onClick);
      }
      
      public function seek(param1:String, param2:Array) : Array
      {
         var result:Array = [];
         var query:String = param1 == null ? "" : param1;
         if(param2 == null)
         {
            return result;
         }
         for each(var row:Object in param2)
         {
            if(query.length == 0 || String(row.name).indexOf(query) >= 0)
            {
               result.push(row);
            }
         }
         return result;
      }
      
      public function setMaxChars(param1:int) : void
      {
         txtInput.maxChars = param1;
      }
      
      public function setTextWidth(param1:int) : void
      {
         txtInput.width = param1;
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            if(prevName != txtInput.text)
            {
               prevName = txtInput.text;
            }
            else
            {
               alert(0,"此名字已经搜索过");
            }
            clickType = 0;
         }
         else
         {
            this.alert(865,"内容包含敏感字");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         clickType = param1.currentTarget == btnSeek ? 0 : 1;
         if(clickType == 1)
         {
            txtInput.text = "";
         }
         this.newDispatchEvent("complete",{
            "name":txtInput.text,
            "type":clickType
         });
      }
      
      override public function dispose() : void
      {
         btnSeek.removeEventListener("click",onClick);
         btnAllShow.removeEventListener("click",onClick);
      }
   }
}

