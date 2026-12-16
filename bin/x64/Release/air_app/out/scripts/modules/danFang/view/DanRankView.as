package modules.danFang.view
{
   import com.ywxgame.models.manager.DanFangManager;
   import models.vo.module.StoveHelperVo;
   import models.vo.module.StoveVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class DanRankView extends BasicViewNumPage
   {
      
      private var vo:StoveVo;
      
      private var helpVo:StoveHelperVo;
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      public function DanRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.mainPanel = this.addMovieClip("rankPanel");
         helpVo = DanFangManager.getIns().helpVo;
         super.render();
         onePageNum = 9;
         datas = DanFangManager.getIns().rankDatas;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,128,100);
         total = datas.length;
         this.createNumPageBar(total,470,466);
         this.createTitleText(130,515,681,"",1039);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.MenuManager;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   protected var txtTime:TextField;
   
   protected var txtName:TextField;
   
   protected var txtFang:TextField;
   
   protected var txtFire:TextField;
   
   protected var txtTip:TipEvent;
   
   protected var data:Object;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("rankItem");
      txtTime = this.createTextField(20,8,190,23,"center",18);
      txtName = this.createTextField(260,8,116,23,"center",18);
      txtFang = this.createTextField(440,8,72,23,"center",18);
      txtFire = this.createTextField(615,8,36,23,"center",18);
      txtTip = new TipEvent(mainPanel);
   }
   
   public function setData(param1:Object) : void
   {
      data = param1;
      txtTime.text = param1.time ? Unify.dateFormat("Y年M月D日 h点m分",new Date(param1.time)) : "---------";
      txtName.text = param1.name ? Unify.getSimpleString(param1.name) : "---------";
      txtFang.text = param1.danName;
      txtFire.text = param1.fire;
      txtTip.removeAll();
      if(data.time)
      {
         txtTip.addRectEvent("2",TipEvent.getRect(txtName),0,"UID：" + data.uid + "\n单击查看个人资料");
         txtTip.addClickEvent("2",this.createMenu,1);
      }
   }
   
   protected function createMenu() : void
   {
      MenuManager.getIns().lookPersonMenu(txtName);
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            var _loc2_:Object = {
               "uid":data.uid,
               "rid":0,
               "index":0
            };
            if(param1 == 0)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",_loc2_,"person");
            }
            else if(param1 == 1)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",_loc2_,"personalShow");
            }
         };
      })();
      TipsManager.getIns().removeTips();
   }
}
