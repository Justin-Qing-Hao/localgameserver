package modules.wishPool.view
{
   import com.ywxgame.models.vo.WishServerVo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.wishPool.model.WishPoolProxy;
   import org.moon.sun.McProgressCircleBar;
   
   public class WPItem extends BasicView
   {
      
      private var progress:McProgressCircleBar;
      
      private var txtExp:TextField;
      
      private var txtTotal:TextField;
      
      private var txtMyCount:TextField;
      
      private var txtConsume:TextField;
      
      private var btn:SimpleButton;
      
      private var vo:WishServerVo;
      
      private var icon:IconLoad = new IconLoad();
      
      public function WPItem(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      protected function createMainPanel() : void
      {
         this.mainPanel = this.addMovieClip("wishItem");
      }
      
      override protected function initialization() : void
      {
         this.createMainPanel();
         this.propMessage = this.createPropBodyMessage(68,97,2,1,0,75);
         txtTotal = this.createTextField(85,161,24,25,"center",18,15553536);
         txtExp = this.createTextField(45,198,106,20,"center",14);
         txtMyCount = this.createTextField(14,307,168,25);
         txtConsume = this.createTextField(14,333,168,25);
         btn = this.getBtn("btn");
         btn.addEventListener("click",onClick);
         progress = new McProgressCircleBar();
         progress.progressmc = this.mainPanel["progress"];
         progress.value = 0;
         this.mainPanel["title"].addChild(icon);
         help = new BasicHelp(mainPanel);
         help.tip.addRectEvent("tip",new Rectangle(45,161,106,58));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc8_:ItemVo = null;
         vo = param1 as WishServerVo;
         this.loadIcon();
         this.removePropBodyAll(propMessage);
         var _loc4_:Array = [vo.vo.reward_subType,vo.vo.base_subType];
         var _loc6_:Array = [0,vo.vo.base_count];
         _loc10_ = 0;
         while(_loc10_ < _loc4_.length)
         {
            _loc8_ = new ItemVo(_loc4_[_loc10_],_loc6_[_loc10_]);
            propMessage.propBodys[_loc10_].addPropByItemVo(_loc8_);
            _loc10_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc9_:int = vo.vo.countAdd;
         var _loc5_:int = Math.ceil(Unify.playerLevel / vo.vo.wishCount) - 2;
         _loc5_ = _loc5_ <= 0 ? 1 : _loc5_;
         if(_loc5_ > WishPoolProxy.commonVo.maxLevel)
         {
            _loc5_ = WishPoolProxy.commonVo.maxLevel;
         }
         var _loc2_:int = Math.floor(vo.poscnt / _loc9_);
         var _loc7_:int = vo.poscnt % _loc9_;
         var _loc3_:int = WishPoolProxy.getMyWishCntByPos(vo.vo.wishPos);
         txtTotal.text = "" + _loc2_;
         txtExp.text = ItemVoManager.getIns().getTipReplace(546,_loc7_ + "/" + _loc9_);
         txtMyCount.text = "我已许愿次数：" + _loc3_ + "/" + _loc5_;
         txtConsume.text = "消耗灵魂：" + vo.vo.consume_count.split(",")[_loc3_];
         progress.value = _loc7_ / _loc9_;
         if(_loc3_ >= _loc5_)
         {
            txtConsume.text = ItemVoManager.getIns().getTipsContentById(539);
         }
         help.tip.updateTip("tip",ItemVoManager.getIns().getTipReplaces(537,[_loc2_,_loc7_ + "/" + _loc9_]));
         buttonIsGray(btn,_loc3_ >= _loc5_);
         if(WishPoolProxy.hasWishMax && _loc3_ < _loc5_)
         {
            buttonIsGray(btn,!WishPoolProxy.getIsMyWishPool(vo.pos));
         }
      }
      
      protected function loadIcon() : void
      {
         icon.load(icon.getIconUrlByType("wish",vo.vo.icon));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 100;
         if(Unify.checkSpirit(_loc2_))
         {
            this.newDispatchEvent("event-click",{"wishId":vo.id});
         }
      }
   }
}

