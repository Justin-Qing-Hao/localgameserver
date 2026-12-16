package modules.collect.controller
{
   import controllers.item.ShowItemCmd;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.CollectPhotoVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Photo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PhotoShowCmd extends ShowItemCmd
   {
      
      protected var photoId:int = -1;
      
      protected var petAlbum:Object;
      
      public function PhotoShowCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SHOW_PHOTO";
         var _loc2_:Object = param1.getBody();
         if(_loc2_.hasOwnProperty("photoId"))
         {
            photoId = _loc2_.photoId;
            petAlbum = _loc2_.petAlbum;
         }
         super.execute(param1);
         showPhoto();
      }
      
      private function showPhoto() : void
      {
         var _loc4_:MovieClip = null;
         var _loc6_:Photo = null;
         var _loc7_:CollectPhotoVo = null;
         var _loc3_:Object = null;
         var _loc1_:TextField = null;
         var _loc5_:TextField = null;
         var _loc2_:String = null;
         if(photoId > 0)
         {
            _loc4_ = mainPanel.container;
            _loc4_.removeChildren();
            _loc6_ = new Photo();
            _loc7_ = Unify.vo(photoId,"CollectPhoto");
            _loc3_ = petAlbum[photoId];
            _loc6_.setData(_loc7_);
            _loc6_.setPet(_loc3_);
            _loc6_.setScaleMin();
            _loc4_.addChild(_loc6_);
            _loc1_ = TextManager.createTextField(373,360,60,20,"left",14);
            _loc5_ = TextManager.createTextField(467,360,70,20,"right",14);
            _loc2_ = DateModelManager.getIns().getFullDatetimeOther(_loc3_.time,true);
            mainPanel.addChild(_loc1_);
            mainPanel.addChild(_loc5_);
            _loc1_.text = Unify.getSimpleString(_loc7_.name,6);
            _loc5_.text = _loc2_;
            propMessage.x = 428;
            propMessage.y = 180;
         }
      }
      
      override protected function getMainPanel() : MovieClip
      {
         var _loc1_:BasicView = null;
         if(photoId > 0)
         {
            _loc1_ = new BasicView();
            _loc1_.setModuleName("collect");
            return _loc1_.getMovieClip("showPanel");
         }
         return MaterialManager.getIns().getMovieClip("showPanel");
      }
   }
}

