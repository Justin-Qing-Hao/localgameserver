package modules.chat.view
{
   import com.ywxgame.utils.StringFilter;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chat.model.ChatProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OutputMediator extends EventMediator
   {
      
      private var viewer:OutputView = new OutputView();
      
      private var fronts:Array = new Array("","【组队】","【联盟】");
      
      private var frontsColor:Array = new Array("#00FF00","#00FF00","#00FF00","#FF0000");
      
      private var proxy:ChatProxy;
      
      public function OutputMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         addMain();
         proxy = facade.retrieveProxy("ChatProxy") as ChatProxy;
      }
      
      private function addMain() : void
      {
         var _loc1_:MovieClip = Object(container).mainMc;
         _loc1_.addChildAt(viewer,2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SHOW_MESSAGE_TOTAL","SHOW_MESSAGE_ONE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SHOW_MESSAGE_TOTAL":
               viewer.text.clear();
               if(container.x == 0)
               {
                  if(proxy.outputType == 0)
                  {
                     updateChat(proxy.all);
                  }
                  else if(proxy.outputType == 1)
                  {
                     updateChat(proxy.team);
                  }
                  else if(proxy.outputType == 2)
                  {
                     updateChat(proxy.union);
                  }
               }
               break;
            case "SHOW_MESSAGE_ONE":
               if(container.x == 0)
               {
                  showChat(param1.getBody());
               }
         }
      }
      
      private function updateChat(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            showChat(_loc2_);
            _loc3_++;
         }
      }
      
      private function refreshData(param1:String) : String
      {
         return StringFilter.filterChatContent(param1);
      }
      
      private function showChat(param1:Object) : void
      {
         var _loc5_:String = "<font color=\'" + frontsColor[param1.kind] + "\'>" + fronts[param1.kind] + "</font>" + "<font color=\'#FFFF00\'>" + Unify.getSimpleString(param1.name,6) + " " + param1.time + "</font>";
         var _loc4_:XML = new XML(refreshData(param1.content));
         var _loc3_:String = param1.content.split("<text>")[1];
         if(_loc3_)
         {
            _loc3_ = _loc3_.split("</text>")[0];
         }
         else
         {
            _loc3_ = "";
         }
         var _loc2_:String = param1.uid + "\n" + fronts[param1.kind] + "聊天\n" + param1.name + "\n" + _loc3_ + "\n" + param1.time;
         viewer.text.append(_loc5_,null,false,null,_loc2_);
         viewer.text.importXML(_loc4_,_loc2_);
         viewer.updateScrollBar();
      }
      
      private function importXML(param1:XML, param2:String, param3:int) : void
      {
         var _loc8_:int = 0;
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc4_:String = "";
         if(param1.hasOwnProperty("htmlText"))
         {
            _loc4_ += param1.htmlText;
         }
         if(param1.hasOwnProperty("text"))
         {
            _loc4_ += param1.text;
         }
         _loc4_ = param2 + _loc4_;
         var _loc7_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.sprites.sprite.length())
         {
            _loc5_ = param1.sprites.sprite[_loc8_];
            _loc6_ = {};
            _loc6_.src = String(_loc5_.@src);
            _loc6_.index = int(_loc5_.@index) + 2 + param3;
            _loc7_.push(_loc6_);
            _loc8_++;
         }
         viewer.text.append(_loc4_,_loc7_);
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

