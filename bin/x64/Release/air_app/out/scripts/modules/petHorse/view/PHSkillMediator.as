package modules.petHorse.view
{
   import flash.display.Sprite;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class PHSkillMediator extends PHAbagMediator
   {
      
      public function PHSkillMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHSkillView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_SKILL_MEDIATOR");
         return list;
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var v:PHSkillView;
         var e:MoonEvent = param1;
         var name:String = e.data.name;
         var skillId:Number = Number(e.data.id);
         var param:Object = {
            "entityId":viewer.getParam().entityId,
            "skillId":skillId,
            "totalNum":e.data.totalNum,
            "consume_subType":e.data.consume_subType,
            "skLev":e.data.skLev
         };
         switch(name)
         {
            case "btn_study":
               param.type = e.data.type;
               v = viewer as PHSkillView;
               if(v.getAoyiSkillVo(skillId))
               {
                  CreateComponent.createWarnBar(v.studySkillZD(skillId)).backFunction = (function():*
                  {
                     var back:Function;
                     return back = function():void
                     {
                        proxy.skillAoyiStudy(param);
                     };
                  })();
               }
               else
               {
                  CreateComponent.createWarnBar(v.studySkillZD(skillId)).backFunction = (function():*
                  {
                     var back:Function;
                     return back = function():void
                     {
                        proxy.skillMainStudy(param);
                     };
                  })();
               }
               break;
            case "btn_add":
               proxy.skillPassStudy(param);
               break;
            case "btn_remove":
               param.skillId = String(int(skillId));
               proxy.skillPassRemove(param);
               break;
            case "btn_upgrade":
               proxy.skillPassUpgrade(param);
               break;
            case "btn_upgrade_main":
               param["level"] = e.data.level;
               param["pet"] = e.data.pet;
               facade.sendNotification("OPEN_PH_MAIN_SKILL_UP_MEDIATOR",param);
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

