package modules.cyclicTrial.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class CyclicTrialVoteView extends BasicView
   {
      
      private var items:Array = [];
      
      private var txtBottom:TextField;
      
      public function CyclicTrialVoteView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         mainPanel = addMovieClipAt("votePanel");
         super.render();
         this.createtTitleTextMultiline(218,102,530,60,"",0,18).htmlText = TipsManager.align(Unify.tip(1187));
         txtBottom = this.createTitleText(218,515,530,"",1188,"center",14);
         var _loc3_:Array = CyclicTrialProxy.help.voteName.split(";");
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = new ItemView(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.initData(_loc3_[_loc2_],_loc2_);
            this.items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,180,157);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = CyclicTrialProxy.help.voteMaxNum;
         if(param.voteList.length >= _loc2_)
         {
            this.alert(0,"每人最多只可选" + _loc2_ + "项");
            return;
         }
         param1.currentTarget.canSelect();
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemView = null;
         var _loc3_:Boolean = !!param1.voteNum;
         if(_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < items.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(param1[_loc4_],_loc3_);
               _loc4_++;
            }
            txtBottom.text = "你已经投过票";
            this.getBtn("btnSure").visible = false;
         }
      }
      
      public function get param() : Object
      {
         var _loc3_:int = 0;
         var _loc1_:ItemView = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc1_ = items[_loc3_];
            if(_loc1_.select)
            {
               _loc2_.push(_loc3_);
            }
            _loc3_++;
         }
         return {"voteList":_loc2_};
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;

class ItemView extends BasicView
{
   
   private var gou:MovieClip;
   
   private var bar:MovieClip;
   
   private var txtName:TextField;
   
   private var txtPer:TextField;
   
   public var index:int = 0;
   
   public function ItemView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("voteItem");
      this.mainPanel.gotoAndStop(1);
      gou = this.getMc("gou");
      bar = this.getMc("bar");
      txtName = this.createTextField(0,1,125,28,"right",18);
      txtPer = this.createTextField(465,1,78,25,"left",18);
      gou.buttonMode = true;
      gou.addEventListener("click",onClick);
   }
   
   public function initData(param1:String, param2:int) : void
   {
      index = param2;
      txtName.text = param1;
      bar.gotoAndStop(index + 1);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:int = 3 - gou.currentFrame;
      if(_loc2_ == 2)
      {
         this.newDispatchEvent("event-click",this);
      }
      else
      {
         gou.gotoAndStop(_loc2_);
      }
   }
   
   public function setData(param1:String, param2:Boolean) : void
   {
      gou.visible = !param2;
      txtPer.visible = param2;
      param1 ||= "0(0%)";
      txtPer.text = param1;
      var _loc3_:int = Math.floor(param1.split("%")[0].split("(")[1]);
      this.mainPanel.gotoAndStop(_loc3_);
   }
   
   public function canSelect() : void
   {
      gou.gotoAndStop(2);
   }
   
   public function get select() : Boolean
   {
      return gou.currentFrame == 2;
   }
}
