package modules.wing.view.item
{
   import com.ywxgame.models.manager.WingManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   
   public class AttributePanel extends BasicView
   {
      
      private var wing:MovieClip;
      
      private var feather:MovieClip;
      
      private var mcs:Array;
      
      private var txtWing:TextAttrManager;
      
      private var txtFeather:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      public function AttributePanel(param1:MovieClip, param2:MovieClip)
      {
         this.moduleName = "wing";
         this.wing = param1;
         this.feather = param2;
         mcs = [this.feather,this.wing];
         super();
      }
      
      override protected function initialization() : void
      {
         this.txtWing = new TextAttrManager(this.wing);
         this.txtFeather = new TextAttrManager(this.feather);
         this.txtWing.wingFeather();
         this.txtFeather.wingFeather();
         this.txtWing.name.text = "全部翅膀加成";
         this.txtFeather.name.text = "羽毛加成";
         this.updateWing();
         var _loc1_:MovieClip = this.getMovieClip("powerBg");
         _loc1_.x = 0;
         _loc1_.y = 194;
         this.feather.addChild(_loc1_);
         fightPower = CreateComponent.getFightNumber(148,3,_loc1_);
      }
      
      public function hideShow(param1:int) : void
      {
         var _loc3_:int = 0;
         Unify.hide(mcs);
         var _loc2_:int = 2 - param1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            MovieClip(mcs[_loc3_]).visible = true;
            _loc3_++;
         }
      }
      
      public function updateWing() : void
      {
         this.showValue(WingManager.getIns().getAllWingValue(),this.txtWing);
      }
      
      public function updateFeather(param1:int) : void
      {
         var _loc2_:Object = WingManager.getIns().getWingFeatherValue(param1);
         this.showValue(_loc2_,this.txtFeather);
         fightPower.number = _loc2_.power;
      }
      
      protected function showValue(param1:Object, param2:TextAttrManager) : void
      {
         var _loc4_:Object = param2.cloneToObject();
         for(var _loc3_:String in _loc4_)
         {
            if(_loc3_ !== "name" && _loc4_[_loc3_] is TextField)
            {
               if(param1.hasOwnProperty(_loc3_))
               {
                  _loc4_[_loc3_].text = param1[_loc3_]["num"];
               }
               else
               {
                  _loc4_[_loc3_].text = 0;
               }
            }
         }
      }
   }
}

