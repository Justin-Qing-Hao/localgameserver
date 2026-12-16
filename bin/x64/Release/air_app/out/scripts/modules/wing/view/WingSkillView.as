package modules.wing.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.WingManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingSkillVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   
   public class WingSkillView extends BasicViewNumPage
   {
      
      protected var wingFacadeVos:Array = [];
      
      protected var items:Array = [];
      
      protected var wingSkillVo:WingSkillVo;
      
      protected var wingVo:WingVo;
      
      protected var btn:McMoreButton;
      
      protected var noOpen:MovieClip;
      
      protected var propBody:PropBody;
      
      protected var txtName:TextField;
      
      protected var txtTip:TextField;
      
      protected var itemCurr:Item;
      
      protected var itemNext:Item;
      
      protected var btnPutOn:McButton;
      
      protected var skillId:int = 0;
      
      public function WingSkillView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("skillPanel");
         super.render();
         btn = this.createMcMoreButton("btn");
         noOpen = this.getMc("noOpen");
         propBody = this.createPropBodyMessage(658,141,1).propBodys[0];
         mainPanel.addChild(propBody.parent);
         propBody.getPropBg().visible = false;
         this.propMessage = this.createPropBodyMessage(695,436,3,3,5);
         mainPanel.addChild(this.propMessage);
         txtName = this.createTextField(627,214,120,25,"center",18,0);
         txtTip = this.createTextField(610,413,164,23,"center",16);
         mainPanel.addChild(txtName);
         mainPanel.addChild(txtTip);
         itemCurr = new Item(this.getMc("item1"));
         itemNext = new Item(this.getMc("item2"));
         createBtnSkill();
         update();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1.currentTarget == btn)
         {
            this.newDispatchEvent("event-click",wingVo.originalWingId);
         }
         else if(param1.currentTarget == btnPutOn)
         {
            if(Unify.isBattle)
            {
               this.alert(1243);
               return;
            }
            _loc3_ = WingManager.getIns().currWingItemVo.id;
            _loc2_ = ClickRoleHead.index;
            if(btnPutOn.data.type == "down")
            {
               _loc3_ = 0;
               _loc2_ = int(btnPutOn.data.index);
            }
            this.newDispatchEvent("change",{
               "wingId":_loc3_,
               "index":_loc2_
            });
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(wingVo != param1)
         {
            wingVo = param1 as WingVo;
            if(wingVo.originalWingSkillId > 0)
            {
               wingSkillVo = Unify.vo(wingVo.originalWingSkillId,"WingSkill");
               wingVo = Unify.vo(wingSkillVo.wingLev,"Wing");
            }
            else
            {
               wingSkillVo = null;
            }
            update();
         }
         else
         {
            update();
         }
      }
      
      public function update() : void
      {
         var _loc13_:ItemVo = null;
         var _loc9_:Boolean = false;
         var _loc12_:Boolean = false;
         var _loc1_:WingSkillVo = null;
         var _loc2_:WingSkillVo = null;
         var _loc4_:Array = null;
         var _loc11_:Array = null;
         var _loc14_:Vector.<ConsumeVo> = undefined;
         var _loc8_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ConsumeVo = null;
         var _loc7_:ItemVo = null;
         var _loc10_:PropBody = null;
         var _loc3_:MovieClip = null;
         if(mainPanel == null)
         {
            return;
         }
         if(wingSkillVo == null)
         {
            propMessage.visible = false;
            noOpen.visible = true;
            noOpen.parent.setChildIndex(noOpen,noOpen.parent.numChildren - 1);
            return;
         }
         _loc13_ = WingManager.getIns().currWingItemVo;
         _loc9_ = false;
         _loc12_ = false;
         skillId = 0;
         if(_loc13_ && _loc13_.wingSkillId > 0)
         {
            wingSkillVo = Unify.vo(_loc13_.wingSkillId,"WingSkill");
            _loc1_ = Unify.vo(wingSkillVo.nextSkillId,"WingSkill");
            _loc9_ = true;
            skillId = wingSkillVo.id;
            _loc12_ = wingSkillVo.nextSkillId == -1;
            if(_loc1_)
            {
               wingVo = Unify.vo(_loc1_.wingLev,"Wing");
            }
         }
         noOpen.visible = false;
         this.propBody.addProp(new Prop(wingSkillVo.originalWingSkillId));
         txtName.text = wingSkillVo.name;
         if(!_loc12_)
         {
            _loc2_ = _loc9_ ? _loc1_ : wingSkillVo;
            _loc4_ = _loc2_.consume_subType.split(",");
            _loc11_ = _loc2_.consume_count.split(",");
            _loc14_ = ConsumeManager.getIns().getShowValues(_loc2_);
            removePropBodyAll(propMessage);
            propMessage.setCenterRank(_loc4_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc15_ = int(_loc4_[_loc8_]);
               _loc5_ = int(_loc11_[_loc8_]);
               _loc6_ = _loc14_[_loc8_];
               _loc7_ = new ItemVo();
               _loc10_ = propMessage.propBodys[_loc8_];
               _loc7_.setItemIdNum(_loc15_,_loc5_);
               _loc10_.addPropByItemVo(_loc7_);
               _loc10_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
               _loc8_++;
            }
            addPropBodyEvent(propMessage);
         }
         itemNext.setShow(_loc9_);
         _loc3_ = this.getMc("arrow");
         _loc3_.visible = _loc9_;
         itemCurr.txtLevel.text = "LV." + wingSkillVo.lev;
         itemCurr.txtTip.text = wingSkillVo.describe;
         txtTip.text = "激活条件：" + wingVo.name;
         btn.currentPage = 0;
         if(_loc9_ == true)
         {
            if(wingSkillVo.nextSkillId > 0)
            {
               txtTip.text = "升级条件：" + wingVo.name;
               itemNext.txtLevel.text = "LV." + _loc1_.lev;
               itemNext.txtTip.text = _loc1_.describe;
               btn.currentPage = 1;
            }
         }
         this.getMc("bestHeight").visible = _loc12_;
         btn.buttonmc.visible = !_loc12_;
         propMessage.visible = !_loc12_;
         txtTip.visible = !_loc12_;
         if(_loc9_)
         {
            _loc3_.visible = !_loc12_;
            itemNext.setShow(!_loc12_);
         }
         updateBtnSkill();
      }
      
      public function updateBtnSkill() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         btnPutOn.buttonmc.visible = skillId > 0;
         btnPutOn.data.txt.text = "出战技能";
         btnPutOn.data.type = "up";
         if(wingSkillVo)
         {
            _loc1_ = [Unify.u1.wingSkill];
            if(Unify.hasP2)
            {
               _loc1_.push(Unify.u2.wingSkill);
            }
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = int(_loc1_[_loc3_]);
               if(skillId == _loc2_)
               {
                  btnPutOn.data.txt.text = "卸下";
                  btnPutOn.data.type = "down";
                  btnPutOn.data.index = _loc3_;
               }
               _loc3_++;
            }
         }
      }
      
      protected function createBtnSkill() : void
      {
         btnPutOn = this.createMcButton("btnPutOn");
         var txt:TextField = this.createTextField(2,4,59,19,"center",13);
         btnPutOn.addText(txt);
         btnPutOn.data.txt = txt;
         btnPutOn.buttonmc.addEventListener("mouseOver",function(param1:*):void
         {
            TipsManager.getIns().showSimpleById(1242,btnPutOn.buttonmc);
         });
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import modules.basic.BasicView;

class Item extends BasicView
{
   
   public var txtLevel:TextField;
   
   public var txtTip:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtLevel = this.createTextField(22,8,37,28,"center",20);
      txtTip = this.createtTitleTextMultiline(86,-5,177,65,"");
      this.mainPanel.addChild(txtLevel);
      this.mainPanel.addChild(txtTip);
   }
   
   public function setShow(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
}
