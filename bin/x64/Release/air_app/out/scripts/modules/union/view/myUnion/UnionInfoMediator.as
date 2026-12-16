package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.MyUnionVo;
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import modules.union.view.utils.UnionCampView;
   import modules.union.view.utils.UnionIntroduceView;
   import modules.union.view.utils.UnionRecommendView;
   import modules.union.view.utils.UnionRenameView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionInfoMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionInfoView = new UnionInfoView();
      
      private var renameView:UnionRenameView;
      
      private var introduceView:UnionIntroduceView;
      
      private var recommendView:UnionRecommendView;
      
      private var campView:UnionCampView;
      
      public function UnionInfoMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         createView(param3);
      }
      
      private function createView(param1:String) : void
      {
         renameView = new UnionRenameView(param1);
         introduceView = new UnionIntroduceView(param1);
         recommendView = new UnionRecommendView(param1);
         campView = new UnionCampView(param1);
         renameView.newAddEventListener("change",onSendMessage);
         introduceView.newAddEventListener("change",onSendMessage);
         recommendView.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.currentTarget == renameView)
         {
            proxy.rename({"name":param1.data});
         }
         else if(param1.currentTarget == introduceView)
         {
            proxy.introduceSet({"content":param1.data});
         }
         else
         {
            proxy.recommend(param1.data);
         }
         param1.currentTarget.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:MyUnionVo = null;
         var _loc2_:String = null;
         var _loc4_:Object = null;
         switch(param1)
         {
            case "btn_devote":
               facade.sendNotification("OPEN_UNION_DEVOTE_MEDIATOR");
               break;
            case "btn_welfare":
               facade.sendNotification("OPEN_UNION_WELFARE_MEDIATOR");
               break;
            case "btn_shop":
               facade.sendNotification("CMD_CREATE_MODULE",{"type":1},"shop");
               break;
            case "btn_notice":
               proxy.setNotice({"announcement":viewer.notice.text});
               break;
            case "btn_rename":
               container.addChild(renameView);
               break;
            case "btn_copy":
               Unify.copyString(UnionManager.getIns().myUnionInfo.id);
               break;
            case "btn_introduce":
               container.addChild(introduceView);
               introduceView.setData();
               break;
            case "btn_recommend":
               container.addChild(recommendView);
               recommendView.update();
               break;
            case "btn_exit":
               proxy.exit({});
               break;
            case "btn_unfreeze":
               proxy.unfreeze({});
               break;
            case "btn_dissolve":
               viewer.alert(0,"功能暂未开启");
               break;
            case "btn_team":
               facade.sendNotification("CLOSE_UNION");
               facade.sendNotification("CMD_CREATE_MODULE",1,"createTeam");
               break;
            case "btn_garden":
               facade.sendNotification("CLOSE_UNION");
               facade.sendNotification("CMD_CREATE_MODULE",null,"garden");
               break;
            case "btn_unionBoss":
               facade.sendNotification("CMD_CREATE_MODULE",null,"unionBoss");
               break;
            case "btn_warehouse":
               facade.sendNotification("OPEN_WAREHOUSE_MEDIATOR");
               break;
            case "btn_camp":
               container.addChild(campView);
               break;
            case "btn_report":
               _loc3_ = UnionManager.getIns().myUnionInfo;
               _loc2_ = _loc3_.id + "\n" + "联盟公告" + "\n" + _loc3_.name + "\n" + _loc3_.announcement;
               _loc4_ = {"message":_loc2_};
               proxy.openModule("reportMessage",{
                  "type":2,
                  "data":_loc4_
               });
               break;
            case "btn_unionWar":
               facade.sendNotification("CLOSE_UNION");
               Unify.openModule("unionWar");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_INFO_MEDIATOR","CLOSE_VIEW","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_UNION_INFO_MEDIATOR":
               container.addChild(viewer);
               viewer.setData();
               break;
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.setData();
                  viewer.updateEffet();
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

