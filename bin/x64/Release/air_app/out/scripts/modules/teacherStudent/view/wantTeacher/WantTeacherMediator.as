package modules.teacherStudent.view.wantTeacher
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WantTeacherMediator extends TSBasicMediator
   {
      
      private var viewer:WantTeacherView = new WantTeacherView();
      
      public function WantTeacherMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btnSure":
               if(viewer.say == "请输入拜师宣言【最多20个字】")
               {
                  viewer.alert(0,"请输入拜师宣言【最多20个字】");
               }
               else
               {
                  proxy.manifesto({
                     "type":1,
                     "desc":viewer.say
                  });
               }
               break;
            case "btnRecommend":
               if(TSManager.getIns().helpVo.remainSelectTeacherNum > 0)
               {
                  facade.sendNotification("OPEN_RECOMMEND");
               }
               else
               {
                  proxy.alert(708);
               }
               break;
            case "btnGoWeb":
               Unify.openWebByUrl("http://my.4399.com/forums/mtag-83193");
               break;
            case "btnTeacher":
               if(TSManager.getIns().helpVo.remainSelectTeacherNum > 0)
               {
                  if(viewer.uid == "请输入玩家UID")
                  {
                     viewer.alert(0,"请输入玩家UID");
                  }
                  else
                  {
                     proxy.applyTeacher({"targetId":viewer.uid});
                  }
               }
               else
               {
                  proxy.alert(708);
               }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_WANT_TEACHER");
         nameList.push("UPDATE_DATA");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_WANT_TEACHER":
               container.addChild(viewer);
               break;
            case "UPDATE_DATA":
               if(viewer.parent)
               {
                  viewer.updateNum();
               }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

