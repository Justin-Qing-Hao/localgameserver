package controllers.createModule
{
   import controllers.ModuleCommand;
   import modules.buffScene.BuffSceneMediator;
   import modules.buffScene.BuffSceneModule;
   import modules.chat.ChatMediator;
   import modules.chat.ChatModule;
   import modules.editCartoon.EditCartoonMediator;
   import modules.editCartoon.EditCartoonModule;
   import modules.taskNavigate.TaskNavigateMediator;
   import modules.taskNavigate.TaskNavigateModule;
   import modules.tool.ToolMainMediator;
   import modules.tool.ToolMainModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateToolCmd extends ModuleCommand
   {
      
      public function CreateToolCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_TOOL";
         var _loc9_:ToolMainModule = new ToolMainModule();
         var _loc3_:ToolMainMediator = new ToolMainMediator("toolScene",_loc9_);
         getUILayer().addChild(_loc9_);
         facade.registerMediator(_loc3_);
         var _loc8_:ChatModule = new ChatModule();
         var _loc7_:ChatMediator = new ChatMediator("chat",_loc8_);
         getTopLayer().addChild(_loc8_);
         facade.registerMediator(_loc7_);
         _loc8_.visible = false;
         var _loc4_:TaskNavigateModule = new TaskNavigateModule();
         var _loc6_:TaskNavigateMediator = new TaskNavigateMediator("taskNavigate",_loc4_);
         getUILayer().addChild(_loc4_);
         facade.registerMediator(_loc6_);
         var _loc11_:BuffSceneModule = new BuffSceneModule();
         var _loc2_:BuffSceneMediator = new BuffSceneMediator("BuffSceneMediator",_loc11_);
         getUILayer().addChild(_loc11_);
         facade.registerMediator(_loc2_);
         var _loc10_:EditCartoonModule = new EditCartoonModule();
         var _loc5_:EditCartoonMediator = new EditCartoonMediator("editCartoon",_loc10_);
         getUILayer().addChild(_loc10_);
         facade.registerMediator(_loc5_);
      }
   }
}

