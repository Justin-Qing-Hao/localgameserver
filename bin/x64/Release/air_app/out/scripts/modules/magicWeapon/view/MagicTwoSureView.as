package modules.magicWeapon.view
{
   import com.ywxgame.face.IUpdateByObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.utils.Unify;
   
   public class MagicTwoSureView extends BasicMagicView implements IUpdateByObject
   {
      
      private var tmOld:TextAttrManager;
      
      private var tmNew:TextAttrManager;
      
      private var itemVoOld:ItemVo;
      
      private var itemVoNew:ItemVo;
      
      private var arrow:Sprite = new Sprite();
      
      private var noValueChange:int = 0;
      
      public var btnReset:SimpleButton;
      
      public var hasBadNum:Boolean = true;
      
      public var isWashCz:Boolean = true;
      
      public function MagicTwoSureView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("twoSurePanel");
         btnReset = getSimpleButton("btnReset");
         super.render();
         tmOld = new TextAttrManager(mainPanel["oldMc"]);
         tmNew = new TextAttrManager(mainPanel["newMc"]);
         tmOld.magicweapon(30,3,false);
         tmNew.magicweapon(30,3,false);
         mainPanel["newMc"].addChild(arrow);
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
      }
      
      public function setReset(param1:Object) : void
      {
         this.addChild(btnReset);
         btnReset.x = 702;
         isWashCz = param1.attr == 1;
         if(isWashCz)
         {
            btnReset.y = 193;
         }
         else
         {
            btnReset.y = 221;
         }
      }
      
      public function updateByObject(param1:Object) : void
      {
         arrow.removeChildren();
         itemVoNew = new ItemVo();
         itemVoNew.buildFromObject(param1.newMagicWeapon);
         tmOld.level.text = "" + itemVoOld.level;
         tmOld.grow.text = "" + itemVoOld.growthRate;
         tmOld.wish.htmlText = getFive(itemVoOld);
         tmOld.hpMax.text = "" + Unify.round(itemVoOld.hpMax);
         tmOld.mpMax.text = "" + Unify.round(itemVoOld.mpMax);
         tmOld.atk.text = "" + Unify.round(itemVoOld.atk);
         tmOld.phyDef.text = "" + Unify.round(itemVoOld.phyDef);
         tmOld.reHP.text = "" + Unify.round(itemVoOld.reHP);
         tmOld.reMP.text = "" + Unify.round(itemVoOld.reMP);
         tmNew.level.text = "" + itemVoNew.level;
         tmNew.grow.text = "" + itemVoNew.growthRate;
         tmNew.wish.htmlText = getFive(itemVoNew);
         tmNew.hpMax.text = "" + Unify.round(itemVoNew.hpMax);
         tmNew.mpMax.text = "" + Unify.round(itemVoNew.mpMax);
         tmNew.atk.text = "" + Unify.round(itemVoNew.atk);
         tmNew.phyDef.text = "" + Unify.round(itemVoNew.phyDef);
         tmNew.reHP.text = "" + Unify.round(itemVoNew.reHP);
         tmNew.reMP.text = "" + Unify.round(itemVoNew.reMP);
         hasBadNum = false;
         noValueChange = 0;
         addArrow(tmNew.grow,itemVoOld.growthRate,itemVoNew.growthRate);
         addArrow(tmNew.hpMax,Unify.round(itemVoOld.hpMax),Unify.round(itemVoNew.hpMax));
         addArrow(tmNew.mpMax,Unify.round(itemVoOld.mpMax),Unify.round(itemVoNew.mpMax));
         addArrow(tmNew.atk,Unify.round(itemVoOld.atk),Unify.round(itemVoNew.atk));
         addArrow(tmNew.phyDef,Unify.round(itemVoOld.phyDef),Unify.round(itemVoNew.phyDef));
         addArrow(tmNew.reHP,Unify.round(itemVoOld.reHP),Unify.round(itemVoNew.reHP));
         addArrow(tmNew.reMP,Unify.round(itemVoOld.reMP),Unify.round(itemVoNew.reMP));
         if(noValueChange == 7)
         {
            hasBadNum = true;
         }
      }
      
      public function get isFiveMax() : Boolean
      {
         var _loc2_:MagicweaponVo = Unify.vo(itemVoNew.id,"Magicweapon");
         return itemVoNew.fiveElements.split(",").length == Number(Unify.vo(_loc2_.quality,"MagicweaponEments").num);
      }
      
      private function addArrow(param1:TextField, param2:Number, param3:Number) : void
      {
         var _loc4_:MovieClip = null;
         if(param2 > param3)
         {
            _loc4_ = getMovieClip("arrow");
            _loc4_.gotoAndStop(2);
            hasBadNum = true;
         }
         else if(param2 < param3)
         {
            _loc4_ = getMovieClip("arrow");
            _loc4_.gotoAndStop(1);
         }
         if(param2 == param3)
         {
            noValueChange = noValueChange + 1;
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

