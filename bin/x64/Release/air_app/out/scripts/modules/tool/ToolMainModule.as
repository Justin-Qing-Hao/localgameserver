package modules.tool
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.MailManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.SocialManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SafeLevVo;
   import modules.BasicModule;
   import modules.abc.RoleHeadView;
   import modules.utils.DisplayObjectTips;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   
   public class ToolMainModule extends BasicModule implements IData
   {
      
      private var roleHeadView:RoleHeadView;
      
      private var txtName:TextField;
      
      private var btnShowHide:McMoreButton;
      
      private var btnArrow:McMoreButton;
      
      private var btnCityWorld:McMoreButton;
      
      private var effects:Dictionary = new Dictionary();
      
      private var disTips:DisplayObjectTips;
      
      private var rectBtn:Sprite;
      
      public function ToolMainModule()
      {
         super();
      }
      
      private var forgeSkin:SimpleButton;
      private var challengeSkin:SimpleButton;
      private var yuxu:Boolean = false;

      public function get isShowRefineEquip() : Boolean
      {
         return yuxu;
      }

      // 单机底栏会按已解锁的功能重排。交换四态保留原按钮的位置、点击和解锁逻辑。
      private function swapSkin(button:SimpleButton, skin:SimpleButton) : void
      {
         for each(var state:String in ["upState","overState","downState","hitTestState"])
         {
            var saved:DisplayObject = button[state];
            button[state] = skin[state];
            skin[state] = saved;
         }
      }

      public function updateScene(town:Object) : void
      {
         if(!town || !town.sceneConfig || !forgeSkin || !challengeSkin) return;
         var next:Boolean = town.sceneConfig.assetName == "scene7";
         if(yuxu == next) return;
         yuxu = next;
         swapSkin(mainPanel.btn_qh,forgeSkin);
         swapSkin(mainPanel.createTeam,challengeSkin);
         removeEffect("btn_qh");
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         forgeSkin = mainPanel["refineEquip"];
         challengeSkin = mainPanel["createTeam2"];
         if(forgeSkin) mainPanel.removeChild(forgeSkin);
         if(challengeSkin) mainPanel.removeChild(challengeSkin);
         super.render();
         btnShowHide = createMcMoreButton("btn_yc");
         btnCityWorld = createMcMoreButton("btn_zc");
         btnArrow = createMcMoreButton("arrowBar");
         btnCityWorld.currentPage = 1;
         txtName = createTextField(850,1,84,23,"center",16,16777164);
         disTips = new DisplayObjectTips();
         disTips.addEvent(btnShowHide.buttonmc,268,"可在设置中设置显示个数");
         showChatPrivate(false);
      }
      
      private function createRectBtn() : void
      {
         var my:ToolMainModule;
         var onClick:* = function(param1:MouseEvent):void
         {
            my.newDispatchEvent("event-click",null,"OPEN_CITY_OUT_SELECT");
         };
         rectBtn = BasicUI.getRect(100,30,0,765,20,0);
         rectBtn.addEventListener("click",onClick);
         rectBtn.useHandCursor = true;
         rectBtn.buttonMode = true;
         this.addChild(rectBtn);
         my = this;
      }
      
      public function setHeadData() : void
      {
         if(roleHeadView)
         {
            roleHeadView.newRemoveEventListener("change",onChange);
            roleHeadView.removeFromParent(true);
            roleHeadView = null;
         }
         roleHeadView = new RoleHeadView(new Point(2,3),new Point(2,93));
         roleHeadView.removeEventTabbar();
         addHeadEvent(roleHeadView.P1);
         addHeadEvent(roleHeadView.P2);
         addChild(roleHeadView);
      }
      
      private function addHeadEvent(param1:McButton) : void
      {
         if(param1)
         {
            param1.addEvent();
            param1.isButtonModel = true;
            param1.newAddEventListener("event-up",onChange);
         }
      }
      
      public function showHide(param1:Boolean) : void
      {
         if(roleHeadView)
         {
            roleHeadView.visible = param1;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = int(param1.sceneId);
         var _loc2_:SceneConfigVO = ItemVoManager.getIns().getSceneConfigVo(_loc3_);
         updateScene({sceneConfig:_loc2_});
         txtName.text = _loc2_.name;
         if(_loc2_.dungeonId > 0)
         {
            Unify.show(getArrayByName("btn_yc"));
         }
         else
         {
            Unify.hide(getArrayByName("btn_yc"));
         }
         if(UserModelManager.getIns().playerUserVo1.level >= 20)
         {
            mainPanel["btn_sj"].visible = true;
         }
         else
         {
            mainPanel["btn_sj"].visible = false;
         }
         setShowSocial();
      }
      
      public function setShowSocial() : void
      {
         var _loc1_:Boolean = SocialManager.getIns().showSocialBtn;
         mainPanel["btn_sj"].visible = _loc1_;
         mainPanel["btn_yc"].visible = _loc1_;
         if(_loc1_)
         {
            mainPanel["btn_sj"].visible = RecordUserManager.getIns().currentRecordVo.p1.level > CommonConfig.roleLevelSocial;
         }
      }
      
      private function getArrayByName(... rest) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            _loc2_.push(mainPanel[rest[_loc3_]]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var btn:McMoreButton = e.currentTarget as McMoreButton;
         if(btn == btnShowHide)
         {
            btnShowHide.currentPage = 1 - btnShowHide.currentPage;
            this.newDispatchEvent("event-click",btnShowHide.currentPage,"SHOW_HIDE_MAN");
         }
         else if(btn == btnCityWorld)
         {
            this.newDispatchEvent("event-click",btnCityWorld.currentPage,"INTO_CITY_WORLD");
            btnCityWorld.isButtonModel = false;
            setTimeout((function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  btnCityWorld.isButtonModel = true;
               };
            })(),1000);
         }
         else if(btn == btnArrow)
         {
            btnArrow.currentPage = 1 - btnArrow.currentPage;
            this.newDispatchEvent("event-click",btnArrow.currentPage,"SHOW_HIDE_TOPTOOL");
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         this.newDispatchEvent("event-click",int(_loc2_.name),"OPEN_BAG");
      }
      
      public function addEffect(param1:String, param2:String = "effect2", param3:DisplayObjectContainer = null) : void
      {
         var _loc4_:DisplayObject = null;
         if(effects[param1] == null)
         {
            _loc4_ = mainPanel[param1];
            if(_loc4_.visible)
            {
               effects[param1] = getMovieClip(param2);
               effects[param1].x = _loc4_.x + 5;
               effects[param1].y = _loc4_.y + 7;
               MovieClip(effects[param1]).mouseEnabled = false;
               param3 ? param3.addChild(effects[param1]) : this.addChild(effects[param1]);
            }
         }
      }
      
      public function removeEffect(param1:String) : void
      {
         var _loc2_:DisplayObjectContainer = null;
         if(effects[param1])
         {
            _loc2_ = effects[param1].parent;
            _loc2_.removeChild(effects[param1]);
            effects[param1] = null;
            delete effects[param1];
         }
      }
      
      public function iconShowHide(param1:String, param2:Boolean) : void
      {
         if(mainPanel[param1])
         {
            mainPanel[param1].visible = param2;
            setNoMouseEvent(mainPanel[param1]);
         }
      }
      
      public function buttonShowHide(param1:String, param2:Boolean) : void
      {
         if(mainPanel[param1])
         {
            mainPanel[param1].visible = param2;
         }
      }
      
      public function buttonShowHideBtns(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = param1 as Array;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(mainPanel[_loc3_.name])
            {
               mainPanel[_loc3_.name].visible = _loc3_.value;
            }
            _loc4_++;
         }
      }
      
      public function updateLevel() : void
      {
         roleHeadView.updateLevel();
      }
      
      public function updateMail() : void
      {
         if(MailManager.getIns().hasUnread > 0)
         {
            addEffect("btn_yj","littleRed");
         }
         else
         {
            removeEffect("btn_yj");
         }
      }
      
      public function updateSocail() : void
      {
         if(SocialManager.getIns().showSocialBtn)
         {
            if(SocialManager.getIns().hasNewFriendRequest)
            {
               addEffect("btn_sj","littleRed");
            }
            else
            {
               removeEffect("btn_sj");
            }
         }
      }
      
      public function checkSafeLev() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:SafeLevVo = null;
         var _loc1_:DisplayObject = null;
         if(RecordUserManager.getIns().safeLev == 2)
         {
            _loc2_ = Unify.vos("SafeLev");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               _loc1_ = mainPanel[_loc3_.content];
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               _loc4_++;
            }
         }
      }
      
      public function updateChatPrivate(param1:Object) : void
      {
         var _loc3_:SimpleButton = getBtn("chatPrivate");
         var _loc2_:Sprite = effects["chatPrivate"];
         if(param1 == "scnen")
         {
            Unify.topLayer.addChild(_loc3_);
         }
         else
         {
            this.addChild(_loc3_);
         }
         if(_loc2_)
         {
            _loc3_.parent.addChild(_loc2_);
         }
      }
      
      public function showChatPrivate(param1:Boolean = true) : void
      {
         var _loc2_:SimpleButton = getBtn("chatPrivate");
         if(GameData.playerPos == "scnen")
         {
            Unify.topLayer.addChild(_loc2_);
         }
         else
         {
            this.addChild(_loc2_);
         }
         _loc2_.visible = param1;
      }
      
      public function showChatRedPoint(param1:Boolean) : void
      {
         var _loc2_:Sprite = null;
         var _loc4_:String = "chatPrivate";
         var _loc3_:SimpleButton = getBtn(_loc4_);
         if(param1)
         {
            addEffect(_loc4_,"littleRed",_loc3_.parent);
            _loc2_ = effects[_loc4_];
            if(_loc2_)
            {
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
            }
         }
         else
         {
            removeEffect(_loc4_);
         }
      }
   }
}

