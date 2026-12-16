package modules.chapterRole.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.ChapterRoleManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class CRFaBaoAttrView extends BasicViewNumPage
   {
      
      protected var tm:TextAttrManager;
      
      protected var items:Array = [];
      
      protected var tabbar:McTabBar;
      
      protected var btnUpgarde:McMoreButton;
      
      protected var vo:Object;
      
      protected var isFb:Boolean;
      
      private var txtAttr1:TextField;
      
      private var txtAttr2:TextField;
      
      private var txtTip1:TextField;
      
      private var txtTip2:TextField;
      
      private var txtNum:TextField;
      
      private var title:MovieClip;
      
      private var fbView:MovieClip;
      
      private var fabao:FaBao;
      
      private var fbAttr:MovieClip;
      
      private var tabbar2:McTabBar;
      
      private var reds:Array = [];
      
      public function CRFaBaoAttrView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Item = null;
         mainPanel = addMovieClipAt("faBaoAttrPanel");
         super.render();
         title = this.getMc("title");
         fbView = this.getMc("fbView");
         fbAttr = this.getMc("fbAttr");
         fabao = new FaBao(fbView);
         btnUpgarde = this.createMcMoreButton("btnUpgarde");
         txtAttr1 = this.createtTitleTextMultiline(481,313,340,66,"");
         txtAttr2 = this.createtTitleTextMultiline(481,379,340,66,"");
         txtTip1 = this.createTextField(465,450,349,21,"center",14);
         txtTip2 = this.createTextField(465,467,349,21,"center",14);
         txtNum = this.createTextField(709,511,105,21,"center",14);
         tm = new TextAttrManager(mainPanel);
         tm.chapterFabao();
         _loc5_ = 0;
         while(_loc5_ < tm.txts.length)
         {
            tm.txts[_loc5_].text = "0";
            _loc5_++;
         }
         this.setFB();
         var _loc2_:Array = [];
         _loc5_ = 1;
         while(_loc5_ <= 6)
         {
            _loc4_ = 1;
            while(_loc4_ <= 4)
            {
               _loc1_ = Number(_loc4_ + "00" + _loc5_);
               _loc3_ = new Item(moduleName);
               _loc3_.setData(_loc1_);
               fbAttr.addChild(_loc3_);
               items.push(_loc3_);
               _loc2_.push(_loc3_.getMainPanel());
               _loc4_++;
            }
            _loc5_++;
         }
         Unify.displayRank(items,4,4,-7,25,-2);
         tabbar = this.getMcTabBar(_loc2_);
         tabbar.tabbarIndex = 0;
         tabbar2 = this.getMcTabBar(["btn1","btn2"]);
         tabbar2.tabbarIndex = 0;
      }
      
      private function setFB() : void
      {
         fabao.update();
      }
      
      public function addAndUpdate() : void
      {
         this.setFB();
         vo = fabao.vo;
         this.update();
         tabbar2.tabbarIndex = 0;
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:SkillConfigVO = null;
         var _loc8_:SkillConfigVO = null;
         this.setFB();
         var _loc3_:int = 0;
         var _loc5_:Object = ChapterRoleManager.getIns().amulet;
         var _loc7_:String = "";
         var _loc9_:String = "";
         txtTip1.text = "";
         var _loc4_:Array = vo.attributeV1.split(";");
         btnUpgarde.buttonmc.visible = true;
         if(String(vo.id).substr(0,1) == "9")
         {
            txtNum.text = Unify.getNameAndNumById(101048123);
            isFb = true;
            _loc3_ = int(_loc5_.level);
            _loc2_ = _loc3_ + 1;
            btnUpgarde.currentPage = 1;
            _loc7_ = getNameLevel(vo.name,_loc3_,0) + vo.describe.replace("num",Number(_loc4_[_loc3_]) * 100 + "%");
            if(_loc3_ < vo.levelMax)
            {
               _loc9_ = getNameLevel(vo.name,_loc2_,1) + vo.describe.replace("num",Number(_loc4_[_loc2_]) * 100 + "%");
            }
            else
            {
               _loc9_ = "";
            }
         }
         else
         {
            txtNum.text = Unify.getNameAndNumById(101048124);
            isFb = false;
            _loc3_ = int(_loc5_.talent[vo.id] || 0);
            _loc2_ = _loc3_ + 1;
            btnUpgarde.currentPage = _loc3_ > 0 ? 1 : 0;
            _loc7_ = getNameLevel(vo.name,_loc3_,0) + vo.name + ":" + _loc4_[_loc3_];
            if(_loc3_ < vo.levelMax)
            {
               _loc9_ = getNameLevel(vo.name,_loc2_,1) + vo.name + ":" + _loc4_[_loc2_];
            }
            else
            {
               _loc9_ = "";
            }
            _loc1_ = vo.skillId.split(";");
            if(_loc1_.length > 1)
            {
               _loc6_ = ItemVoManager.getIns().getSkillVo(_loc1_[_loc3_]);
               _loc8_ = ItemVoManager.getIns().getSkillVo(_loc1_[_loc2_]);
               _loc7_ = getNameLevel(vo.name,_loc3_,0) + (_loc6_ ? _loc6_.describe : "无");
               if(_loc3_ < vo.levelMax)
               {
                  _loc2_ = _loc3_ + 1;
                  _loc9_ = getNameLevel(vo.name,_loc2_,1) + _loc8_.describe;
               }
               else
               {
                  _loc9_ = "";
               }
            }
            txtTip1.text = vo.describe;
         }
         txtAttr1.htmlText = _loc7_;
         txtAttr2.htmlText = _loc9_;
         txtTip2.text = "消耗：" + ItemVoManager.getIns().getPropName(vo.subType) + "x" + vo.count;
         if(_loc9_ == "")
         {
            txtTip1.text = "当前已满级";
            txtTip2.text = "";
            btnUpgarde.buttonmc.visible = false;
         }
         this.itemUpdate();
         this.attrUpdate();
         this.updateTitle();
         this.updateRed();
      }
      
      private function updateRed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Sprite = null;
         var _loc2_:Object = ChapterRoleManager.getIns().getFabaoRed();
         _loc3_ = 0;
         while(_loc3_ < reds.length)
         {
            _loc1_ = reds[_loc3_];
            _loc1_.parent.removeChild(_loc1_);
            _loc1_ = null;
            _loc3_++;
         }
         reds.length = 0;
         if(_loc2_.red1)
         {
            _loc1_ = Unify.redSprite;
            mainPanel["btn1"].addChild(_loc1_);
            reds.push(_loc1_);
         }
         if(_loc2_.red2)
         {
            _loc1_ = Unify.redSprite;
            mainPanel["btn2"].addChild(_loc1_);
            reds.push(_loc1_);
         }
      }
      
      private function itemUpdate() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function attrUpdate() : void
      {
         var _loc1_:ItemVo = null;
         var _loc2_:Object = ChapterRoleManager.getIns().talentAttr;
         if(_loc2_)
         {
            _loc1_ = new ItemVo();
            _loc1_.updateFromObject(_loc2_);
            tm.hpMax.text = String(_loc1_.hpMax);
            tm.atk.text = String(_loc1_.atk);
            tm.phyDef.text = String(_loc1_.phyDef);
            tm.hit.text = String(_loc1_.hit);
            tm.dodge.text = String(_loc1_.dodge);
            tm.critical.text = String(_loc1_.critical);
            tm.toughness.text = String(_loc1_.toughness);
            tm.lucky.text = String(_loc1_.lucky);
            tm.guardian.text = String(_loc1_.guardian);
            tm.reHP.text = String(_loc1_.reHP);
         }
      }
      
      private function getNameLevel(param1:String, param2:int, param3:int) : String
      {
         if(param3 == 0)
         {
            return TipsManager.selectColor(vo.name + " 当前等级Lv." + param2,"#3F2212") + "\n";
         }
         return TipsManager.selectColor(vo.name + " 下一等级Lv." + param2,"#3F2212") + "\n";
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(param1.currentTarget == tabbar)
         {
            _loc2_ = tabbar.getButtons()[tabbar.tabbarIndex].buttonmc;
            vo = _loc2_.vo;
         }
         else
         {
            fbView.visible = tabbar2.tabbarIndex == 0;
            fbAttr.visible = tabbar2.tabbarIndex == 1;
            if(tabbar2.tabbarIndex == 0)
            {
               vo = fabao.vo;
            }
            else
            {
               vo = tabbar.getButtons()[tabbar.tabbarIndex].buttonmc.vo;
            }
         }
         this.update();
      }
      
      private function updateTitle() : void
      {
         var _loc1_:int = 1;
         if(!isFb)
         {
            _loc1_ = btnUpgarde.currentPage + 2;
         }
         title.gotoAndStop(_loc1_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = title.currentFrame;
         this.newDispatchEvent("event-click",{"id":vo.id},_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(fabao)
         {
            fabao.dispose();
            fabao = null;
         }
      }
   }
}

import com.greensock.TweenLite;
import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.ChapterRoleManager;
import models.vo.module.ChapterRoleMagicweaponVo;
import models.vo.module.ChapterRoleTalentVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;

class Item extends BasicView
{
   
   protected var iconLoad:IconLoad;
   
   protected var txtName:TextField;
   
   protected var vo:ChapterRoleTalentVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("fbAttrItem");
      iconLoad = new IconLoad();
      this.addChild(iconLoad);
      iconLoad.x = 10;
      iconLoad.y = 5;
      iconLoad.mouseEnabled = false;
      txtName = this.createTextField(0,46,74,21,"center",14);
   }
   
   public function setData(param1:Object) : void
   {
      vo = Unify.vo(param1,"ChapterRoleTalent");
      this.mainPanel.vo = vo;
      iconLoad.load(iconLoad.getIconUrlByType("chapter",vo.icon));
      this.update();
   }
   
   public function update() : void
   {
      var _loc1_:int = 0;
      if(vo)
      {
         _loc1_ = int(ChapterRoleManager.getIns().amulet.talent[vo.id] || 0);
         txtName.text = vo.name + "Lv." + _loc1_;
      }
   }
}

class FaBao extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtTip:TextField;
   
   private var iconLoad:IconLoad;
   
   public var vo:ChapterRoleMagicweaponVo;
   
   public function FaBao(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      txtName = this.createTextField(112,1,115,25,"center",18);
      txtTip = TextManager.createTextMultiline(29,280,282,110,18);
      mainPanel.addChild(txtName);
      mainPanel.addChild(txtTip);
      iconLoad = new IconLoad();
      iconLoad.x = 47;
      iconLoad.y = 30;
      mainPanel.addChild(iconLoad);
      onTweenStart();
   }
   
   public function update() : void
   {
      vo = Unify.vo(ChapterRoleManager.getIns().amulet.id,"ChapterRoleMagicweapon");
      txtName.text = vo.name;
      iconLoad.load(iconLoad.getIconUrlByType("chapter",vo.icon2));
      var _loc3_:Object = ChapterRoleManager.getIns().amulet;
      var _loc4_:String = "";
      var _loc2_:Array = vo.attributeV1.split(";");
      var _loc1_:int = int(_loc3_.level);
      _loc4_ = vo.describe.replace("num",Number(_loc2_[_loc1_]) * 100 + "%");
      txtTip.text = _loc4_;
   }
   
   private function onTweenStart() : void
   {
      if(iconLoad)
      {
         TweenLite.to(iconLoad,1,{
            "y":25,
            "onComplete":onTweenOver
         });
      }
   }
   
   private function onTweenOver() : void
   {
      if(iconLoad)
      {
         TweenLite.to(iconLoad,1,{
            "y":35,
            "onComplete":onTweenStart
         });
      }
   }
   
   override public function dispose() : void
   {
      super.dispose();
      if(iconLoad)
      {
         TweenLite.killTweensOf(iconLoad);
         iconLoad = null;
      }
   }
}
