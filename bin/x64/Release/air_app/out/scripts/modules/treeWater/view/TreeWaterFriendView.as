package modules.treeWater.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.treeWater.model.TreeWaterProxy;
   
   public class TreeWaterFriendView extends BasicView
   {
      
      private var treeLevel:MovieClip;
      
      private var txtWater1:TextField;
      
      private var txtGrowth:TextField;
      
      private var txtName:TextField;
      
      private var txtExp:TextField;
      
      public var rid:String;
      
      public var kettle:MovieClip;
      
      public function TreeWaterFriendView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("friendPanel");
         super.render();
         treeLevel = this.getMc("treeLevel");
         txtWater1 = this.createTextField(594,119,69,25,"left",18,16777215);
         txtGrowth = this.createTextField(262,347,105,25,"center",18,0);
         txtName = this.createTextField(255,121,205,25,"left",18,0);
         txtExp = this.createTextField(255,152,205,25,"left",18,0);
         kettle = this.getMc("kettle");
         kettle.gotoAndStop(kettle.totalFrames - 1);
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc2_:int = int(param1.exp || 0);
         var _loc4_:String = param1.name || "";
         rid = param1.rid || "";
         txtWater1.text = "" + TreeWaterProxy.friendNum;
         txtName.text = _loc4_ + "的植物";
         txtExp.text = TreeWaterProxy.getExpTip(_loc2_);
         var _loc3_:int = TreeWaterProxy.getTreeFrame(_loc2_);
         treeLevel.gotoAndStop(_loc3_);
         txtGrowth.text = TreeWaterProxy.helpVo.gradeName[_loc3_];
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

