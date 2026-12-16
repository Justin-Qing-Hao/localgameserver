package modules.union.view.utils
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class UnionCampView extends UnionRenameView
   {
      
      private var proxy:RequestProxy;
      
      private var urlDic:Dictionary = new Dictionary();
      
      public function UnionCampView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("unionCamp");
         proxy = new RequestProxy();
      }
      
      override protected function createTxt() : void
      {
         txtInput = TextManager.createTextMultiline(155,480,380,60,16);
         this.addChild(txtInput);
         txtInput.text = ItemVoManager.getIns().getTipsContentById(446);
      }
      
      override protected function createBtn() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:String = null;
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc1_ = 21 + _loc3_;
            _loc2_ = "camp" + _loc3_;
            urlDic[_loc2_] = ItemVoManager.getIns().getConfigVoById(_loc1_,"Activity");
            this.getBtn(_loc2_).addEventListener("click",onClick);
            _loc3_++;
         }
         this.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btn_close")
         {
            this.removeFromParent();
         }
         else
         {
            _loc3_ = urlDic[_loc2_].webUrl;
            Unify.openWebByUrl(_loc3_);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         if(urlDic)
         {
            urlDic = null;
            _loc2_ = 1;
            while(_loc2_ <= 4)
            {
               _loc1_ = "camp" + _loc2_;
               this.getBtn(_loc1_).removeEventListener("click",onClick);
               _loc2_++;
            }
            this.getBtn("btn_close").removeEventListener("click",onClick);
         }
         super.dispose();
      }
   }
}

