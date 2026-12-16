package modules.freeMaze.view.item
{
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.utils.FMUnify;
   import org.moon.event.MoonEvent;
   
   public class Door extends BasicItem
   {
      
      private var txt:TextField;
      
      public var isEnter:Boolean;
      
      public var isExit:Boolean;
      
      private var txtName:TextField;
      
      private var oriSize:Point;
      
      public function Door()
      {
         super();
      }
      
      override protected function doIdHandler() : void
      {
         var _loc1_:int = id < 10000 ? 13000 + id : id;
         this.createItem("door",_loc1_);
         oriSize = new Point(this.width,this.height);
         this.txt = this.getTextField(oriSize.x >> 1,oriSize.y >> 1);
         if(!FMUnify.isPlayTest)
         {
            this.txt.text = "" + id;
            this.addChild(txt);
         }
         if(id == 11000)
         {
            txtName = this.createTextField(this.width / 2,-30,1,1,"center",20,16777215,true);
            txtName.text = FMUnify.roomName;
            isEnter = true;
         }
         else if(id == 12000)
         {
            isExit = true;
         }
         if(FMUnify.isTestState1)
         {
            this.addChild(txt);
            this.txt.text = "" + id;
            if(FMProxy.checkDoorIsPass(id))
            {
               this.txt.text = "通过";
            }
         }
      }
      
      override protected function loadComplete(param1:MoonEvent) : void
      {
         super.loadComplete(param1);
         iconLoad.x = oriSize.x - iconLoad.width >> 1;
         iconLoad.y = oriSize.y - iconLoad.height >> 1;
      }
   }
}

