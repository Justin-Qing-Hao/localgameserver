package modules.utils
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   
   public class DisplayObjectTips
   {
      
      private var dic:Dictionary;
      
      public function DisplayObjectTips()
      {
         super();
         dic = new Dictionary();
      }
      
      public function addEvent(param1:DisplayObject, param2:int = 0, param3:String = "") : void
      {
         dic[param1.name] = {
            "display":param1,
            "id":param2,
            "tip":param3
         };
         param1.addEventListener("mouseOver",onOver);
      }
      
      public function removeEvent(param1:DisplayObject) : void
      {
         param1.removeEventListener("mouseOver",onOver);
         delete dic[param1.name];
      }
      
      public function updateTips(param1:DisplayObject, param2:int = 0, param3:String = "") : void
      {
         if(dic[param1.name])
         {
            dic[param1.name].id = param2;
            dic[param1.name].tip = param3;
         }
         else
         {
            addEvent(param1,param2,param3);
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc2_:Object = dic[_loc3_.name];
         if(_loc2_.id > 0)
         {
            _loc4_ = TipsManager.common(ItemVoManager.getIns().getTipsContentById(int(_loc2_.id)));
         }
         else
         {
            _loc4_ = TipsManager.common(_loc2_.tip);
         }
         TipsManager.getIns().showSimple(_loc4_,_loc3_);
      }
      
      public function dispose() : void
      {
         var _loc2_:Object = null;
         for(var _loc1_:String in dic)
         {
            _loc2_ = dic[_loc1_];
            _loc2_.display.addEventListener("mouseOver",onOver);
            delete dic[_loc1_];
         }
         dic = null;
      }
   }
}

