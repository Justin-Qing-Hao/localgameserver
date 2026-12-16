package modules.changeStrong.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.CSManager;
   import com.ywxgame.models.manager.FairyManager;
   import models.vo.fairy.FairyVo;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class CSFairyView extends ACSBasicView
   {
      
      public function CSFairyView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var _loc6_:ItemVo = null;
         var _loc11_:int = 0;
         var _loc5_:Boolean = false;
         var _loc12_:StrongerShowVo = null;
         var _loc9_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:FairyVo = null;
         var _loc8_:ItemVo = null;
         var _loc10_:int = 0;
         var _loc1_:IIterator = BagModelManager.getIns().fairys.iterator;
         _loc1_.reset();
         var _loc4_:Array = [];
         while(_loc1_.hasNext())
         {
            _loc6_ = _loc1_.next() as ItemVo;
            _loc4_.push(_loc6_);
         }
         _loc6_ = userVo.equipments.fairy;
         if(_loc6_)
         {
            _loc4_.push(_loc6_);
         }
         var _loc13_:Array = CSManager.getIns().getStrongerShows(["fairy"]);
         var _loc7_:int = int(_loc13_.length);
         var _loc3_:int = int(_loc4_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc5_ = false;
            _loc12_ = _loc13_[_loc11_];
            _loc9_ = 0;
            while(_loc9_ < _loc3_)
            {
               _loc6_ = _loc4_[_loc9_];
               _loc14_ = _loc6_ != null ? _loc6_.step : 1;
               _loc2_ = FairyManager.getIns().getFairyVo(_loc6_.id,_loc14_);
               if(_loc2_.originalId == _loc12_.targetId)
               {
                  _loc5_ = true;
                  this.datas.push(_loc6_);
                  break;
               }
               _loc9_++;
            }
            if(!_loc5_)
            {
               _loc6_ = new ItemVo(_loc12_.targetId,0);
               _loc6_.level = 1;
               _loc6_.part = _loc12_.part;
               this.datas.push(_loc6_);
            }
            _loc11_++;
         }
         _loc13_ = CSManager.getIns().getStrongerShows(["fairy"]);
         _loc7_ = int(_loc13_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc12_ = _loc13_[_loc11_];
            _loc6_ = new ItemVo(-1,0);
            _loc6_.part = "fairy";
            _loc6_.data = _loc12_;
            _loc6_.haloLevel = 0;
            this.datas.push(_loc6_);
            _loc9_ = 0;
            while(_loc9_ < _loc3_)
            {
               _loc8_ = _loc4_[_loc9_];
               _loc10_ = _loc8_.haloLevel;
               if(_loc6_.data.targetId === _loc8_.id)
               {
                  _loc6_.haloLevel = _loc10_;
               }
               _loc9_++;
            }
            _loc11_++;
         }
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc4_:StrongerShowVo = _loc2_.vo;
         this.setShowVo(_loc4_);
         switch(_loc4_.resourcesType)
         {
            case 301:
               _loc3_ = CSManager.getIns().getFairyStrong(PropBody(_loc2_.propBody));
               break;
            case 302:
               _loc3_ = CSManager.getIns().getFairyInlay(_loc2_.itemVo);
         }
         if(_loc3_)
         {
            this.updateRightTop(_loc3_);
            this.selectLight(param1.data);
         }
         else
         {
            this.hideRight();
            this.cilckTip(0,_loc4_.describe2);
         }
      }
   }
}

