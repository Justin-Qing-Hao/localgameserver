package edit
{
   import com.bit101.components.PushButton;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.Window;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   import dragonBones.Armature;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class SkillAssetWindow extends Window implements IAnimatable
   {
      
      private var man:CharEntity;
      
      private var arms:Array = [];
      
      private var data:Object;
      
      private var scrollPane:ScrollPane;
      
      private var btns:Array = [];
      
      public function SkillAssetWindow(param1:CharEntity, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:String = "Window")
      {
         super(param2,param3,param4,param5);
         this.hasCloseButton = true;
         this.man = param1;
         scrollPane = new ScrollPane(this);
      }
      
      protected function onSelectBtn(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PushButton = param1.currentTarget as PushButton;
         if(_loc2_.selected)
         {
            this.data.assetLink.push(_loc2_.name);
         }
         else
         {
            _loc3_ = int(this.data.assetLink.indexOf(_loc2_.name));
            if(_loc3_ > -1)
            {
               this.data.assetLink.splice(_loc3_,1);
            }
         }
      }
      
      override public function setSize(param1:Number, param2:Number) : void
      {
         super.setSize(param1,param2);
         if(scrollPane)
         {
            scrollPane.width = this.width;
            scrollPane.height = this.height - 20;
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         this.data.assetLink = [];
         trace("setdata=======",JSON.stringify(param1));
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Armature = null;
         _loc3_ = 0;
         while(_loc3_ < arms.length)
         {
            _loc2_ = arms[_loc3_];
            _loc2_.advanceTime(param1);
            _loc3_++;
         }
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         super.onClose(param1);
         var _loc2_:Array = [];
         this.stage.dispatchEvent(new Event("updateSkillParam"));
         this.destroy();
      }
      
      public function destroy() : void
      {
         GameFrame.juggler.remove(this);
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

