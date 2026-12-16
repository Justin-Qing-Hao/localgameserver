package modules.freeMaze.view.edit
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import models.vo.module.FreeMazeItemVo;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.item.BasicItem;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class EditSingleItem extends BasicEdit
   {
      
      private var mcbtns:Array = [];
      
      private var itemParent:DisplayObjectContainer;
      
      private var item:BasicItem;
      
      public function EditSingleItem()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc6_:int = 0;
         var _loc1_:McButton = null;
         var _loc5_:TextField = null;
         this.mainPanel = this.addMovieClip("editSingleItem");
         var _loc3_:Array = ["关闭","90度旋转","逆向","正向","删除"];
         var _loc2_:Array = [];
         var _loc4_:int = int(_loc3_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc1_ = this.createMcButton(null,null,"btn_skin");
            _loc5_ = this.createTitleText(0,2,81,_loc3_[_loc6_]);
            _loc1_.buttonmc.addChild(_loc5_);
            _loc1_.name = String(_loc6_);
            _loc2_.push(_loc1_.buttonmc);
            mcbtns.push(_loc1_);
            _loc6_++;
         }
         Unify.displayRank(_loc2_,_loc4_,2,2,2,2);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         switch(int(param1.currentTarget.name))
         {
            case 0:
               itemParent.addChild(item);
               item.mouseEnabled = true;
               item.mouseChildren = true;
               this.removeFromParent();
               break;
            case 1:
               item.updateData({
                  "name":"r",
                  "value":this.item.rotation + 90
               });
               break;
            case 2:
               item.updateData({
                  "name":"s",
                  "value":-1
               });
               break;
            case 3:
               item.updateData({
                  "name":"s",
                  "value":1
               });
               break;
            case 4:
               itemParent.addChild(item);
               this.newDispatchEvent("remove item",item);
               this.removeFromParent();
         }
         item.update();
      }
      
      public function setData(param1:BasicItem) : void
      {
         param1.mouseEnabled = false;
         param1.mouseChildren = false;
         this.item = param1;
         this.itemParent = param1.parent;
         this.addChild(param1);
         var _loc2_:int = FMUnify.getConfigId(param1.id);
         var _loc4_:FreeMazeItemVo = Unify.vo(_loc2_,"FreeMazeItem") as FreeMazeItemVo;
         var _loc3_:McButton = mcbtns[1];
         _loc3_.buttonIsEnabled(_loc4_.isRotation == 1);
      }
      
      override public function dispose() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         var _loc2_:int = int(mcbtns.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = this.mcbtns[_loc3_];
            this.removeMcBtnEvent(_loc1_);
            _loc1_.dispose();
            _loc1_ = null;
            _loc3_++;
         }
         mcbtns.length = 0;
         _loc1_ = null;
         super.dispose();
      }
   }
}

