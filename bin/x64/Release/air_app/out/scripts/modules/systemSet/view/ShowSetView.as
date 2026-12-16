package modules.systemSet.view
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.GameDataSystemData;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.systemSet.model.SystemVo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.utils.Scale9Image;
   
   public class ShowSetView extends BasicView
   {
      
      private var showBg:Scale9Image;
      
      private var mcNumberBar:McNumberBar;
      
      private const LABEL_tm:String = "tm";
      
      private const LABEL_qt:String = "qt";
      
      private const LABEL_receivePk:String = "receivePk";
      
      private const LABEL_showPet:String = "showPet";
      
      private const LABEL_st:String = "st";
      
      private const LABEL_hy:String = "hy";
      
      private var items:Array = [];
      
      private var cityIn:Array = ["hy","tm","receivePk","showPet"];
      
      private var cityOut:Array = ["receivePk","showPet"];
      
      private var labels:Array = [];
      
      private var openNum:int = 4;
      
      public function ShowSetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("showSet");
         super.render();
         initData();
         createBg();
         createMcNumberBar();
         createItem();
         setData();
      }
      
      private function initData() : void
      {
         var _loc2_:int = UserModelManager.getIns().currentSceneId;
         var _loc1_:SceneConfigVO = ItemVoManager.getIns().getSceneConfigVo(_loc2_);
         if(_loc1_.outside == 0)
         {
            labels = cityIn;
         }
         else
         {
            labels = cityOut;
         }
         openNum = labels.length;
      }
      
      private function setData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         var _loc3_:SystemVo = GameDataSystemData.systemData.readSo();
         mcNumberBar.currentPage = _loc3_.screenShowNum;
         mcNumberBar.updateText();
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            switch(_loc1_.label)
            {
               case "tm":
                  _loc1_.setShow(_loc3_.screenShowUnion);
                  break;
               case "st":
                  _loc1_.setShow(_loc3_.screenShowTeacherStudent);
                  break;
               case "hy":
                  _loc1_.setShow(_loc3_.screenShowFriend);
                  break;
               case "qt":
                  _loc1_.setShow(_loc3_.screenShowOther);
                  break;
               case "receivePk":
                  _loc1_.setShow(_loc3_.screenReceivePK);
                  break;
               case "showPet":
                  _loc1_.setShow(_loc3_.screenShowPet);
            }
            _loc2_++;
         }
      }
      
      private function createBg() : void
      {
         mainPanel["showBg"].visible = false;
         showBg = new Scale9Image(mainPanel["showBg"]);
         showBg.scale9Grid = new Rectangle(130,130,10,10);
         showBg.height = 290 + (openNum - 2) * 60;
         showBg.x = mainPanel["showBg"].x;
         showBg.y = 590 - showBg.height >> 1;
         mainPanel.addChildAt(showBg,1);
         mainPanel["title"].y = showBg.y + 16;
         mainPanel["btn_close"].y = showBg.y;
         mainPanel["showNumPanel"].y = showBg.y + 66;
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createTextField(32,2,40,23,"center",16,0);
         var _loc1_:MovieClip = mainPanel["showNumPanel"]["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.totalPage = CommonConfig.screenMaxNum;
         mcNumberBar.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"label":param1.data};
         if(param1.type == "change")
         {
            _loc2_.label = "num";
            _loc2_.num = mcNumberBar.currentPage;
         }
         this.newDispatchEvent("change",_loc2_);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < labels.length)
         {
            if(_loc3_ < openNum)
            {
               _loc2_ = new Item(this.moduleName,labels[_loc3_]);
               _loc2_.newAddEventListener("event-up",onSendMessage);
               items.push(_loc2_);
               mainPanel.addChild(_loc2_);
            }
            _loc3_++;
         }
         var _loc1_:int = 10;
         Unify.displayRank(items,1,0,_loc1_,mainPanel["showNumPanel"].x,mainPanel["showNumPanel"].y + _loc2_.height + _loc1_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import modules.basic.BasicView;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var mcMoreBtn:McMoreButton;
   
   public var label:String;
   
   public function Item(param1:String, param2:String)
   {
      this.moduleName = param1;
      this.label = param2;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("showItem");
      mcMoreBtn = createMcMoreButton("btn_gx");
      mainPanel["nameMc"].gotoAndStop(label);
   }
   
   public function setShow(param1:int) : void
   {
      mcMoreBtn.currentPage = 1 - param1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      mcMoreBtn.currentPage = 1 - mcMoreBtn.currentPage;
      this.newDispatchEvent("event-up",label);
   }
   
   public function setData(param1:Object) : void
   {
   }
}
