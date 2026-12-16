package modules.petWorldCup.view
{
   import modules.basic.BasicView;
   
   public class PwcReportView extends BasicView
   {
      
      private var items:Array = [];
      
      public function PwcReportView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ReportItem = null;
         mainPanel = addMovieClipAt("reportPanel");
         super.render();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = new ReportItem(this.getMc("item" + _loc2_),_loc2_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ReportItem = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData({
               "win":param1.battle[_loc3_].win,
               "users":param1.users,
               "area":param1.area,
               "groupId":param1.groupId,
               "battle":param1.battle[_loc3_]
            });
            _loc3_++;
         }
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import com.ywxgame.models.manager.PwcManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.managers.DateModelManager;
import models.managers.PetLeiTaiManager;
import modules.basic.BasicListItem;
import modules.utils.Unify;

class ReportItem extends BasicListItem
{
   
   private var items:Array = [];
   
   private var data:Object;
   
   private var index:int;
   
   private var reportPk:MovieClip;
   
   private var reportText:TextField;
   
   public function ReportItem(param1:MovieClip, param2:int)
   {
      var _loc4_:int = 0;
      var _loc3_:Item = null;
      this.mainPanel = param1;
      this.index = param2;
      super(param1);
      this.moduleName = "petWorldCup";
      _loc4_ = 1;
      while(_loc4_ <= 2)
      {
         _loc3_ = new Item(this.getMc("b" + _loc4_));
         items.push(_loc3_);
         _loc4_++;
      }
      this.getBtn("btn").addEventListener("click",onOpenLookPk);
      reportPk = this.getMovieClip("reportPK");
      reportText = this.createTextField(149,16,450,28,"center",18,0);
      reportPk.addChild(reportText);
   }
   
   private function onOpenLookPk(param1:MouseEvent) : void
   {
      data["isFinal"] = PwcManager.getIns().isFinal;
      PetLeiTaiManager.getIns().seefight(data);
      Unify.sendNotification("HIDE_PET_WORLD");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc3_:Object = null;
      var _loc2_:Item = null;
      this.data = param1;
      _loc4_ = 0;
      while(_loc4_ < 2)
      {
         _loc3_ = param1.users[_loc4_];
         _loc2_ = items[_loc4_];
         _loc2_.setData(_loc3_);
         _loc2_.setWin(_loc3_.pos == param1.win);
         _loc4_++;
      }
      this.setFight();
   }
   
   protected function setFight() : void
   {
      var _loc1_:int = int(this.data.groupId.split("_")[0]);
      _loc1_ += 1;
      var _loc3_:String = PwcManager.getIns().getCurrGroupTime(_loc1_);
      var _loc4_:int = PwcManager.getIns().helpVo.gapTime * index;
      var _loc2_:Number = DateModelManager.getIns().getTimeNumByTimeStr(_loc3_);
      _loc2_ += _loc4_;
      if(DateModelManager.getIns().getServerTimeMaxTime(_loc2_) == false)
      {
         reportText.text = Unify.tip(874,DateModelManager.getIns().getFullDateTimeHz(_loc2_));
         this.mainPanel.addChild(reportPk);
      }
      else
      {
         this.removeReportPk();
      }
      if(GameData.gmLevel == 3)
      {
         this.removeReportPk();
      }
   }
   
   protected function removeReportPk() : void
   {
      if(this.mainPanel.contains(reportPk))
      {
         this.mainPanel.removeChild(reportPk);
      }
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn").removeEventListener("click",onOpenLookPk);
      super.dispose();
   }
}

class Item extends BasicListItem
{
   
   private var txtName:TextField;
   
   private var txtPower:TextField;
   
   private var winFail:MovieClip;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super(param1);
      winFail = this.getMc("winFail");
      txtName = this.createTextField(44,5,125,23,"left",16,16737792);
      txtPower = this.createTextField(44,29,125,23,"left");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc8_:Object = null;
      var _loc7_:Array = null;
      var _loc3_:Number = NaN;
      var _loc9_:int = 0;
      var _loc5_:Object = null;
      var _loc6_:MovieClip = null;
      var _loc2_:int = 0;
      var _loc4_:int = 0;
      if(param1 != null)
      {
         _loc8_ = param1.data;
         _loc7_ = _loc8_.pets;
         _loc3_ = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc9_];
            _loc6_ = mainPanel["p" + (int(_loc9_ + 1))];
            _loc6_.head.removeChildren();
            _loc2_ = int(_loc5_.facadeId || 0);
            _loc3_ += _loc5_.fightPower;
            if(_loc2_ > 0)
            {
               _loc4_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc5_.sex);
               getPetHeadByRid(_loc6_.head,_loc4_);
            }
            else
            {
               getPetHead(_loc6_.head,_loc5_.id,_loc5_.sex);
            }
            _loc9_++;
         }
         txtPower.text = "战力：" + _loc3_;
         txtName.text = Unify.getSimpleString(_loc8_.name);
      }
   }
   
   public function setWin(param1:Boolean) : void
   {
      winFail.gotoAndStop(param1 ? 1 : 2);
   }
}
