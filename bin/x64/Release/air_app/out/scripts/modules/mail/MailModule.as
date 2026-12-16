package modules.mail
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.MailManager;
   import com.ywxgame.models.vo.MailVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.ScrollBar;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MailModule extends BasicModule implements IData
   {
      
      private var icon:MovieClip;
      
      private var mcBtn:McMoreButton;
      
      private var vo:MailVo;
      
      private var propNum:int = 6;
      
      private var txtTitle:TextField;
      
      private var txtSender:TextField;
      
      private var txtContent:TextField;
      
      private var scrollBar:ScrollBar;
      
      private var noDataMc:MovieClip;
      
      private var otVos:Array;
      
      public function MailModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         otVos = Unify.vos("ObjectType");
         icon = mainPanel["icon"];
         mcBtn = createMcMoreButton("mcBtn");
         txtSender = createTextField(432,149,365,25,"left",17);
         txtTitle = createTextField(432,179,365,25,"left",17);
         txtContent = TextManager.createTextMultiline(432,215,350,145,17);
         this.addChild(txtContent);
         propMessage = createPropBodyMessage(462,368,propNum,propNum,5,5);
         Unify.hide(icon,mcBtn.buttonmc);
         Unify.hide(propMessage.array);
         createTextField(130,497,130,25,"left",15,15553536,false,0,ItemVoManager.getIns().getTipsContentById(203));
         createScroll();
         noDataMc = getMovieClip("noDataMc");
         hideShowNoData();
      }
      
      public function hideShowNoData() : void
      {
         if(noDataMc)
         {
            if(MailManager.getIns().data.length == 0)
            {
               this.addChild(noDataMc);
            }
            else if(this.contains(noDataMc))
            {
               this.removeChild(noDataMc);
            }
         }
      }
      
      private function createScroll() : void
      {
         scrollBar = CreateComponent.createScroll(null,418,215,350,145,txtContent);
         this.addChild(scrollBar);
      }
      
      public function updateData() : void
      {
         if(MailManager.getIns().data.length == 0)
         {
            Unify.hide(icon,mcBtn.buttonmc,txtSender,txtTitle,txtContent);
            Unify.hide(propMessage.array);
         }
      }
      
      public function setData(param1:Object) : void
      {
         mcBtn.visible = true;
         vo = param1 as MailVo;
         txtSender.text = "发件人：" + vo.sender;
         txtTitle.text = "主题：" + vo.title;
         txtContent.htmlText = vo.content;
         updateProp();
         if(vo.subType)
         {
            mcBtn.currentPage = 0;
            Unify.show(icon);
         }
         else
         {
            mcBtn.currentPage = 1;
            Unify.hide(icon);
         }
      }
      
      private function updateProp() : void
      {
         var _loc10_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc9_:String = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:Object = null;
         Unify.hide(propMessage.array);
         if(vo.subType == null)
         {
            return;
         }
         var _loc4_:Array = vo.subTypes;
         var _loc7_:Array = vo.counts;
         removePropBodyAll(propMessage);
         if(vo.subType != "")
         {
            _loc10_ = 0;
            while(_loc10_ < _loc4_.length)
            {
               _loc1_ = int(_loc4_[_loc10_]);
               _loc3_ = int(_loc7_[_loc10_]);
               _loc2_ = propMessage.propBodys[_loc10_];
               if(_loc1_ > 0)
               {
                  this.setProp(_loc2_,_loc1_,_loc3_);
               }
               else
               {
                  _loc9_ = _loc4_[_loc10_];
                  _loc6_ = int(otVos.length);
                  _loc8_ = 0;
                  while(_loc8_ < _loc6_)
                  {
                     _loc5_ = otVos[_loc8_];
                     if(_loc5_.subType == _loc9_ && _loc5_.propId > 0)
                     {
                        this.setProp(_loc2_,_loc5_.propId,_loc3_);
                     }
                     _loc8_++;
                  }
               }
               _loc10_++;
            }
            addPropBodyEvent(propMessage);
         }
      }
      
      private function setProp(param1:PropBody, param2:int, param3:int) : void
      {
         var _loc4_:ItemVo = new ItemVo();
         _loc4_.setItemIdNum(param2,param3);
         param1.addPropByItemVo(_loc4_);
         param1.visible = true;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",vo);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

