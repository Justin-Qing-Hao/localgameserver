package controllers.createModule
{
   import controllers.ModuleCommand;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateEffectCmd extends ModuleCommand
   {
      
      private var effect:MovieClip;
      
      private var cover:Sprite;
      
      private var label:String;
      
      public function CreateEffectCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CreateEffectCmd";
         addCover();
         label = param1.getType();
         addData(param1.getBody());
      }
      
      public function addCover() : void
      {
         cover = new Sprite();
         cover.graphics.beginFill(0,0);
         cover.graphics.drawRect(0,0,940,590);
      }
      
      public function addData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:FrameLabel = null;
         effect = param1 as MovieClip;
         this.addChild(cover);
         this.addChild(effect);
         if(checkLabel())
         {
            effect.gotoAndPlay(label);
            _loc3_ = 0;
            while(_loc3_ < effect.currentLabels.length)
            {
               _loc2_ = effect.currentLabels[_loc3_];
               if(_loc2_.name.substr(0,1) == "e")
               {
                  effect.addFrameScript(_loc2_.frame - 1,stopHandler);
               }
               _loc3_++;
            }
         }
         else
         {
            stopHandler();
         }
      }
      
      private function checkLabel() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = effect.currentLabels;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_].name == label)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function stopHandler() : void
      {
         if(effect)
         {
            this.removeChild(effect);
            effect.stop();
            effect = null;
         }
         if(cover)
         {
            this.removeChild(cover);
            cover = null;
         }
         facade.sendNotification("EffectPlayComplete");
      }
   }
}

