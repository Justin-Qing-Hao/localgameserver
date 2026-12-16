package modules.personalShow.view
{
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSPhotoView extends PSBasicView
   {
      
      public function PSPhotoView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "相册";
         this.key = "Photo";
         this.onePageNum = 4;
         this.createItem();
         Unify.displayRank(items,2,10,2,124,96);
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc2_:Object = PSDataManager.getIns().getBag(int(param1));
         this.datas = [];
         for(var _loc3_:String in _loc2_)
         {
            if(_loc3_ != "reward")
            {
               this.datas.push(_loc2_[_loc3_]);
            }
         }
         this.total = this.datas.length;
         this.createNumPage();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.CollectPhotoVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Photo;
import modules.utils.Unify;
import org.moon.basic.BasicUI;

class Item extends PSBasicItem
{
   
   protected var container:MovieClip;
   
   protected var vo:CollectPhotoVo;
   
   public var photo:Photo;
   
   private var txtName:TextField;
   
   private var txtTime:TextField;
   
   public function Item()
   {
      super();
      this.container = new MovieClip();
      this.container.x = 4;
      this.container.y = 4;
      this.addChild(this.container);
      this.itemBg.width = 344;
      this.itemBg.height = 218;
      photo = new Photo();
      photo.setScale(0.7);
      this.container.addChild(photo);
      var _loc1_:Sprite = BasicUI.getRect(336,20,0,4,193,0.5);
      this.addChild(_loc1_);
      this.txtName = this.createTextField(6,193,68,20,"left",16,16777215);
      this.txtTime = this.createTextField(268,193,68,20,"right",16,16777215);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc2_:CollectPhotoVo = Unify.vo(param1.photoId,"CollectPhoto");
      this.txtName.text = _loc2_.name;
      this.txtTime.text = DateModelManager.getIns().getFullDatetimeOther(param1.time,true);
      this.photo.setData(_loc2_);
      this.photo.setPet(param1);
   }
   
   override public function dispose() : void
   {
      super.dispose();
      if(photo)
      {
         photo.dispose();
         photo = null;
      }
   }
}
