package modules.resurrection
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import modules.ModulesBase;
   import modules.utils.CreateComponent;
   import org.moon.TextManager;
   import viewers.component.IconItem;
   
   public class ResurrectionView extends ModulesBase
   {
      
      private var _reviveParam:ReviveParam;
      
      private var _btns:MovieClip;
      
      private var mc:MovieClip;
      
      private var _time:int;
      
      private var _clicked:Boolean;
      
      private var _error:Boolean;
      
      private var lastDate:Date;
      
      private var shortKey_revive:String;
      
      public function ResurrectionView(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:ReviveParam = null)
      {
         this._reviveParam = param5;
         super(param1,param2,param3,param4);
      }
      
      private function get TIME() : int
      {
         return CommonConfig.resurrectionTime * 1000;
      }
      
      override protected function drawUI() : void
      {
         var _loc2_:Class = null;
         var _loc1_:TextField = null;
         var _loc7_:MallVo = null;
         var _loc6_:int = 0;
         var _loc5_:uint = 0;
         super.drawUI();
         createMask();
         if(_reviveParam.Type == 1)
         {
            _loc2_ = _ass.getClass("mc_free") as Class;
         }
         else if(_reviveParam.Type == 2)
         {
            _loc2_ = _ass.getClass("mc_use_item") as Class;
         }
         else if(_reviveParam.Type == 3)
         {
            _loc2_ = _ass.getClass("mc_buy_item") as Class;
         }
         mc = new _loc2_();
         addChild(mc);
         if(_reviveParam.Type == 1)
         {
            _loc1_ = this.createTextField(-94,-55,300);
            mc.txt_msg = _loc1_;
            mc.addChild(_loc1_);
            mc.txt_msg.htmlText = ItemVoManager.getIns().getTipsContentById(496);
         }
         var _loc4_:Class = _ass.getClass("btns_fh" + _reviveParam.Num) as Class;
         _btns = new _loc4_();
         addChild(_btns);
         _btns.y = 54;
         _btns.btn_fh.addEventListener("click",onbtn_fhClick);
         if(_reviveParam.itemNum < _reviveParam.Num)
         {
            _btns.btn_fh.filters = [Filter.grayFilter];
            _btns.btn_fh.mouseEnabled = false;
         }
         if(_btns.btn_fh1)
         {
            _btns.btn_fh1.addEventListener("click",onbtn_fh1Click);
         }
         if(_btns.btn_fh2)
         {
            _btns.btn_fh2.addEventListener("click",onbtn_fh2Click);
         }
         var _loc3_:Boolean = false;
         if(UserModelManager.getIns().playerUserVo1.isNotJoinBattle)
         {
            _loc3_ = true;
         }
         if(UserModelManager.getIns().playerUserVo2 && UserModelManager.getIns().playerUserVo2.isNotJoinBattle)
         {
            _loc3_ = true;
         }
         if(_reviveParam.Type == 3)
         {
            _btns.btn_fh.filters = null;
            _btns.btn_fh.mouseEnabled = true;
            if(_btns.btn_fh1 && _reviveParam.reviveP == 1)
            {
               _btns.btn_fh2.filters = [Filter.grayFilter];
               _btns.btn_fh2.mouseEnabled = false;
               _btns.btn_fh.filters = [Filter.grayFilter];
               _btns.btn_fh.mouseEnabled = false;
            }
            else if(_btns.btn_fh2 && _reviveParam.reviveP == 2)
            {
               _btns.btn_fh1.filters = [Filter.grayFilter];
               _btns.btn_fh1.mouseEnabled = false;
               _btns.btn_fh.filters = [Filter.grayFilter];
               _btns.btn_fh.mouseEnabled = false;
            }
            else if(_reviveParam.reviveP == 0)
            {
               if(_btns.btn_fh1)
               {
                  _btns.btn_fh1.filters = [Filter.grayFilter];
                  _btns.btn_fh1.mouseEnabled = false;
               }
               if(_btns.btn_fh2)
               {
                  _btns.btn_fh2.filters = [Filter.grayFilter];
                  _btns.btn_fh2.mouseEnabled = false;
               }
               if(_loc3_)
               {
                  if(UserModelManager.getIns().playerUserVo1.isNotJoinBattle == false)
                  {
                     if(_btns.btn_fh1)
                     {
                        _btns.btn_fh1.filters = null;
                        _btns.btn_fh1.mouseEnabled = true;
                     }
                  }
                  if(UserModelManager.getIns().playerUserVo2.isNotJoinBattle == false)
                  {
                     if(_btns.btn_fh2)
                     {
                        _btns.btn_fh2.filters = null;
                        _btns.btn_fh2.mouseEnabled = true;
                     }
                  }
               }
               _btns.btn_fh.filters = null;
               _btns.btn_fh.mouseEnabled = true;
            }
         }
         if(_reviveParam.Num == 2)
         {
            if(_btns.btn_fh1 && UserModelManager.getIns().playerUserVo1.isNotJoinBattle)
            {
               _btns.btn_fh1.filters = [Filter.grayFilter];
               _btns.btn_fh1.mouseEnabled = false;
            }
            if(_btns.btn_fh2 && UserModelManager.getIns().playerUserVo2.isNotJoinBattle)
            {
               _btns.btn_fh2.filters = [Filter.grayFilter];
               _btns.btn_fh2.mouseEnabled = false;
            }
            if(UserModelManager.getIns().playerUserVo1.isNotJoinBattle || UserModelManager.getIns().playerUserVo2.isNotJoinBattle)
            {
               _btns.btn_fh.filters = [Filter.grayFilter];
               _btns.btn_fh.mouseEnabled = false;
            }
         }
         _btns.btn_cancel.addEventListener("click",onbtn_cancelClick);
         _time = TIME;
         TextField(_btns["txt_time"]).mouseEnabled = false;
         updateTimeTxt(_time);
         if(mc.txt_sl)
         {
            mc.txt_sl.text = _reviveParam.itemNum.toString();
            if(_reviveParam.Type == 3)
            {
               _loc7_ = ModelManager.getShopPropItem(101001001);
               mc.txt_sl.text = int(_loc7_.consume_count) * _reviveParam.itemNum;
               mc.txt_buyn.text = String(_reviveParam.itemNum);
            }
         }
         mc.txt_num.text = _reviveParam.reviveNum.toString();
         if(_reviveParam.reviveNum < 0)
         {
            mc.mc_useTip.visible = false;
            mc.txt_num.visible = false;
         }
         this.lastDate = new Date();
         setTimeout(updatetime,1000);
         if(_reviveParam.Type == 2 || _reviveParam.Type == 3)
         {
            _loc6_ = BagModelManager.getIns().getUseItemNumById(101001001);
            if(_reviveParam.Type == 3)
            {
               _loc6_ = _reviveParam.itemNum;
            }
            mc.mc_icon.addChild(new IconItem(101001001,_loc6_,false));
         }
         SimpleTextLog.getIns().log2("CommonConfig.shortKey_revive==" + CommonConfig.shortKey_revive);
         if(CommonConfig.shortKey_revive)
         {
            _loc5_ = CommonConfig.shortKey_revive.charCodeAt(0);
            82;
            SimpleTextLog.getIns().log2("code==" + _loc5_);
            if(_loc5_ > 0)
            {
               this.shortKey_revive = CommonConfig.shortKey_revive;
               GameData.stage.addEventListener("keyUp",this.onKeyUp);
            }
         }
         if(!ApplicationFacade.getInstance().hasMediator("Battle"))
         {
            ApplicationFacade.getInstance().removeMediator("ResurrectionViewMediator");
            return;
         }
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == this.shortKey_revive.charCodeAt(0) && !this._clicked)
         {
            this.onbtn_fhClick(null);
         }
      }
      
      private function updatetime() : void
      {
         if(Deleted || _clicked)
         {
            return;
         }
         var _loc1_:Date = new Date();
         _time -= _loc1_.time - this.lastDate.time;
         this.lastDate = _loc1_;
         updateTimeTxt(_time / 1000);
         if(_time < 0)
         {
            if(GameFrame.battleModelManager.levelInfo)
            {
               GameFrame.battleModelManager.levelInfo.isReviving = false;
            }
            onbtn_cancelClick(null);
         }
         else
         {
            setTimeout(updatetime,1000);
         }
      }
      
      private function updateTimeTxt(param1:int) : void
      {
         _btns["txt_time"].text = "" + param1;
      }
      
      private function onbtn_fhClick(param1:MouseEvent) : void
      {
         if(_clicked)
         {
            return;
         }
         _clicked = true;
         if(_reviveParam.Type == 3)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
               "itemId":101001001,
               "totalNum":_reviveParam.itemNum,
               "backFun":onBuyBack,
               "params":[0],
               "errBackFunc":onError
            });
         }
         else
         {
            toRevive(0);
         }
      }
      
      private function toRevive(param1:int) : void
      {
         _reviveParam.SetReviveP(param1);
         _reviveParam.backFunc = onReviveComplete;
         ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_reviveParam);
      }
      
      private function onReviveComplete() : void
      {
         if(_reviveParam.backCode != 200)
         {
            CreateComponent.createAutoWarnBar(_reviveParam.error);
            _time = TIME;
            _clicked = false;
         }
         else
         {
            onbtn_cancelClick(null);
         }
      }
      
      private function onBuyBack1(param1:*) : void
      {
         SimpleTextLog.getIns().log2("onBuyBack1");
         toRevive(1);
      }
      
      private function onBuyBack2(param1:*) : void
      {
         SimpleTextLog.getIns().log2("onBuyBack2");
         toRevive(2);
      }
      
      private function onBuyBack(param1:*) : void
      {
         SimpleTextLog.getIns().log2("onBuyBack");
         toRevive(_reviveParam.reviveP);
      }
      
      private function onError(param1:Object) : void
      {
         this.lastDate = new Date();
         this._clicked = false;
         _error = true;
         if(this._time > 0)
         {
            setTimeout(this.updatetime,1000);
         }
      }
      
      private function onbtn_fh1Click(param1:MouseEvent) : void
      {
         if(_clicked)
         {
            return;
         }
         _clicked = true;
         if(_reviveParam.Type == 3)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
               "itemId":101001001,
               "totalNum":_reviveParam.itemNum,
               "backFun":onBuyBack1,
               "params":[0],
               "errBackFunc":onError
            });
         }
         else
         {
            toRevive(1);
         }
      }
      
      private function onbtn_fh2Click(param1:MouseEvent) : void
      {
         if(_clicked)
         {
            return;
         }
         _clicked = true;
         if(_reviveParam.Type == 3)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
               "itemId":101001001,
               "totalNum":_reviveParam.itemNum,
               "backFun":onBuyBack2,
               "params":[0]
            });
         }
         else
         {
            toRevive(2);
         }
      }
      
      private function onbtn_cancelClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:UserVO = null;
         var _loc4_:int = 0;
         if(_error)
         {
            this._clicked = false;
         }
         ApplicationFacade.getInstance().removeMediator("ResurrectionViewMediator");
         if(!_clicked)
         {
            if(GameFrame.battleModelManager.levelInfo)
            {
               GameFrame.battleModelManager.levelInfo.isReviving = false;
            }
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
            {
               _loc3_ = true;
               _loc4_ = 0;
               while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc4_] as UserVO;
                  if(_loc2_ && _loc2_.isMe)
                  {
                     ApplicationFacade.getInstance().sendNotification("qcSendKey",{
                        "keyCode":82,
                        "down":1,
                        "objs":[{
                           "dead":true,
                           "teamPs":_loc2_.teamPs
                        }]
                     });
                     break;
                  }
                  _loc4_++;
               }
            }
            else if(_reviveParam.reviveP == 0)
            {
               CommandModelManager.missionCompleteFail("ResurrectionView");
            }
         }
      }
      
      override public function Destroy() : void
      {
         if(_btns)
         {
            _btns.btn_fh.removeEventListener("click",onbtn_fhClick);
            _btns.btn_cancel.removeEventListener("click",onbtn_cancelClick);
         }
         mc = null;
         _btns = null;
         super.Destroy();
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer == false && GameFrame.battleModelManager.levelInfo.isP2)
         {
            CommandModelManager.resume();
         }
         GameFrame.stage.focus = null;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "left", param5:int = 18, param6:uint = 6233605, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "left";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

