package controllers
{
   import com.adobe.images.JPGEncoder;
   import com.adobe.images.PNGEncoder;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.net.FileReference;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.component.ManDisplay;
   
   public class SaveBitmapCmd extends SimpleCommand
   {
      
      public function SaveBitmapCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:UserVO = null;
         var _loc3_:BitmapData = null;
         var _loc2_:JPGEncoder = null;
         var _loc4_:FileReference = null;
         "CMD_SAVE_BITMAP";
         var _loc5_:Object = param1.getBody();
         var _loc7_:String = param1.getType();
         if(_loc7_ == "stage")
         {
            _loc3_ = new BitmapData(940,590);
            _loc3_.draw(GameData.stage);
            _loc2_ = new JPGEncoder(100);
            _loc4_ = new FileReference();
            _loc4_.save(_loc2_.encode(_loc3_),"imager.jpg");
         }
         else if(_loc7_ == "mySelf")
         {
            _loc6_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
            this.saveRolePng(_loc6_);
         }
         else if(_loc7_ == "userVo")
         {
            _loc6_ = _loc5_ as UserVO;
            this.saveRolePng(_loc6_);
         }
         else if(_loc7_ == "bitmap")
         {
            this.saveBitmap(_loc5_ as Bitmap);
         }
         else if(_loc7_ == "colorControl")
         {
            this.setColorControl(_loc5_.callBack);
         }
      }
      
      private function saveRolePng(param1:UserVO) : void
      {
         var _loc5_:ManDisplay = new ManDisplay(param1.charId,param1,0,0);
         var _loc4_:Sprite = _loc5_.gameObject;
         var _loc2_:Bitmap = Unify.displayToBitmap(_loc5_);
         var _loc3_:FileReference = new FileReference();
         _loc3_.save(PNGEncoder.encode(_loc2_.bitmapData),"imager.png");
      }
      
      private function saveBitmap(param1:Bitmap) : void
      {
         var _loc2_:FileReference = new FileReference();
         _loc2_.save(PNGEncoder.encode(param1.bitmapData),"imager.png");
      }
      
      private function setColorControl(param1:Function) : void
      {
         var _loc4_:UserVO = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         var _loc5_:ManDisplay = new ManDisplay(_loc4_.charId,_loc4_,0,0);
         var _loc3_:Sprite = _loc5_.gameObject;
         var _loc2_:Bitmap = Unify.displayToBitmap(_loc5_);
         param1 && param1(_loc2_);
      }
   }
}

