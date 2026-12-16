package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.ModelManager;
   
   public class Keytrigger0_2Entity extends ComponentBase
   {
      
      private var _mc:MovieClip;
      
      public function Keytrigger0_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc1_)
         {
            _mc = new _loc1_();
            this.Display.addChild(_mc);
            _mc.mcMask.scaleX = 0;
         }
         this.gameObject.visible = false;
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         super.SendMessage(param1,param2);
         if(param1 == "onPressProgress")
         {
            onPressProgress(param2);
         }
      }
      
      public function onPressProgress(param1:Object) : void
      {
         if(param1 > 0)
         {
            this.gameObject.visible = true;
         }
         else
         {
            this.gameObject.visible = false;
         }
         if(param1 >= 1)
         {
            trigger();
         }
         _mc.mcMask.scaleX = Number(param1);
      }
      
      private function trigger() : void
      {
         var _loc1_:String = null;
         var _loc4_:GameObject = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Vector2D = null;
         if(deleted)
         {
            return;
         }
         this.gameObject.Destroy();
         var _loc5_:Array = this.gameObject.objectVo.properties["afterDeadTriggerNames"].split(";");
         _loc6_ = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc6_];
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc4_.TriggerIn(this.gameObject);
            }
            _loc6_++;
         }
         if(this.gameObject.objectVo.properties.hasOwnProperty("afterDeadDestoryTriggerNames"))
         {
            _loc5_ = this.gameObject.objectVo.properties["afterDeadDestoryTriggerNames"].split(";");
            if(_loc5_)
            {
               _loc6_ = 0;
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  _loc1_ = _loc5_[_loc6_];
                  _loc4_ = GameObject.FindGameObjectByName(_loc1_);
                  if(_loc4_)
                  {
                     _loc4_.Destroy();
                  }
                  _loc6_++;
               }
            }
         }
         if(this.gameObject.objectVo.properties.hasOwnProperty("afterDeadCameraLookAt"))
         {
            _loc3_ = String(this.gameObject.objectVo.properties["afterDeadCameraLookAt"]).split(";");
            _loc2_ = Vector2D.weak(_loc3_[0],_loc3_[1]);
            Camera2.Ins.LookAt(_loc2_,_loc3_[2],_loc3_[3]);
         }
      }
   }
}

