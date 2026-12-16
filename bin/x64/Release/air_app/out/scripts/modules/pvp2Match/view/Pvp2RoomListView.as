package modules.pvp2Match.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageArrow;
   import modules.pvp2Match.view.item.ShowRole;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class Pvp2RoomListView extends BasicViewNumPageArrow
   {
      
      private var showRole:ShowRole;
      
      protected var txtTime:TextField;
      
      public function Pvp2RoomListView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("roomListPanel");
         super.render();
         showRole = new ShowRole(this.getMc("container"),true);
         this.addChild(showRole);
         this.createItem();
         txtTime = this.createTextField(699,505,27,27,"center",16,16777215);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,8,8,408,94);
         Unify.hide(items);
         createMcNumberBar(415,501);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update(param1:Object) : void
      {
         lists = param1 as Array;
         Unify.arraySortByParam(lists,"time");
         this.showList();
         this.updateBtn();
      }
      
      private function showList() : void
      {
         total = lists.length;
         var _loc1_:int = Math.ceil(total / onePageNum);
         mcNumberBar.totalPage = _loc1_ == 0 ? 1 : _loc1_;
         mcNumberBar.reset();
      }
      
      public function updateBtn() : void
      {
         var btn:SimpleButton;
         var time:ITime;
         var onTime:*;
         if(txtTime)
         {
            txtTime.text = "";
            btn = this.getBtn("btnChange");
            time = TimeFactory.getIns().getContentTime("TIME_ROOM_LIST");
            if(time && time.time > 0)
            {
               onTime = function(param1:Object):void
               {
                  txtTime.text = "" + param1.value;
                  if(param1.value == 0)
                  {
                     txtTime.text = "";
                     buttonIsGray(btn,false);
                  }
               };
               txtTime.text = "" + time.time;
               this.buttonIsGray(btn,true);
               time.setBackFunction(onTime);
               time.start();
            }
         }
      }
      
      override public function dispose() : void
      {
         if(showRole)
         {
            showRole.dispose();
            showRole = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.RoleConfigVO;
import com.ywxgame.face.IData;
import com.ywxgame.models.vo.PvpSeasonVo;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.TextManager;

class Item extends BasicView implements IData
{
   
   private var head:MovieClip;
   
   private var txtName:TextField;
   
   private var txtJob:TextField;
   
   private var txtPower:TextField;
   
   private var txtLevel:TextField;
   
   private var roomId:String;
   
   private var iconLock:MovieClip;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   override protected function render() : void
   {
      this.mainPanel = this.addMovieClip("roomListItem");
      iconLock = this.getMc("iconLock");
      help = new BasicHelp(this.mainPanel);
      help.tip.addDisplayEvent("iconLock",0,"需要输入密码");
      txtName = this.createTextField(91,15,142,25,"left",18,0);
      txtJob = this.createTextField(91,41,142,25,"left",16);
      txtPower = this.createTextField(91,63,142,25,"left",16);
      txtLevel = this.createTextField(9,92,88,25,"center",16,16776960,true);
      head = MaterialManager.getIns().getMovieClip("role_head_panel");
      head.stop();
      head.pMc.visible = false;
      head.x = 14;
      head.y = 8;
      addChild(head);
      this.addBtnEventByName("btn");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:Object = param1.players[0];
      roomId = param1.roomId;
      addHead(head,_loc2_.charId);
      txtName.text = Unify.getSimpleString(_loc2_.name);
      txtPower.text = "战力：" + _loc2_.fightPower;
      var _loc3_:RoleConfigVO = ItemVoManager.getIns().getRoleVo(_loc2_.charId);
      txtJob.text = "职业：" + _loc3_.name;
      this.iconLock.visible = !!param1.lock;
      var _loc4_:PvpSeasonVo = new PvpSeasonVo();
      _loc4_.buildFromObject(_loc2_.pvp2Season);
      txtLevel.text = _loc4_.pvpGarde.name;
   }
   
   protected function addHead(param1:MovieClip, param2:int) : void
   {
      param1.roleMc.removeChildren();
      var _loc5_:MovieClip = MaterialManager.getIns().getMovieClip("role_circle_head");
      var _loc3_:int = 2000 + int(String(param2).substr(3,1));
      var _loc4_:RoleLoad = new RoleLoad();
      _loc4_.isCenter = true;
      _loc4_.setIdAndName(_loc3_,"head");
      _loc5_.addChild(_loc4_);
      param1.roleMc.addChild(_loc5_);
      var _loc6_:TextField = TextManager.createTextField(1,61,24,21,"center",14,16777215);
      _loc6_.text = "" + userVo.level;
      _loc6_.name = "level";
      param1.addChild(_loc6_);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "roomId":roomId,
         "lock":iconLock.visible
      });
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
