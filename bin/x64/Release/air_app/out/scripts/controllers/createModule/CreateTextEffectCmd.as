package controllers.createModule
{
   import com.greensock.TweenMax;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import flash.text.TextField;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTextEffectCmd extends ModuleCommand
   {
      
      private var cover:Sprite;
      
      private var effect:TextField;
      
      public function CreateTextEffectCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CreateTextEffectCmd";
         addCover();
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
         effect = param1.text;
         this.addChild(cover);
         this.addChild(effect);
         var _loc3_:Number = Number(param1.y);
         var _loc2_:Number = Number(param1.time || 1);
         TweenMax.to(effect,_loc2_,{
            "y":_loc3_,
            "onComplete":onComplete1
         });
      }
      
      private function onComplete1() : void
      {
         TweenMax.to(effect,1,{
            "alpha":0,
            "onComplete":onComplete2
         });
      }
      
      private function onComplete2() : void
      {
         if(effect)
         {
            this.removeChild(effect);
            effect = null;
         }
         if(cover)
         {
            this.removeChild(cover);
            cover = null;
         }
      }
   }
}

