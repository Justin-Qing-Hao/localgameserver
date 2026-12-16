package modules.treeWater.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class TreeWaterLogView extends BasicViewNumPage
   {
      
      private var treeLevel:MovieClip;
      
      private var txtWater1:TextField;
      
      private var txtGrowth:TextField;
      
      private var items:Array = [];
      
      private var logs:Array = [];
      
      public function TreeWaterLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LogItem = null;
         mainPanel = addMovieClipAt("logPanel");
         super.render();
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new LogItem(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,260,100);
         this.createTitleText(570,510,100,"",1087,"center",14);
      }
      
      public function updateData(param1:Object) : void
      {
         logs = param1.logs;
         this.total = logs.length;
         this.createNumPageBar(this.total,468,476);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:LogItem = null;
         var _loc3_:String = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            _loc2_ = items[_loc5_];
            if(_loc4_ < total)
            {
               _loc3_ = logs[_loc4_];
               _loc2_.setData(_loc3_);
               _loc2_.visible = true;
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicView;

class LogItem extends BasicView
{
   
   private var txtTime:TextField;
   
   private var txtValue:TextField;
   
   public function LogItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("logItem");
      txtTime = this.createTextField(5,6,128,25,"left",18,0);
      txtValue = this.createTextField(140,6,128,25,"left",18);
   }
   
   public function setData(param1:String) : void
   {
      var _loc2_:Array = param1.split(",");
      var _loc3_:String = DateModelManager.getIns().getFullDateTimeHz(Number(_loc2_[0]));
      _loc3_ = _loc3_.split("年")[1];
      txtTime.text = _loc3_;
      var _loc4_:String = "";
      switch(_loc2_[1])
      {
         case "0":
            _loc4_ = "种植植物";
            break;
         case "1":
            _loc4_ = "浇灌1滴仙液 获得20点成长值";
            break;
         case "2":
            _loc4_ = "好友" + _loc2_[3] + "帮忙浇灌1滴玉液";
            break;
         case "3":
            _loc4_ = "浇灌" + _loc2_[3] + "滴灵液 获得" + _loc2_[2] + "点成长值";
      }
      txtValue.text = _loc4_;
   }
}
