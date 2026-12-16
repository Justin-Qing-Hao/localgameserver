package controllers
{
   import com.wdcgame.engine.model.NpcConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import models.vo.NpcVo;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClickNPcCmd extends SimpleCommand
   {
      
      public function ClickNPcCmd()
      {
         super();
         "cmdClickNpc";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:NpcConfigVO = param1.getBody() as NpcConfigVO;
         var _loc2_:NpcVo = ItemVoManager.getIns().getConfigVoById(_loc3_.id,"Npc") as NpcVo;
         SimpleTextLog.getIns().log2("npcConfig.name=",_loc3_.name);
         if(_loc2_.isTalk == 1)
         {
            facade.sendNotification("CMD_CREATE_MODULE",{"npcId":_loc2_.id},"npcTalk");
         }
         else if(_loc2_.openModule != "-1")
         {
            facade.sendNotification("CMD_CREATE_MODULE",_loc2_.openModuleParam,_loc2_.openModule);
         }
      }
   }
}

