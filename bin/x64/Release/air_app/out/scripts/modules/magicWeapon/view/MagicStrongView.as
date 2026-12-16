package modules.magicWeapon.view
{
   import com.ywxgame.face.IUpdateByObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.MagicweaponEmentsVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class MagicStrongView extends BasicMagicView implements IUpdateByObject
   {
      
      private var tmOld:TextAttrManager;
      
      private var tmNew:TextAttrManager;
      
      private var itemVoOld:ItemVo;
      
      private var itemVoNew:ItemVo;
      
      private var arrow:Sprite = new Sprite();
      
      private var tabbar:McTabBar;
      
      private var mcBtns:Array = [];
      
      private var txtCz:TextField;
      
      private var txtWx:TextField;
      
      private var txtCurr:TextField;
      
      private var txtTotal:TextField;
      
      private var money:int = 0;
      
      private var attr:int = 0;
      
      private var fiveList:Array = [];
      
      public function MagicStrongView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McMoreButton = null;
         mainPanel = addMovieClip("strongWashPanel");
         super.render();
         tmOld = new TextAttrManager(mainPanel["oldMc"]);
         tmNew = new TextAttrManager(mainPanel["newMc"]);
         tmOld.magicweapon(30,3,false);
         tmNew.magicweapon(30,3,false);
         mainPanel["newMc"].addChild(arrow);
         tabbar = this.getMcTabBar(["btn_cz","btn_wx"]);
         tabbar.tabbarIndex = -1;
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc1_ = this.createMcMoreButton("wx" + _loc3_);
            _loc1_.visible = false;
            mcBtns.push(_loc1_);
            _loc3_++;
         }
         txtCz = this.createTextField(418,414,49,20,"center",14);
         txtWx = this.createTextField(482,414,49,20,"center",14);
         txtCurr = this.createTextField(404,439,140,23,"center",16);
         txtTotal = this.createTextField(571,477,164,23,"left",16);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1139);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc2_.currentPage == 0 && fiveList.length == 4)
         {
            this.alert(1136);
            return;
         }
         _loc2_.currentPage = 1 - _loc2_.currentPage;
         fiveList.length = 0;
         _loc3_ = 0;
         while(_loc3_ < mcBtns.length)
         {
            if(mcBtns[_loc3_].currentPage == 1)
            {
               fiveList.push(_loc3_ + 1);
            }
            _loc3_++;
         }
         if(fiveList.length == 4)
         {
            sendMessage(2);
         }
         else
         {
            setTmNewMark();
         }
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         itemVoOld = currentItemVo;
      }
      
      override public function updateItemVo(param1:Object) : void
      {
         super.updateItemVo(param1);
         itemVoOld = currentItemVo;
         updateByObject({});
         updateText();
         tabbar.tabbarIndex = -1;
         Unify.hide(mcBtns);
         setBtn(false);
      }
      
      protected function setBtn(param1:Boolean) : void
      {
         this.btnIsMouseEnabled(this.getBtn("btn_sure"),param1);
      }
      
      private function updateText() : void
      {
         var _loc3_:MagicweaponVo = Unify.vo(itemVoOld.id,"Magicweapon");
         var _loc2_:Array = _loc3_.growthRate.split(";");
         var _loc1_:MagicweaponEmentsVo = Unify.vo(itemVoOld.quality,"MagicweaponEments");
         txtCz.text = Math.ceil((_loc2_[1] - _loc2_[0] + 1) * CommonConfig.consumeMagSRValue1) + "";
         txtWx.text = Math.ceil(1 / (_loc1_.elements4 / 100) * CommonConfig.consumeMagSRValue2) + "";
         txtTotal.text = "圣光值：" + itemVoOld.srValue;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         money = [txtCz.text,txtWx.text][tabbar.tabbarIndex];
         txtCurr.text = "消耗圣光值：" + money;
         _loc2_ = 0;
         while(_loc2_ < mcBtns.length)
         {
            mcBtns[_loc2_].currentPage = 0;
            mcBtns[_loc2_].visible = !!tabbar.tabbarIndex;
            _loc2_++;
         }
         if(tabbar.tabbarIndex == 0)
         {
            sendMessage(1);
         }
         else
         {
            setTmNewMark();
         }
         setBtn(true);
      }
      
      private function sendMessage(param1:int) : void
      {
         attr = param1;
         this.newDispatchEvent("event-click");
         this.addCover(1);
      }
      
      public function get isCan() : Boolean
      {
         var _loc1_:TextField = null;
         if(itemVoOld.srValue >= money)
         {
            if(tabbar.tabbarIndex == 0)
            {
               if(tmOld.grow.text == tmNew.grow.text)
               {
                  this.alert(1140);
                  return false;
               }
               return true;
            }
            _loc1_ = new TextField();
            itemVoNew && (_loc1_.htmlText = getFive(itemVoNew));
            if(fiveList.length < 4)
            {
               this.alert(1137);
               return false;
            }
            if(tmOld.wish.text == _loc1_.text)
            {
               this.alert(1141);
               return false;
            }
            return true;
         }
         this.alert(0,"圣光值不足");
         return false;
      }
      
      public function get tips() : String
      {
         return Unify.tip(1134 + tabbar.tabbarIndex,money);
      }
      
      public function get param() : Object
      {
         return {
            "entityId":itemVoOld.entityId,
            "attr":attr,
            "fiveList":fiveList
         };
      }
      
      public function updateByObject(param1:Object) : void
      {
         arrow.removeChildren();
         tmOld.level.text = "" + itemVoOld.level;
         tmOld.grow.text = "" + itemVoOld.growthRate;
         tmOld.wish.htmlText = getFive(itemVoOld);
         tmOld.hpMax.text = "" + Unify.round(itemVoOld.hpMax);
         tmOld.mpMax.text = "" + Unify.round(itemVoOld.mpMax);
         tmOld.atk.text = "" + Unify.round(itemVoOld.atk);
         tmOld.phyDef.text = "" + Unify.round(itemVoOld.phyDef);
         tmOld.reHP.text = "" + Unify.round(itemVoOld.reHP);
         tmOld.reMP.text = "" + Unify.round(itemVoOld.reMP);
         if(param1.newMagicWeapon)
         {
            itemVoNew = new ItemVo();
            itemVoNew.buildFromObject(param1.newMagicWeapon);
            tmNew.level.text = "" + itemVoNew.level;
            tmNew.grow.text = "" + itemVoNew.growthRate;
            tmNew.wish.htmlText = getFive(itemVoNew);
            tmNew.hpMax.text = "" + Unify.round(itemVoNew.hpMax);
            tmNew.mpMax.text = "" + Unify.round(itemVoNew.mpMax);
            tmNew.atk.text = "" + Unify.round(itemVoNew.atk);
            tmNew.phyDef.text = "" + Unify.round(itemVoNew.phyDef);
            tmNew.reHP.text = "" + Unify.round(itemVoNew.reHP);
            tmNew.reMP.text = "" + Unify.round(itemVoNew.reMP);
            addArrow(tmNew.grow,itemVoOld.growthRate,itemVoNew.growthRate);
            addArrow(tmNew.hpMax,Unify.round(itemVoOld.hpMax),Unify.round(itemVoNew.hpMax));
            addArrow(tmNew.mpMax,Unify.round(itemVoOld.mpMax),Unify.round(itemVoNew.mpMax));
            addArrow(tmNew.atk,Unify.round(itemVoOld.atk),Unify.round(itemVoNew.atk));
            addArrow(tmNew.phyDef,Unify.round(itemVoOld.phyDef),Unify.round(itemVoNew.phyDef));
            addArrow(tmNew.reHP,Unify.round(itemVoOld.reHP),Unify.round(itemVoNew.reHP));
            addArrow(tmNew.reMP,Unify.round(itemVoOld.reMP),Unify.round(itemVoNew.reMP));
         }
         else
         {
            setTmNewMark();
         }
         if(tabbar.tabbarIndex == 1)
         {
            tmNew.wish.htmlText = "";
         }
      }
      
      private function setTmNewMark() : void
      {
         arrow.removeChildren();
         tmNew.level.text = "？";
         tmNew.grow.text = "？";
         tmNew.wish.htmlText = "？";
         tmNew.hpMax.text = "？";
         tmNew.mpMax.text = "？";
         tmNew.atk.text = "？";
         tmNew.phyDef.text = "？";
         tmNew.reHP.text = "？";
         tmNew.reMP.text = "？";
         fiveList.length = 0;
      }
      
      private function addArrow(param1:TextField, param2:Number, param3:Number) : void
      {
         var _loc4_:MovieClip = null;
         if(param2 > param3)
         {
            _loc4_ = getMovieClip("arrow");
            _loc4_.gotoAndStop(2);
         }
         else if(param2 < param3)
         {
            _loc4_ = getMovieClip("arrow");
            _loc4_.gotoAndStop(1);
         }
         if(param2 == param3)
         {
         }
         if(_loc4_)
         {
            arrow.addChild(_loc4_);
            _loc4_.x = 160;
            _loc4_.y = param1.y;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

