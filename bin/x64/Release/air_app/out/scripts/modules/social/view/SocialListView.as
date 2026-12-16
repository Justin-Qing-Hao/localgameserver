package modules.social.view
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.ywxgame.face.IData;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.social.model.SocialProxy;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class SocialListView extends BasicViewNumPage implements IData
   {
      
      private var items:Array = [];
      
      private var lists:Array;
      
      private var mcNumberBar:McNumberBar;
      
      private var currentData:Object;
      
      private var btnStart:SimpleButton;
      
      private var btnEnd:SimpleButton;
      
      private var beforeDeleteNum:int = -1;
      
      private var fightId:String;
      
      public var tabbarIndex:int = 0;
      
      public function SocialListView()
      {
         super();
      }
      
      override protected function initModuleName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("listPanel",761,63);
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            mainPanel.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,1,0,0);
         Unify.hide(items);
         createMcNumberBar();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc5_:Item = param1.currentTarget as Item;
         currentData = param1.data;
         var _loc4_:Array = [11];
         var _loc3_:int = UserModelManager.getIns().currentSceneId;
         var _loc2_:SceneConfigVO = ItemVoManager.getIns().getSceneConfigVo(_loc3_);
         if(SocialProxy.btnIndex == 0)
         {
            _loc4_.push(24);
         }
         if(currentData.online == 1)
         {
            if(onlyShowOnline)
            {
               sendFightMessage(currentData);
               return;
            }
            _loc4_.push(10);
            if(_loc2_.dungeonId > 0)
            {
               _loc4_.push(9);
            }
         }
         if(tabbarIndex == 0)
         {
            _loc4_.push(18);
         }
         MenuManager.getIns().commonMenu(_loc5_,MaterialManager.getIns().getClass("menu_button_text"),_loc4_);
         MenuManager.getIns().backFunction = menuBackFunction;
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         MenuManager.getIns().removeMenu();
         this.newDispatchEvent("change",currentData,param1);
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createTextField(72,4,32,23,"center",16,16776960);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.newAddEventListener("change",onChangePage);
         btnStart = _loc1_["btn_start"];
         btnEnd = _loc1_["btn_end"];
         btnStart.addEventListener("click",onStartEnd);
         btnEnd.addEventListener("click",onStartEnd);
      }
      
      protected function onStartEnd(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnStart)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(1);
         }
         else
         {
            mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
         }
      }
      
      private function setStartEndBtn() : void
      {
         buttonIsGray(btnStart,false);
         buttonIsGray(btnEnd,false);
         if(mcNumberBar.currentPage == 1)
         {
            buttonIsGray(btnStart,true);
            if(mcNumberBar.totalPage == 1)
            {
               buttonIsGray(btnEnd,true);
            }
         }
         else if(mcNumberBar.currentPage == mcNumberBar.totalPage)
         {
            buttonIsGray(btnEnd,true);
         }
      }
      
      private function onChangePage(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         recordPage = int(param1.data) - 1;
         setStartEndBtn();
         Unify.hide(items);
         if(lists)
         {
            _loc4_ = 0;
            while(_loc4_ < onePageNum)
            {
               _loc3_ = _loc4_ + recordPage * onePageNum;
               if(_loc3_ < lists.length)
               {
                  _loc2_ = items[_loc4_];
                  _loc2_.visible = true;
                  _loc2_.setData(lists[_loc3_]);
               }
               _loc4_++;
            }
         }
      }
      
      public function setData(param1:Object) : void
      {
         lists = param1 as Array;
         var _loc2_:int = Math.ceil(lists.length / onePageNum);
         mcNumberBar.totalPage = _loc2_ == 0 ? 1 : _loc2_;
         mcNumberBar.reset();
         if(beforeDeleteNum > 0)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(beforeDeleteNum);
         }
      }
      
      public function updateBeforeDeleteNum() : void
      {
         beforeDeleteNum = mcNumberBar.currentPage;
      }
      
      public function setType(param1:*) : void
      {
         this.fightId = param1;
      }
      
      public function get onlyShowOnline() : Boolean
      {
         return !!this.fightId;
      }
      
      protected function sendFightMessage(param1:Object) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:String = null;
         var _loc5_:Number = NaN;
         var _loc4_:Object = null;
         if(!Unify.hasCdTime("sendFightMessage",2,"请勿频繁发送"))
         {
            _loc3_ = ClickRoleHead.userVo.charId;
            _loc2_ = param1.name;
            _loc5_ = Number(param1.charId);
            _loc4_ = {
               "otherCharId":_loc5_,
               "otherName":_loc2_,
               "fightId":fightId,
               "charId":_loc3_,
               "name":Unify.getUseName(-1),
               "uid":GameData.uid,
               "targetId":param1.uid,
               "contentLength":2,
               "content":"挑战"
            };
            Unify.facade.sendNotification("CMD_CREATE_CHAT_PRIVATE",_loc4_);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            mcNumberBar.dispose();
            mcNumberBar = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.Sprite;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.ManHead;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var mcBtn:McButton;
   
   private var txt:TextField;
   
   private var head:ManHead;
   
   private var data:Object;
   
   private var mask:Sprite;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("itemPanel");
      mcBtn = createMcButton("mcbtn");
      txt = createTextField(52,11,113,23,"left");
      head = new ManHead();
      head.scaleX = head.scaleY = 0.6;
      head.x = 13;
      head.y = 4;
      mask = BasicUI.getCircle(18,0,head.x + 18,head.y + 18);
      this.addChild(mask);
      this.addChild(head);
      head.mask = mask;
      setNoMouseEvent(head);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",data);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      head.removeChildren();
      CreateComponent.getRoleHead(head,param1.charId);
      var _loc3_:Array = ["#444444","#502200"];
      var _loc2_:String = _loc3_[param1.online];
      txt.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.notesName || param1.name),_loc2_);
      imageIsGray(head,param1.online == 0);
   }
}
