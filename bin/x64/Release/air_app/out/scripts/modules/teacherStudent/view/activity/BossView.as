package modules.teacherStudent.view.activity
{
   import com.ywxgame.models.manager.TSManager;
   import flash.text.TextField;
   import modules.basic.BasicHelp;
   import modules.teacherStudent.view.myBasic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class BossView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var txtNum:TextField;
      
      public function BossView()
      {
         super(0);
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("bossPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(727);
         txtNum = this.createTextField(370,480,237,24,"center",18);
         var _loc2_:Array = Unify.vos("TeacherDungeon");
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,3,10,0,88,134);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = items[_loc3_];
            if(_loc3_ < _loc2_.length)
            {
               _loc1_.setVo(_loc2_[_loc3_]);
            }
            else
            {
               _loc1_.unopenHandler();
            }
            _loc1_.setType(this.type);
            _loc3_++;
         }
         this.update();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setType(this.type);
            _loc3_++;
         }
         if(this.type == 0)
         {
            _loc1_ = TSManager.getIns().studentChallengeWeekNum;
            _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
            txtNum.text = Unify.tip(731,_loc1_);
         }
         else
         {
            txtNum.text = Unify.tip(728);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.net.AssetItem;
import com.wdcgame.net.AssetManager;
import com.wdcgame.net.AssetsURL;
import com.ywxgame.models.manager.TSManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.TeacherDungeonVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var txtTips:TextField;
   
   private var btn:McMoreButton;
   
   private var vo:TeacherDungeonVo;
   
   private var cartoon:MovieClip;
   
   private var iconLoad:IconLoad;
   
   private var unopen:MovieClip;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("bossItem");
      this.btn = this.createMcMoreButton("btn");
      this.btn.buttonmc.visible = false;
      iconLoad = new IconLoad();
      iconLoad.x = 17;
      iconLoad.y = 33;
      this.addChild(iconLoad);
      txtTips = this.createTextField(36,306,173,19,"center",14);
      this.propMessage = this.createPropBodyMessage(12,202,3,3,5);
      this.unopen = this.mainPanel.unopen;
      this.unopen.visible = false;
      this.unopen.x = this.unopen.y = 0;
      this.addChild(this.unopen);
   }
   
   public function unopenHandler() : void
   {
      this.unopen.visible = true;
   }
   
   public function get dungeonId() : int
   {
      return vo ? vo.id : 0;
   }
   
   public function setVo(param1:Object) : void
   {
      this.vo = param1 as TeacherDungeonVo;
      this.btn.buttonmc.visible = true;
      this.addCartoon();
      this.iconLoad.load(this.iconLoad.getIconUrl("teacherStudent/" + vo.iconName));
   }
   
   private function addCartoon() : void
   {
      var _loc1_:String = AssetsURL.getIconUrl("teacherStudent/" + vo.showSwf);
      AssetManager.getIns().loadAsset(_loc1_,"swf",onLoadComplete);
   }
   
   private function onLoadComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      cartoon = _loc2_.loaderInfo.loader.content as MovieClip;
      cartoon.x = 120;
      cartoon.y = 178;
      this.addChild(cartoon);
   }
   
   public function setType(param1:int) : void
   {
      var _loc3_:Boolean = false;
      var _loc2_:Vector.<Number> = undefined;
      var _loc4_:int = 0;
      var _loc5_:int = 0;
      this.btn.currentPage = param1;
      this.btn.buttonIsEnabled(true);
      txtTips.text = "";
      if(param1 == 0)
      {
         _loc3_ = dungeonId == TSManager.getIns().dungeonId;
         this.btn.buttonIsEnabled(_loc3_);
         if(_loc3_ == false)
         {
            txtTips.text = Unify.tip(733);
         }
      }
      if(vo)
      {
         propMessage.x = 120;
         this.removePropBodyAll(propMessage);
         _loc2_ = param1 == 1 ? vo.teacherShowItem : vo.studentShowItem;
         _loc4_ = int(_loc2_.length);
         this.propMessage.setCenterRank(_loc4_);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            this.propMessage.propBodys[_loc5_].addPropByItemVo(new ItemVo(_loc2_[_loc5_],0));
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(btn.currentPage == 0)
      {
         if(TSManager.getIns().studentChallengeWeekNum <= 0)
         {
            alert(729);
            return;
         }
         if(TSManager.getIns().myTeacherLiking < TSManager.getIns().helpVo.studentLiking)
         {
            alert(730);
            return;
         }
      }
      this.newDispatchEvent("event-click",{"dungeonId":dungeonId});
   }
   
   override public function dispose() : void
   {
      if(cartoon)
      {
         if(cartoon.parent)
         {
            cartoon.parent.removeChild(cartoon);
         }
         cartoon = null;
      }
      this.removeMcBtnEvent(this.btn);
      super.dispose();
   }
}
