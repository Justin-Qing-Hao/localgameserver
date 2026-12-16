package modules.teacherStudent.view.myBasic
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class BasicItem extends modules.basic.BasicView
   {
      
      protected var txtName:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtPower:TextField;
      
      protected var txtSay:TextField;
      
      protected var data:Object;
      
      protected var txtTip:TipEvent;
      
      public function BasicItem(param1:String)
      {
         this.moduleName = param1;
         super();
         initText();
      }
      
      protected function initText() : void
      {
         txtName = this.createTextField(27,10,97,25,"center",18,16737792);
         txtLevel = this.createTextField(189,10,25,25,"center",18);
         txtPower = this.createTextField(266,10,69,25,"center",18);
         txtSay = this.createTextField(434,10,263,25,"center",18);
      }
      
      protected function initTip() : void
      {
         txtTip = new TipEvent(this);
         txtTip.addRectEvent("2",TipEvent.getRect(txtName),0,"UID：" + uid + "\n单击查看个人资料");
         txtTip.addClickEvent("2",this.createMenu,1);
      }
      
      protected function createMenu() : void
      {
         MenuManager.getIns().lookPersonMenu(txtName);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               if(param1 == 0)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{"uid":uid},"person");
               }
               else if(param1 == 1)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{"uid":uid},"personalShow");
               }
            };
         })();
         TipsManager.getIns().removeTips();
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         txtName.text = Unify.getSimpleString(param1.name);
         txtLevel.text = param1.level;
         txtPower.text = param1.power;
         txtSay.text = param1.masterDesc || param1.prenticeDesc;
         this.initTip();
      }
      
      public function get uid() : Number
      {
         return data.uid;
      }
      
      override public function dispose() : void
      {
         if(txtTip)
         {
            txtTip.removeAll();
            txtTip.dispose();
            txtTip = null;
         }
         super.dispose();
      }
   }
}

