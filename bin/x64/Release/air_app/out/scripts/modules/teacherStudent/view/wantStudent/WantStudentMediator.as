package modules.teacherStudent.view.wantStudent
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.Sprite;
   import models.GameData;
   import modules.teacherStudent.view.TSBasicMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WantStudentMediator extends TSBasicMediator
   {
      
      private var viewer:WantStudentView = new WantStudentView();
      
      public function WantStudentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Number = GameData.uid;
         switch(param1)
         {
            case "btnSure":
               if(viewer.say == "请输入收徒宣言【最多20个字】")
               {
                  viewer.alert(0,"请输入收徒宣言【最多20个字】");
               }
               else
               {
                  proxy.manifesto({
                     "type":0,
                     "desc":viewer.say
                  });
               }
               break;
            case "btnCheckStudent":
               if(TSManager.getIns().canHasStudent)
               {
                  facade.sendNotification("OPEN_CHECK_STUDENT");
               }
               break;
            case "btnWantStudent":
               proxy.toRecommend({});
               break;
            case "btnGoWeb":
               viewer.openGoForum();
               break;
            case "btnGoQQFriend":
               Unify.openWebByUrl(Unify.tip(716,[_loc2_,_loc2_]));
               break;
            case "btnGoQQZone":
               Unify.openWebByUrl(Unify.tip(717,[_loc2_,_loc2_]));
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_WANT_STUDENT");
         nameList.push("REMOVE_CHECK_STUDENT");
         nameList.push("UPDATE_CHECK_STUDENT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_WANT_STUDENT":
               container.addChild(viewer);
               proxy.studentList({});
               viewer.buttonChangeGrayTime(viewer.getBtn("btnCheckStudent"),1000);
               break;
            case "REMOVE_CHECK_STUDENT":
            case "UPDATE_CHECK_STUDENT":
               viewer.update(param1.getBody());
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

