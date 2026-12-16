package modules.danFang.view
{
   import com.ywxgame.models.manager.DanFangManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.StoveHelperVo;
   import models.vo.module.StoveVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class DanPeiFangView extends BasicViewNumPage
   {
      
      private var fires:Array = [];
      
      private var txtName:TextField;
      
      private var txtQua:TextField;
      
      private var txtLev:TextField;
      
      private var txtTip:TextField;
      
      private var vo:StoveVo;
      
      private var helpVo:StoveHelperVo;
      
      private var iconLoad:IconLoad;
      
      private var pBodys:Array;
      
      private var tabbar:McTabBar;
      
      public function DanPeiFangView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         this.mainPanel = this.addMovieClip("danPeiFang");
         helpVo = DanFangManager.getIns().helpVo;
         super.render();
         this.createProp();
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc2_ = this.getMc("fire" + _loc3_);
            fires.push(_loc2_);
            _loc1_.push(_loc2_.name);
            _loc3_++;
         }
         tabbar = this.getMcTabBar(_loc1_);
         txtName = this.createTextField(475,200,91,25,"left",16);
         txtQua = this.createTextField(475,223,91,25,"left",14,0);
         txtLev = this.createTextField(475,245,91,25,"left",14,0);
         txtTip = this.createTextField(289,400,405,22,"center",16,0);
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         this.propMessage = this.createPropBodyMessage(0,0,5);
         var _loc2_:PropBody = this.propMessage.propBodys[0];
         _loc2_.setPosition(405,203);
         iconLoad = new IconLoad();
         iconLoad.x = iconLoad.y = 4;
         _loc2_.addChild(iconLoad);
         pBodys = this.propMessage.array.slice(1);
         Unify.displayRank(pBodys,4,28,0,333,309);
         var _loc1_:Array = helpVo.propId.split(",");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = pBodys[_loc3_];
            _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc3_]));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.select(tabbar.tabbarIndex);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         vo = Unify.vo(param1,"Stove");
         iconLoad.load(iconLoad.getIconUrlByType("danFang",vo.id + ".png"));
         txtName.text = vo.name;
         txtQua.text = vo.grade;
         var _loc2_:Object = DanFangManager.getIns().getCheckStoveById(vo.id);
         _loc4_ = 0;
         while(_loc4_ < fires.length)
         {
            _loc3_ = fires[_loc4_];
            _loc3_.fireIcon.visible = false;
            if(_loc2_ && _loc2_[_loc4_] && _loc2_[_loc4_] >= 1)
            {
               _loc3_.fireIcon.gotoAndStop(_loc2_[_loc4_]);
               _loc3_.fireIcon.visible = true;
            }
            _loc4_++;
         }
         tabbar.tabbarIndex = DanFangManager.getIns().fire;
      }
      
      public function select(param1:*) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         txtLev.text = "地心火：" + helpVo.fireName.split(";")[param1];
         txtTip.text = vo.describe.split(";")[param1];
         var _loc3_:MovieClip = fires[param1];
         _loc4_ = 0;
         while(_loc4_ < pBodys.length)
         {
            pBodys[_loc4_].addFenShu("");
            _loc4_++;
         }
         if(_loc3_.fireIcon.visible && _loc3_.fireIcon.currentFrame == 1)
         {
            _loc2_ = vo.propNum.split(";")[param1].split(",");
            _loc4_ = 0;
            while(_loc4_ < pBodys.length)
            {
               pBodys[_loc4_].addFenShu(_loc2_[_loc4_]);
               _loc4_++;
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

