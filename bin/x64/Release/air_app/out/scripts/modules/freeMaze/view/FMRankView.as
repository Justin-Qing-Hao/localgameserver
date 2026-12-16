package modules.freeMaze.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.jobRank.view.JobRankListView;
   import modules.jobRank.view.RankItem;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FMRankView extends JobRankListView
   {
      
      private var labelRandom:int = 110;
      
      private var labels:Array = [{
         "name":"推荐榜",
         "type":80
      },{
         "name":"标准榜",
         "type":90
      },{
         "name":"最新榜",
         "type":100
      },{
         "name":"随机榜",
         "type":labelRandom
      }];
      
      private var labelIdex:int;
      
      private var tabbar:McTabBar;
      
      private var targetChallenge:TargetChallenge;
      
      private var btnChange:SimpleButton;
      
      private var txtTime:TextField;
      
      public function FMRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:TextField = null;
         mainPanel = addMovieClipAt("rankPanel");
         super.render();
         this.addBtnEventByName("btn_close");
         this.btnChange = this.addBtnEventByName("btn_change");
         txtTime = this.createTextField(524,512,27,27,"center",18,16777215);
         labelIdex = labels.length;
         var _loc1_:Array = [];
         var _loc3_:int = int(labels.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = this.getMovieClip("rankLabel");
            _loc4_ = this.createTextField(8,7,62,25,"center",18);
            _loc4_.text = labels[_loc5_].name;
            _loc2_.addChild(_loc4_);
            this.addChild(_loc2_);
            _loc1_.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(_loc1_,_loc3_,1,1,100,76);
         this.tabbar = this.getArrayMcTabBar(_loc1_);
         this.tabbar.tabbarIndex = 0;
         targetChallenge = new TargetChallenge(this.mainPanel["targetChallenge"]);
         targetChallenge.newAddEventListener("event-click",onSend);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnChange)
         {
            this.newDispatchEvent("event-click","random");
         }
         else
         {
            this.newDispatchEvent("event-click","close");
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         type = labels[tabbar.tabbarIndex].type;
         setTypePage({
            "page":1,
            "type":type
         });
         this.updateBtn();
      }
      
      public function updateBtn() : void
      {
         var btn:SimpleButton;
         var time:ITime;
         var onTime:*;
         btnChange.visible = type == labelRandom;
         txtTime.visible = btnChange.visible;
         if(txtTime)
         {
            txtTime.text = "";
            btn = this.getBtn("btn_change");
            time = TimeFactory.getIns().getContentTime("FMProxy-getRecommend");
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
      
      override public function setTypePage(param1:Object) : void
      {
         type = param1.type;
         page = param1.page;
         current = page;
         removeMcPageBar();
         var _loc2_:Array = datas[type] == null ? null : datas[type][page];
         if(_loc2_)
         {
            showList();
         }
         else
         {
            requestData();
         }
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this,"freeMaze");
            _loc1_.newAddEventListener("event-click",onSend);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,98,136);
         Unify.hide(items);
      }
      
      private function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override public function setData(param1:Object) : void
      {
         if(!datas.hasOwnProperty(type))
         {
            datas[type] = {};
         }
         if(param1.hasOwnProperty("type"))
         {
            type = param1.type;
         }
         if(param1.hasOwnProperty("page"))
         {
            page = param1.page;
         }
         datas[type]["total"] = param1.maxCount;
         datas[type][page] = param1.rows;
         showList();
         if(type == labelRandom)
         {
            this.updateBtn();
         }
      }
      
      override protected function requestData() : void
      {
         var _loc1_:int = mcPageBar != null ? mcPageBar.currentPage : current;
         this.newDispatchEvent("change",{
            "type":type,
            "page":_loc1_
         });
      }
      
      override protected function showList() : void
      {
         total = datas[type]["total"];
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(460,510);
            }
         }
         updateNextPage();
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:RankItem = null;
         Unify.hide(items);
         var _loc7_:Array = datas[type][param1];
         var _loc2_:int = param1 - 1;
         if(_loc7_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc5_ = _loc6_ + _loc2_ * listNum;
               _loc4_ = _loc7_[_loc6_];
               _loc4_["rank"] = _loc5_;
               if(_loc6_ < listNum)
               {
                  _loc3_ = items[_loc6_];
                  _loc3_.visible = true;
                  _loc3_.setData(_loc7_[_loc6_]);
               }
               _loc6_++;
            }
         }
         else
         {
            requestData();
         }
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.removeFromParent(true);
            tabbar = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import modules.basic.BasicView;
import modules.freeMaze.model.FMDataVo;
import modules.freeMaze.utils.FMUnify;
import modules.jobRank.view.RankItem;
import modules.utils.IconLoad;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.InputText;
import org.moon.TipsManager;

class Item extends RankItem
{
   
   protected var iconLoad:IconLoad;
   
   protected var txtNameUse:TextField;
   
   protected var txtNameMaze:TextField;
   
   protected var txtPass:TextField;
   
   protected var txtTotal:TextField;
   
   protected var pos:Number;
   
   protected var ybIcon:MovieClip;
   
   protected var vo:FMDataVo;
   
   protected var tipEvent:TipEvent;
   
   public function Item(param1:Sprite = null, param2:String = null)
   {
      super(param1,param2);
   }
   
   override protected function initText() : void
   {
      colors = ["#FFFF99","#FFFF99","#FFFF99","#FFFF99"];
      txtRank = createTextField(2,9,50,25,"center",18);
      txtNameUse = createTextField(100,9,138,25,"center",18);
      txtNameMaze = createTextField(250,9,117,25,"center",18);
      txtPass = createTextField(398,9,110,25,"center",18);
      txtTotal = createTextField(492,9,110,25,"center",18);
      txtNameUse.name = "uid";
      mainPanel.addChild(txtNameUse);
      txtNameMaze.name = "mazeName";
      mainPanel.addChild(txtNameMaze);
      txtPass.name = "txtPass";
      mainPanel.addChild(txtPass);
      this.addBtnEventByName("btn_go");
      ybIcon = this.getMc("ybIcon");
      tipEvent = new TipEvent(this.mainPanel);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      TipsManager.getIns().removeTips();
      if(GameData.uid == uid)
      {
         alert(0,"不可以挑战自己的迷宫");
      }
      else
      {
         this.newDispatchEvent("event-click",{
            "uid":uid,
            "pos":pos
         });
      }
   }
   
   override public function setData(param1:Object) : void
   {
      var rank:int;
      var color:String;
      var cdkey:String;
      var data:Object = param1;
      var showTip:* = function():void
      {
         alert(0,"UID:" + data.uid + "，剩余元宝：" + data.yuanbao);
      };
      var onCopy:* = function():void
      {
         Unify.copyString(cdkey);
      };
      tipEvent.removeAll();
      vo = new FMDataVo();
      vo.buildFromObject(data);
      rank = data.rank + 1;
      uid = vo.uid;
      pos = vo._id.split("_")[1];
      rankIcon.visible = false;
      txtRank.visible = false;
      if(rank <= 3)
      {
         color = colors[rank];
         rankIcon.gotoAndStop(rank);
         rankIcon.visible = true;
      }
      else
      {
         color = colors[3];
         txtRank.visible = true;
      }
      this.setValue(data,color);
      ybIcon.visible = vo.yuanbao > 0;
      if(ybIcon.visible)
      {
         tipEvent.addDisplayEvent("ybIcon",0,Unify.tip(576));
      }
      tipEvent.addDisplayEvent("btn_go",0,FMUnify.getTips(vo));
      tipEvent.addClickEvent("ybIcon",showTip,4);
      cdkey = FMUnify.encode(data._id);
      tipEvent.addDisplayEvent("mazeName",0,"挑战码：" + cdkey + " 点击可复制");
      tipEvent.addClickEvent("mazeName",onCopy,1);
   }
   
   override protected function setValue(param1:Object, param2:String) : void
   {
      var _loc3_:String = FMUnify.getPass(param1);
      txtRank.htmlText = TipsManager.selectColor(param1.rank + 1,param2);
      txtNameUse.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.username),"#000000");
      txtNameMaze.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.name),param2);
      txtPass.htmlText = TipsManager.selectColor(_loc3_,param2);
      txtTotal.htmlText = TipsManager.selectColor(param1.inCnt,param2);
   }
}

class TargetChallenge extends BasicView
{
   
   private var input:InputText;
   
   public function TargetChallenge(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      input = new InputText(4,4,110,23,"none",16);
      input.setOrigin("请输入挑战码",6233605);
      this.mainPanel.addChild(input);
      this.addBtnEventByName("btn_go");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc3_:String = FMUnify.decode(input.value);
      var _loc4_:Array = _loc3_.split("_");
      var _loc2_:Number = Number(_loc4_[0]);
      var _loc5_:Number = Number(_loc4_[1]);
      if(GameData.uid == _loc2_)
      {
         alert(0,"不可以挑战自己的迷宫");
      }
      else if(!isNaN(_loc2_))
      {
         this.newDispatchEvent("event-click",{
            "uid":_loc2_,
            "pos":_loc5_
         });
      }
      else
      {
         alert(0,"挑战码错误");
      }
   }
}
