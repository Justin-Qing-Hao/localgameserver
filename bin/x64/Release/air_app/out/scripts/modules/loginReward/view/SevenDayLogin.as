package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.LandingRewardVo;
   import models.vo.players.ItemVo;
   import modules.loginReward.iface.ILogin;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   
   public class SevenDayLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int = 7;
      
      protected var currDay:int = 0;
      
      public function SevenDayLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("sevenDay");
         light = getMovieClip("light");
         light.mouseEnabled = false;
         light.mouseChildren = false;
         super.render();
         datas = LoginRewardManager.getIns().getDatas(1);
         createPropBody();
         btnClose = mainPanel["btn_close"];
         btnGetReward = mainPanel["btn_getReward"];
         btnClose.addEventListener("click",onClick);
         btnGetReward.addEventListener("click",onClick);
         update();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.currentTarget == btnGetReward)
         {
            callGetReward();
         }
      }
      
      protected function createPropBody() : void
      {
         var _loc4_:int = 0;
         var _loc3_:LandingRewardVo = null;
         var _loc1_:ItemVo = null;
         var _loc2_:TextField = null;
         onePageNum = datas.length;
         propMessage = new PropMessage(getClass("sevenProp"),onePageNum,0,0,0);
         this.addChild(propMessage);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            propBody = propMessage.propBodys[_loc4_];
            _loc3_ = datas[_loc4_];
            _loc1_ = new ItemVo();
            _loc1_.setItemIdNum(int(_loc3_.subType),0);
            propBody.addPropByItemVo(_loc1_);
            propBody.x = mainPanel["bg_" + _loc4_].x;
            propBody.y = mainPanel["bg_" + _loc4_].y;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            propBody = propMessage.propBodys[_loc4_];
            _loc3_ = datas[_loc4_];
            _loc2_ = TextManager.createTextField(0,0,10,10,"center",16,16777215,true,8806207);
            _loc2_.text = "X" + _loc3_.count;
            this.addChild(_loc2_);
            _loc2_.x = propBody.x + 22;
            _loc2_.y = propBody.y + 40;
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:int = LoginRewardManager.getIns().day;
         if(light.parent)
         {
            light.parent.removeChild(light);
         }
         if(LoginRewardManager.getIns().todayIsGetReward)
         {
            btnGetReward.removeEventListener("click",onClick);
            btnGetReward.mouseEnabled = false;
            imageIsGray(btnGetReward,true);
         }
         else if(_loc2_ < onePageNum)
         {
            propBody = propMessage.propBodys[_loc2_];
            this.addChild(light);
            light.x = propBody.x - 14;
            light.y = propBody.y - 18;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            propBody = propMessage.propBodys[_loc3_];
            _loc1_ = getMovieClip("sevenGet");
            _loc1_.mouseEnabled = false;
            this.addChild(_loc1_);
            _loc1_.x = propBody.x;
            _loc1_.y = propBody.y;
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
         }
         btnGetReward.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

