package modules.tenFight.view
{
   import com.ywxgame.face.IData;
   import flash.display.SimpleButton;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class TenHallView extends BasicViewNumPage implements IData
   {
      
      private var items:Array;
      
      private var onePageNum:int = 8;
      
      private var lists:Array;
      
      private var _dungeonId:int;
      
      public function TenHallView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("teamHall");
         super.render();
         createItem();
         var _loc2_:SimpleButton = this.getBtn("btn_autoAdd");
         var _loc1_:SimpleButton = this.getBtn("btnFind");
         _loc1_.x = _loc2_.x;
         _loc2_.visible = false;
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onSendMessage);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,10,5,142,55);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
      }
      
      public function setData(param1:Object) : void
      {
         lists = param1 as Array;
         if(lists == null)
         {
            return;
         }
         Unify.hide(items);
         if(lists.length > 0)
         {
            _dungeonId = lists[0].data.dungeonId;
            createNumPageBar(lists.length,520,557);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + param1 * onePageNum;
            if(_loc2_ < lists.length)
            {
               _loc3_ = items[_loc4_];
               _loc3_.visible = true;
               _loc3_.setData(lists[_loc2_]);
            }
            _loc4_++;
         }
      }
      
      public function get dungeonId() : int
      {
         return _dungeonId;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.managers.LevelModelManager;
import com.wdcgame.engine.model.LevelConfigVO;
import com.wdcgame.engine.model.LevelRecordVO;
import com.ywxgame.face.IData;
import com.ywxgame.models.manager.HaloManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;

class Item extends BasicView implements IData
{
   
   private var container:MovieClip;
   
   private var btnAdd:SimpleButton;
   
   private var mans:MovieClip;
   
   private var vo:LevelConfigVO;
   
   private var txtName:TextField;
   
   private var txtMan:TextField;
   
   private var txtMult:TextField;
   
   private var roomId:String;
   
   private var dungeonId:int;
   
   private var iconLock:MovieClip;
   
   private var iconLoad:IconLoad;
   
   private var data:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("itemHall");
      container = mainPanel["container"];
      btnAdd = mainPanel["btnAdd"];
      mans = mainPanel["mans"];
      iconLock = mainPanel["iconLock"];
      container.stop();
      mans.stop();
      txtName = createTextField(28,92,104,23,"center",16,5251584);
      txtMan = createTextField(181,88,30,23,"left",16,6233605);
      txtMult = TextManager.createTextMultiline(160,13,240,70,16,6233605);
      this.addChild(txtMult);
      btnAdd.addEventListener("click",onClick);
      iconLoad = new IconLoad();
      container.container.addChild(iconLoad);
      container.addEventListener("mouseOver",onBtnOverClick);
      help = new BasicHelp(mainPanel);
      help.displayEvent("iconLock",0,"需要输入密码");
   }
   
   protected function onBtnOverClick(param1:MouseEvent) : void
   {
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc4_:String = null;
      var _loc3_:Boolean = false;
      var _loc2_:Number = NaN;
      var _loc5_:Object = param1.currentTarget;
      if(btnAdd === _loc5_)
      {
         _loc4_ = "BTN_ADD";
         _loc3_ = Boolean(this.iconLock.visible);
         _loc2_ = Number(data.fightPower || 0);
         this.newDispatchEvent("event-click",{
            "roomId":roomId,
            "type":_loc4_,
            "lock":_loc3_,
            "fightPower":_loc2_
         });
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      vo = ItemVoManager.getIns().getLevelConfigVo(param1.data.dungeonId);
      roomId = param1.roomId;
      var _loc3_:Object = param1.players[0];
      container.gotoAndStop(vo.difficult);
      txtName.text = vo.name;
      txtMan.text = param1.players.length + "/" + vo.teamMaxNum;
      var _loc10_:Number = Number(param1.fightPower || vo.powerMin2);
      var _loc5_:String = "#5F1E05";
      var _loc6_:String = TextManager.setColor("队长：" + Unify.getSimpleString(_loc3_.name),_loc5_);
      var _loc7_:String = TextManager.setColor("需要战力：" + _loc10_,_loc5_);
      var _loc8_:LevelRecordVO = LevelModelManager.getIns().getRecordById(vo.id);
      var _loc9_:int = 0;
      if(_loc8_)
      {
         _loc9_ = _loc8_.dailyCount;
      }
      var _loc4_:Number = HaloManager.getIns().rewardRemain;
      var _loc2_:String = TextManager.setColor("今日可挑战次数：" + _loc4_,"#00");
      txtMult.htmlText = _loc6_ + "<br/>" + _loc7_ + "<br/>" + _loc2_;
      if(param1.players.length == vo.teamMaxNum)
      {
         mans.gotoAndStop(2);
      }
      else
      {
         mans.gotoAndStop(1);
      }
      iconLoad.load(iconLoad.getIconUrl("boss/" + vo.icon),30,30);
      this.iconLock.visible = !!param1.lock;
   }
   
   override public function dispose() : void
   {
      btnAdd.removeEventListener("click",onClick);
   }
}
