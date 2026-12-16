package modules.union.view.utils
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.vo.union.UnionListVo;
   import com.ywxgame.utils.StringFilter;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.basic.BasicView;
   import modules.utils.MenuManager;
   import org.moon.TipsManager;
   
   public class UnionIntroduceTips extends BasicView implements IData
   {
      
      private var vo:UnionListVo;
      
      private var proxy:RequestProxy;
      
      private var limit:MovieClip;
      
      private var introduce:MovieClip;
      
      public function UnionIntroduceTips(param1:MovieClip)
      {
         super();
         this.introduce = param1.introduce;
         this.limit = param1.limit;
         this.introduce.addEventListener("mouseOver",onClick);
         this.introduce.addEventListener("click",onClickReport);
         this.limit.addEventListener("mouseOver",onClick);
         proxy = new RequestProxy();
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1 as UnionListVo;
         if(vo.password == 0 && vo.rolePower == 0 && vo.roleLevel == 0 && vo.autoAdd == 0)
         {
            this.limit.visible = false;
         }
         else
         {
            this.limit.visible = true;
         }
         this.limit.gotoAndStop(vo.autoAdd + 1);
      }
      
      protected function onClickReport(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         TipsManager.getIns().removeTips();
         MenuManager.getIns().lookPersonMenu(introduce,["举报"]);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               var _loc2_:String = vo.id + "\n" + "联盟介绍" + "\n" + vo.name + "\n" + vo.introduce;
               var _loc3_:Object = {"message":_loc2_};
               proxy.openModule("reportMessage",{
                  "type":2,
                  "data":_loc3_
               });
            };
         })();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == introduce)
         {
            if(vo.introduceNum == 0)
            {
               introduceGet({"leagueId":vo.id});
            }
            else
            {
               showTips();
            }
         }
         else
         {
            showTipsLitim();
         }
      }
      
      public function introduceGet(param1:Object) : void
      {
         proxy.sendMessage("scene.leagueHandler.getLeagueIntroduction",introduceGetBack,param1);
      }
      
      private function introduceGetBack(param1:Object) : void
      {
         trace(param1);
         vo.setIntroduce(param1.content);
         showTips();
      }
      
      private function showTips() : void
      {
         var _loc1_:String = StringFilter.filterChatContent(vo.introduce);
         TipsManager.getIns().showSimple(_loc1_,introduce);
      }
      
      private function showTipsLitim() : void
      {
         var _loc2_:String = "加入联盟所需条件\n";
         var _loc1_:int = 0;
         if(vo.password != 0)
         {
            _loc2_ += "需要验证码\n";
            _loc1_++;
         }
         if(vo.rolePower != 0)
         {
            _loc2_ += "战力需要达到" + vo.rolePower + "\n";
            _loc1_++;
         }
         if(vo.roleLevel != 0)
         {
            _loc2_ += "等级需要达到" + vo.roleLevel + "级\n";
            _loc1_++;
         }
         if(vo.autoAdd != 0)
         {
            if(_loc1_ > 0)
            {
               _loc2_ += "满足以上条件可自动加入";
            }
            else
            {
               _loc2_ = "无需条件可自动加入";
            }
         }
         TipsManager.getIns().showSimple(_loc2_,limit);
      }
      
      override public function dispose() : void
      {
         this.introduce.removeEventListener("mouseOver",onClick);
         this.introduce.removeEventListener("click",onClickReport);
         this.limit.removeEventListener("mouseOver",onClick);
         super.dispose();
      }
   }
}

