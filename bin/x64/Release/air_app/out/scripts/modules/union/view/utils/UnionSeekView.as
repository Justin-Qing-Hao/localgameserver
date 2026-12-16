package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.union.view.UnionListView;
   import modules.union.view.myUnion.UnionApplyView;
   import modules.union.view.myUnion.UnionMemberView;
   import modules.utils.Open4399Filter;
   import org.moon.TextManager;
   
   public class UnionSeekView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      private var txtInput:TextField;
      
      private var btnSeek:SimpleButton;
      
      private var btnAllShow:SimpleButton;
      
      private var prevName:String = "";
      
      public var clickType:int = 0;
      
      public function UnionSeekView(param1:MovieClip)
      {
         super();
         this.mainPanel = param1;
         txtTitle = createTextField(0,3,78,25,"center",18);
         txtInput = TextManager.createInputTextField(86,3,150,25,"none",18);
         mainPanel.addChild(txtTitle);
         mainPanel.addChild(txtInput);
         btnSeek = mainPanel["btn_seek"];
         btnAllShow = mainPanel["btn_allShow"];
         btnSeek.addEventListener("click",onClick);
         btnAllShow.addEventListener("click",onClick);
         setData();
      }
      
      public function seek(param1:String, param2:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc3_:RegExp = null;
         var _loc4_:Array = null;
         var _loc6_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc5_ = param2[_loc7_].name;
            _loc3_ = new RegExp(param1,"g");
            _loc4_ = _loc5_.match(_loc3_);
            if(_loc4_.length > 0)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            if(txtInput.text.toLocaleLowerCase() == "uid")
            {
               UnionManager.getIns().showUid = true;
            }
            if(prevName != txtInput.text)
            {
               this.newDispatchEvent("event-click",txtInput.text,"SHOW_ONE_LIST");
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
         if(param1.currentTarget == btnSeek)
         {
            Open4399Filter.getIns().checkString({"name":txtInput.text},checkCallBack);
         }
         else
         {
            this.newDispatchEvent("event-click",null,"SHOW_ALL_LIST");
            prevName = "";
            clickType = 1;
         }
      }
      
      private function setData() : void
      {
         if(mainPanel.parent.parent is UnionListView)
         {
            txtTitle.text = "联盟名字";
         }
         else if(mainPanel.parent.parent is UnionMemberView)
         {
            txtTitle.text = "玩家名字";
         }
         else if(mainPanel.parent.parent is UnionApplyView)
         {
            txtTitle.text = "玩家名字";
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         this.mainPanel.visible = param1;
      }
      
      override public function dispose() : void
      {
         btnSeek.removeEventListener("click",onClick);
         btnAllShow.removeEventListener("click",onClick);
      }
   }
}

