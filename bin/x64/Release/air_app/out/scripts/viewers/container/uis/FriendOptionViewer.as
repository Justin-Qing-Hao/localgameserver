package viewers.container.uis
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import org.moon.utils.Scale9Image;
   
   public class FriendOptionViewer extends Component
   {
      
      private var _mc:Object = {};
      
      private var _userVo:UserVO;
      
      private const btn_grzl:String = "btn_grzl";
      
      private const btn_qc:String = "btn_qc";
      
      private const btn_xzqc:String = "btn_xzqc";
      
      private const btn_sl:String = "btn_sl";
      
      private const btn_jhy:String = "btn_jhy";
      
      private const btn_petqc:String = "btn_petqc";
      
      public function FriendOptionViewer(param1:UserVO, param2:DisplayObject, param3:Number, param4:Number)
      {
         this._userVo = param1;
         super(param2,param3,param4);
         ModelManager.getIns().getRelation(param1.userId,onGetRelationData);
      }
      
      private function onGetRelationData(param1:Object) : void
      {
         var _loc11_:int = 0;
         var _loc4_:Class = null;
         var _loc3_:SimpleButton = null;
         var _loc7_:Class = ModelManager.getMissionClass("normalBg");
         var _loc5_:Scale9Image = new Scale9Image(new _loc7_());
         addChild(_loc5_);
         var _loc6_:Array = ["btn_grzl","btn_qc","btn_petqc"];
         if(param1 == 0)
         {
            _loc6_.push("btn_jhy");
         }
         else if(param1 == 1)
         {
            _loc6_.push("btn_sl");
         }
         var _loc9_:int = 20;
         var _loc10_:int = 4;
         var _loc2_:int = 36;
         _loc11_ = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc4_ = ModelManager.getMissionClass(_loc6_[_loc11_]);
            if(_loc4_)
            {
               _loc3_ = new _loc4_();
               _loc3_.x = 12;
               _loc3_.y = _loc9_;
               _loc9_ += _loc2_ + _loc10_;
               _mc[_loc6_[_loc11_]] = _loc3_;
               addChild(_loc3_);
            }
            _loc11_++;
         }
         _loc5_.height = _loc9_ + 20 - _loc10_;
         var _loc8_:Point = this.localToGlobal(new Point());
         if(this.y + _loc5_.height > 590 - 80)
         {
            this.y = 590 - 80 - _loc5_.height;
         }
         if(this._mc["btn_qc"])
         {
            this._mc["btn_qc"].addEventListener("click",onQcClick);
         }
         if(this._mc["btn_xzqc"])
         {
            this._mc["btn_xzqc"].addEventListener("click",onXzQcClick);
         }
         if(this._mc["btn_grzl"])
         {
            this._mc["btn_grzl"].addEventListener("click",onAboutMeClick);
         }
         if(this._mc["btn_jhy"])
         {
            this._mc["btn_jhy"].addEventListener("click",onAddFriendClick);
         }
         if(this._mc["btn_sl"])
         {
            this._mc["btn_sl"].addEventListener("click",onChatClick);
         }
         if(this._mc["btn_petqc"])
         {
            this._mc["btn_petqc"].addEventListener("click",onPetQcClick);
         }
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      private function onQcClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(CommandModelManager.RequestQc(this._userVo))
         {
         }
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      private function onXzQcClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(CommandModelManager.RequestXzQc(this._userVo))
         {
         }
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      private function onPetQcClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(CommandModelManager.RequestPetQc(this._userVo))
         {
         }
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      private function onAboutMeClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",{"userVo":this._userVo},"person");
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      private function onAddFriendClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ModelManager.toAddFriend(this._userVo.userId);
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      private function onChatClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ModelManager.toChat(this._userVo.userId,this._userVo.name);
         ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
      }
      
      override protected function onDestroy() : void
      {
         super.onDestroy();
         this._mc.btn_qc.removeEventListener("click",onQcClick);
         this._mc.btn_aboutme.removeEventListener("click",onAboutMeClick);
         this._userVo = null;
      }
   }
}

