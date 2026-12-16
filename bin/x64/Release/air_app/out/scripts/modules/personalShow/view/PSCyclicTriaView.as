package modules.personalShow.view
{
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   
   public class PSCyclicTriaView extends PSBasicView
   {
      
      private var txtNum:TextField;
      
      private var num:int;
      
      private var iconBg:MovieClip;
      
      private var tip:TipEvent;
      
      public function PSCyclicTriaView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "轮回试练";
         this.key = "CyclicTria";
         this.onePageNum = 3;
         this.createItem();
         Unify.displayRank(items,1,5,5,126,346);
      }
      
      override protected function render() : void
      {
         this.moduleName = "personalShow";
         iconBg = this.addMovieClip("cyclicTria",227,92);
         txtNum = this.createTextField(443,174,68,68,"center",55,16776960,true,11873024);
         tip = new TipEvent(this);
         tip.addRectEvent("tip",new Rectangle(395,128,170,170),1178);
         this.setNum();
      }
      
      private function setNum() : void
      {
         if(txtNum)
         {
            if(num == 0)
            {
               txtNum.text = "";
               this.imageIsGray(iconBg,true);
            }
            else
            {
               txtNum.text = String(num);
               this.imageIsGray(iconBg,false);
            }
         }
      }
      
      override public function setData(param1:Object) : void
      {
         var i:int;
         var data:Object = param1;
         var arr:Array = PSDataManager.getIns().getBag(int(data)) as Array;
         if(arr)
         {
            num = arr[0];
            this.datas = [];
            i = 1;
            while(i < arr.length)
            {
               this.datas.push(arr[i]);
               i = i + 1;
            }
            this.total = this.datas.length;
            this.createNumPage();
            this.setNum();
         }
         else
         {
            setTimeout(function():void
            {
               setData(data);
            },500);
         }
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(tip)
         {
            tip.dispose();
            tip = null;
         }
      }
   }
}

import models.managers.DateModelManager;
import modules.cyclicTrial.model.CyclicTrialProxy;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 668;
      this.itemBg.height = 56;
      this.txtName.x = 24;
      this.txtName.y = 16;
      this.txtName.width = 621;
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc2_:String = DateModelManager.getIns().getFullDateTime(param1[0]);
      var _loc4_:int = int(param1[1]);
      var _loc5_:int = int(param1[2]);
      var _loc3_:String = CyclicTrialProxy.getLevelName(_loc5_);
      this.txtName.text = Unify.tip(1177,[_loc2_,_loc4_,_loc3_,_loc5_]);
   }
}
