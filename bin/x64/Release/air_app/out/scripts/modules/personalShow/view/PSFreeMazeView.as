package modules.personalShow.view
{
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSFreeMazeView extends PSBasicView
   {
      
      public function PSFreeMazeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "迷宫";
         this.key = "FreeMaze";
         this.onePageNum = 2;
         this.createItem();
         Unify.displayRank(items,1,20,20,80,113);
      }
      
      override public function setData(param1:Object) : void
      {
         this.datas = PSDataManager.getIns().getBag(int(param1)) as Array;
         this.total = this.datas.length;
         this.createNumPage();
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import modules.freeMaze.model.FMDataVo;
import modules.freeMaze.utils.FMUnify;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends PSBasicItem
{
   
   private var vo:FMDataVo;
   
   private var mcBtn:McButton;
   
   public function Item()
   {
      super();
      this.itemBg.width = 780;
      this.itemBg.height = 71;
      this.txtName = this.createTextField(27,23,722,26,"left",18);
      this.buttonMode = true;
      this.mcBtn = this.createMcButton(null,null,"btn_tz");
      this.mcBtn.setText("挑战");
      this.mcBtn.buttonmc.x = 666;
      this.mcBtn.buttonmc.y = 23;
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-down",onMoonHandler);
      param1.newAddEventListener("event-over",onMoonHandler);
   }
   
   override protected function removeMcBtnEvent(param1:McButton) : void
   {
      param1.removeEvent();
      param1.newRemoveEventListener("event-down",onMoonHandler);
      param1.newRemoveEventListener("event-over",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc3_:String = null;
      var _loc2_:String = FMUnify.encode(vo._id);
      if(param1.type == "event-over")
      {
         _loc3_ = "";
         _loc3_ += FMUnify.getTips(vo);
         TipsManager.getIns().showSimple(_loc3_,this);
      }
      else if(Unify.uidIsMySelf(vo.uid))
      {
         alert(0,"不可以挑战自己的迷宫");
      }
      else
      {
         TipsManager.getIns().removeTips();
         Unify.sendNotification("CMD_CREATE_MODULE",{"vo":vo},"freeMaze");
      }
   }
   
   override public function setData(param1:Object) : void
   {
      vo = param1 as FMDataVo;
      var _loc2_:String = FMUnify.getPass(param1);
      this.txtName.text = "迷宫名:" + vo.name + "   通过率:" + _loc2_ + "   当前热度:" + vo.inCnt;
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         this.removeMcBtnEvent(mcBtn);
         mcBtn.dispose();
         mcBtn = null;
      }
      super.dispose();
   }
}
