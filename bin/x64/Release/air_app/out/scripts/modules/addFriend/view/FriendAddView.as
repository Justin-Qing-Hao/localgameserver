package modules.addFriend.view
{
   import flash.text.TextField;
   import models.GameData;
   import modules.basic.BasicView;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   
   public class FriendAddView extends BasicView
   {
      
      private var txtFriend:TextField;
      
      private var txtMy:TextField;
      
      private var txtTime:TextField;
      
      private var time:ITime;
      
      private var thisName:String;
      
      public function FriendAddView()
      {
         super();
      }
      
      override protected function render() : void
      {
         thisName = "friendAdd";
         mainPanel = addMovieClip(thisName);
         super.render();
         txtFriend = TextManager.createInputTextField(184,226,222,25,"none",18,16777215);
         txtFriend.restrict = "0-9";
         this.addChild(txtFriend);
         txtMy = createTextField(256,374,152,25,"left",18,16777215);
         txtMy.selectable = txtMy.mouseEnabled = true;
         txtMy.text = String(GameData.uid);
         txtTime = createTextField(429,227,64,20,"center",14);
         time = TimeFactory.getIns().createTime(thisName);
         time.setBackFunction(timeBackFunction);
         txtTime.text = "添加";
      }
      
      private function timeBackFunction(param1:Object) : void
      {
         txtTime.text = "添加" + param1.value + "s";
         buttonIsGray(getBtn("btnAdd"),true);
         if(param1.value == 0)
         {
            txtTime.text = "添加";
            buttonIsGray(getBtn("btnAdd"),false);
         }
      }
      
      public function updateTime() : void
      {
         if(time.time == 0)
         {
            time.setTimeStart(5);
         }
      }
      
      public function get friendUid() : String
      {
         return txtFriend.text;
      }
      
      public function get hadUid() : Boolean
      {
         if(friendUid == txtMy.text)
         {
            alert(0,"不能增加自己为好友");
            return false;
         }
         if(friendUid != "")
         {
            return true;
         }
         alert(0,"UID不能为空");
         return false;
      }
      
      override public function dispose() : void
      {
         if(time)
         {
            time.dispose();
            time = null;
         }
         TimeFactory.getIns().removeTime(thisName);
         super.dispose();
      }
   }
}

