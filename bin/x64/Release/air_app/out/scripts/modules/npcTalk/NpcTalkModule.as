package modules.npcTalk
{
   import com.wdcgame.engine.model.ResourceVO;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.NpcVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.utils.IconLoad;
   import org.moon.TextManager;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   
   public class NpcTalkModule extends BasicModule
   {
      
      private var txtName:TextField;
      
      private var txtDescribe:TextField;
      
      private var btnItem:BtnItem;
      
      private var type:String;
      
      private var npcVo:NpcVo;
      
      private var container:MovieClip;
      
      private var iconLoad:IconLoad;
      
      public function NpcTalkModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.addChild(BasicUI.getRect(this.stage.stageWidth,this.stage.stageHeight,0,0,0,0.5));
         mainPanel = addMovieClip("mainPanel");
         container = mainPanel["container"];
         super.render();
         txtName = createTextField(441,191,371,26,"left",18,0);
         txtDescribe = TextManager.createTextMultiline(435,220,416,95,18,6233605);
         this.addChild(txtDescribe);
         btnItem = new BtnItem(this.moduleName);
         btnItem.newAddEventListener("event-click",onClick);
         btnItem.x = 453;
         btnItem.y = 324;
         this.addChild(btnItem);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      override public function setInitData(param1:Object) : void
      {
         type = param1.localData.type;
         npcVo = ItemVoManager.getIns().getConfigVoById(param1.localData.npcId,"Npc") as NpcVo;
         txtName.text = npcVo.name;
         txtDescribe.text = npcVo.describe;
         btnItem.setData(npcVo);
         loadIcon();
      }
      
      private function loadIcon() : void
      {
         iconLoad = new IconLoad();
         container.addChild(iconLoad);
         var _loc1_:ResourceVO = ItemVoManager.getIns().getResourceVo(npcVo.resourceId);
         iconLoad.load(iconLoad.getIconUrl(_loc1_.icon2));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.FunctionOpenManager;
import com.ywxgame.models.manager.RecordUserManager;
import models.vo.NpcVo;
import models.vo.module.FunctionOpenVo;
import models.vo.module.SafeLevVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class BtnItem extends BasicView implements IData
{
   
   private var npcVo:NpcVo;
   
   private var btns:Array = [];
   
   public function BtnItem(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:int = 0;
      var _loc5_:String = null;
      npcVo = param1 as NpcVo;
      if(npcVo.openBtnName == "-1")
      {
         return;
      }
      var _loc4_:Array = npcVo.openBtnName.split(";");
      var _loc3_:Array = npcVo.openModule.split(";");
      var _loc2_:Array = npcVo.functionOpenId.split(";");
      _loc6_ = 0;
      while(_loc6_ < _loc4_.length)
      {
         if(checkOpenId(_loc2_[_loc6_]))
         {
            _loc5_ = _loc4_[_loc6_];
            if(this.checkSafeLev(_loc3_[_loc6_]))
            {
               createButton(_loc5_,_loc6_ * 130);
            }
         }
         _loc6_++;
      }
   }
   
   public function checkSafeLev(param1:String) : Boolean
   {
      var _loc2_:Array = null;
      var _loc4_:int = 0;
      var _loc3_:SafeLevVo = null;
      if(RecordUserManager.getIns().safeLev == 2)
      {
         _loc2_ = Unify.vos("SafeLev");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.content == param1)
            {
               return false;
            }
            _loc4_++;
         }
      }
      return true;
   }
   
   private function checkOpenId(param1:int) : Boolean
   {
      var _loc3_:FunctionOpenVo = null;
      var _loc2_:Boolean = true;
      if(param1 > 0)
      {
         _loc3_ = Unify.vo(param1,"FunctionOpen") as FunctionOpenVo;
         _loc2_ = FunctionOpenManager.getIns().isOpenByVo(_loc3_);
      }
      return _loc2_;
   }
   
   private function createButton(param1:String, param2:Number = 0, param3:Number = 0) : void
   {
      var _loc4_:McButton = createMcButton(null,null,"btnItem");
      var _loc5_:IconLoad = new IconLoad();
      _loc5_.load(_loc5_.getIconUrl("npc/npcBtn/" + param1 + ".png"));
      _loc4_.buttonmc.icon.addChild(_loc5_);
      _loc4_.buttonmc.x = param2;
      _loc4_.buttonmc.y = param3;
      btns.push(_loc4_);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc6_:McButton = param1.currentTarget as McButton;
      var _loc4_:int = int(btns.indexOf(_loc6_));
      var _loc3_:Array = npcVo.openModule.split(";");
      var _loc2_:Array = npcVo.openModuleParam.split(";");
      var _loc5_:String = _loc3_[_loc4_];
      var _loc7_:Object = _loc2_[_loc4_];
      this.newDispatchEvent("event-click",_loc5_,_loc7_);
   }
}
