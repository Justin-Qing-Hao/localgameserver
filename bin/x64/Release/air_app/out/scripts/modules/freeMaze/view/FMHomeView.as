package modules.freeMaze.view
{
   import localfix.LocalFreeMazeUI;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.view.edit.CreateMazeData;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class FMHomeView extends BasicView
   {
      
      private var saveRead:CreateMazeData;
      
      private var items:Array = [];
      
      public function FMHomeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("homePanel");
         super.render();
         saveRead = new CreateMazeData();
         saveRead.newAddEventListener("CREATE_MAP_DATA",onCreateNew);
         this.update();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(562);
         help.tip.addClickEvent("btn_help",LocalFreeMazeUI.clearDrafts,4);
         LocalFreeMazeUI.home(this,mainPanel);
      }
      
      private function onCreateNew(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         FMConst.mazeName = _loc2_.name;
         this.newDispatchEvent("event-click",_loc2_.data);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         TipsManager.getIns().removeTips();
         this.remove();
         FMProxy.updateMazes();
         var _loc1_:int = MazeDataManager.getIns().mazeCount;
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = this.createItem(MazeDataManager.getIns().getMazeData(_loc3_));
            _loc2_.pos = _loc3_;
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,1,20,20,280,130);
      }
      
      public function updateName(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.pos == param1.pos)
            {
               _loc2_.updateName(param1.name);
            }
            _loc3_++;
         }
      }
      
      private function createItem(param1:Object) : Item
      {
         var _loc2_:Item = new Item(this.moduleName);
         _loc2_.setData(param1);
         _loc2_.newAddEventListener("event-click",onClick);
         this.addChild(_loc2_);
         return _loc2_;
      }
      
      private function remove() : void
      {
         for each(var _loc1_:Item in items)
         {
            _loc1_.removeFromParent(true);
            _loc1_ = null;
         }
         items.length = 0;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var data:Object;
         var level:int;
         var e:MoonEvent = param1;
         var item:Item = e.currentTarget as Item;
         if(item.isLock)
         {
            TipsManager.getIns().removeTips();
            againSure(0,"确定" + item.openStr + "吗？").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  newDispatchEvent("event-click","unlock");
               };
            })();
         }
         else
         {
            data = e.data;
            if(data.data == null)
            {
               level = 38;
               if(Unify.roleLevel(level))
               {
                  this.addChild(saveRead);
                  saveRead.setLenght(item.dataLength);
                  saveRead.open();
               }
               else
               {
                  alert(0,"角色需要达到" + level + "级才可创建");
               }
            }
            else
            {
               item.setRecommend();
               FMConst.mazeName = data.name;
               this.newDispatchEvent("event-click",data.data);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.FreeMazeCommon;
import modules.basic.BasicView;
import modules.freeMaze.model.FMDataVo;
import modules.freeMaze.model.MazeDataManager;
import modules.freeMaze.utils.FMUnify;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var iconCreate:MovieClip;
   
   private var iconUpload:MovieClip;
   
   private var txtName:TextField;
   
   private var mazeVo:FMDataVo;
   
   private var mcbtn:McButton;
   
   private var mcbtnCopy:McButton;
   
   private var mcbtnRename:McButton;
   
   private var tipEvent:TipEvent;
   
   private var cdkey:String;
   
   private var iconLock:MovieClip;
   
   private var btnName:String = "homeItem";
   
   public var openStr:String;
   
   public var pos:int = 0;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.initView();
   }
   
   private function initView() : void
   {
      mcbtn = this.createMcButton(null,null,btnName);
      mcbtn.buttonmc.name = btnName;
      this.addChildAt(mcbtn.buttonmc,0);
      txtName = TextManager.createTextField(100,14,135,27,"center",20);
      this.addChild(txtName);
      iconCreate = mcbtn.buttonmc.iconCreate;
      iconUpload = mcbtn.buttonmc.iconUpload;
      iconLock = mcbtn.buttonmc.iconLock;
      iconLock.visible = iconCreate.visible = iconUpload.visible = false;
      tipEvent = new TipEvent(this);
   }
   
   public function updateName(param1:String) : void
   {
      mazeVo.name = param1;
      txtName.text = param1;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:String = null;
      var _loc3_:String = null;
      mazeVo = param1 as FMDataVo;
      var _loc2_:String = mazeVo.data ? "#5F1E05" : "#996600";
      iconCreate.visible = mazeVo.data ? true : false;
      iconUpload.visible = mazeVo.isRelease;
      txtName.htmlText = TipsManager.selectColor(mazeVo.name,_loc2_);
      if(iconUpload.visible)
      {
         if(!mcbtnCopy)
         {
            _loc4_ = "btn_copy";
            mcbtnCopy = this.createMcButton(null,null,_loc4_);
            mcbtnCopy.buttonmc.x = 336;
            mcbtnCopy.buttonmc.y = 0;
            mcbtnCopy.buttonmc.name = _loc4_;
            cdkey = FMUnify.encode(mazeVo._id);
            tipEvent.addDisplayEvent(_loc4_,0,"我的挑战码：" + cdkey + " 点击可复制");
            _loc4_ = "btn_rename";
            mcbtnRename = this.createMcButton(null,null,_loc4_);
            mcbtnRename.buttonmc.x = 365;
            mcbtnRename.buttonmc.y = 0;
            mcbtnRename.buttonmc.name = _loc4_;
         }
         tipEvent.addDisplayEvent(btnName,0,FMUnify.getTips(mazeVo));
      }
      iconLock.visible = mazeVo.isLock;
      if(iconLock.visible)
      {
         _loc3_ = FreeMazeCommon.yuanbaoOpenPos.split(";")[mazeVo.pos];
         openStr = Unify.tip(580,[_loc3_,mazeVo.pos + 1]);
         tipEvent.addDisplayEvent(btnName,0,openStr);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = null;
      TipsManager.getIns().removeTips();
      if(param1.currentTarget == mcbtn)
      {
         MazeDataManager.getIns().setCurrMaze(mazeVo);
         _loc2_ = {
            "name":txtName.text,
            "data":mazeVo.data
         };
         this.newDispatchEvent("event-click",_loc2_);
      }
      else if(param1.currentTarget == mcbtnCopy)
      {
         Unify.copyString(cdkey);
      }
      else if(param1.currentTarget == mcbtnRename)
      {
         Unify.sendNotification("OPEN_RENAME",{"pos":pos});
      }
   }
   
   public function setRecommend() : void
   {
      FMUnify.recommendRemainTime = mazeVo.recommend;
   }
   
   public function get isLock() : Boolean
   {
      return mazeVo.isLock;
   }
   
   public function get dataLength() : int
   {
      return mazeVo.pos + 4;
   }
   
   override public function dispose() : void
   {
      this.removeMcBtnEvent(mcbtn);
      mcbtn.dispose();
      mcbtn = null;
      super.dispose();
   }
}
