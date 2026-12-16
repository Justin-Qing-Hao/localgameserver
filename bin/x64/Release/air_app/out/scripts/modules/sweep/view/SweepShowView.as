package modules.sweep.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewScroll;
   import org.moon.TextManager;
   
   public class SweepShowView extends BasicViewScroll
   {
      
      private var txtTips:TextField;
      
      private var index:int = 0;
      
      private var itemHeight:int = 0;
      
      public function SweepShowView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         txtTips = TextManager.createTextMultiline(10,10,260,260,18);
         txtTips.text = ItemVoManager.getIns().getTipsContentById(417);
         this.addChild(txtTips);
         this.createScroll(255,0,250,375);
         this.scrollBar.isAutoBottom = true;
         this.scrollBar.visible = false;
      }
      
      public function update(param1:Object) : void
      {
         txtTips.text = "";
         this.scrollBar.visible = true;
         index = index + 1;
         var _loc2_:Item = new Item({
            "name":moduleName,
            "index":index
         });
         _loc2_.y = itemHeight;
         this.addItem(_loc2_);
         _loc2_.update(param1);
         itemHeight += _loc2_.height + 2;
      }
   }
}

import flash.display.Bitmap;
import flash.text.TextField;
import models.managers.PetModelManamger;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.ItemType;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.utils.Scale9Image;

class Item extends BasicView
{
   
   private var index:int = 0;
   
   public function Item(param1:Object)
   {
      this.moduleName = param1.name;
      this.index = param1.index;
      super();
   }
   
   override protected function initialization() : void
   {
      this.addMovieClipAt("showItem");
      this.propMessage = this.createPropBodyMessage(1,80,8,4,2,2);
   }
   
   public function update(param1:Object) : void
   {
      var _loc4_:Array = null;
      var _loc11_:int = 0;
      var _loc8_:Object = null;
      var _loc10_:TextField = null;
      var _loc6_:ItemVo = null;
      var _loc2_:PropBody = null;
      this.createTitleText(1,1,134,"第 " + index + " 轮获得",0,"left",22);
      var _loc7_:String = "";
      Unify.hide(propMessage.array);
      var _loc9_:int = 0;
      if(param1.hasOwnProperty("give"))
      {
         _loc4_ = param1.give;
         _loc11_ = 0;
         while(_loc11_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc11_];
            if(_loc8_.type == "coin" || _loc8_.type == "petAttr")
            {
               if(_loc7_.indexOf("宠物经验") <= 0)
               {
                  switch(_loc8_.subType)
                  {
                     case "spirit":
                        _loc7_ += "灵魂:" + _loc8_.count + "  ";
                        break;
                     case "exp":
                        _loc7_ += "经验:" + _loc8_.count + "  ";
                        break;
                     case "chapterRoleEXP":
                        _loc7_ += "战记角色经验:" + _loc8_.count + "  ";
                        break;
                     case "petEXP":
                        if(PetModelManamger.getIns().getMyFight(_loc8_.index + 1))
                        {
                           _loc7_ += "\n宠物经验:" + _loc8_.count + "  ";
                        }
                  }

               }
            }
            else if(ItemType.isSeven(_loc8_.type))
            {
               _loc6_ = new ItemVo(_loc8_.id,_loc8_.count);
               if(_loc8_.data)
               {
                  _loc6_.buildFromObject(_loc8_);
               }
               propMessage.propBodys[_loc9_].addPropByItemVo(_loc6_);
               propMessage.propBodys[_loc9_].visible = true;
               _loc9_++;
            }
            _loc11_++;
         }
      }
      if(_loc7_.length > 0)
      {
         _loc10_ = TextManager.createTextMultiline(1,30,248,48,16,0);
         _loc10_.text = _loc7_;
         this.addChild(_loc10_);
      }
      addPropBodyEvent(propMessage);
      _loc11_ = int(propMessage.array.length);
      while(--_loc11_ > 0)
      {
         _loc2_ = propMessage.propBodys[_loc11_];
         if(!_loc2_.hasProp)
         {
            _loc2_.removeFromParent(true);
            _loc2_ = null;
            propMessage.propBodys.splice(_loc11_,1);
         }
      }
      var _loc3_:Bitmap = MaterialManager.getIns().getBitmap("input_bg");
      var _loc5_:Scale9Image = new Scale9Image(_loc3_.bitmapData);
      this.addChildAt(_loc5_,0);
      _loc5_.width = this.width;
      _loc5_.height = this.height;
      _loc5_.alpha = 0.2;
   }
}
