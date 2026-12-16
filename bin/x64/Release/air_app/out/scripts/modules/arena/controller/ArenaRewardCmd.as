package modules.arena.controller
{
   import controllers.ModuleCommand;
   import modules.arena.model.ArenaProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaRewardCmd extends ModuleCommand
   {
      
      public function ArenaRewardCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ArenaProxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         var _loc3_:Object = param1.getBody();
         _loc3_.index = _loc2_.index - 1;
         var _loc4_:View = new View(_loc2_.isArena ? "arena" : "arenaPet");
         addChild(_loc4_);
         _loc4_.setData(_loc3_);
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.ItemType;
import modules.utils.prop.Prop;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.TipsManager;

class View extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtContent:TextField;
   
   public function View(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("rewardPanel");
      getBtn("btn").addEventListener("click",onClick);
      txtTitle = createTextField(253,174,434,32,"center",24);
      txtContent = TextManager.createTextMultiline(401,257,200,70,20,6233605,false,0,8);
      mainPanel.addChild(txtTitle);
      mainPanel.addChild(txtContent);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
      }
      getBtn("btn").removeEventListener("click",onClick);
      this.removeFromParent(true);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:Array = null;
      var _loc12_:int = 0;
      var _loc8_:Object = null;
      var _loc7_:Object = null;
      var _loc6_:Prop = null;
      var _loc2_:Array = [];
      var _loc5_:Array = [];
      var _loc3_:int = 1;
      if(param1.hasOwnProperty("give"))
      {
         _loc4_ = param1.give;
         _loc12_ = 0;
         while(_loc12_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc12_];
            if(_loc8_.type == "coin")
            {
               _loc2_.push(Unify.getMoneyName(_loc8_.subType) + _loc8_.count);
            }
            else if(ItemType.isSeven(_loc8_.type))
            {
               _loc8_.id = _loc8_.subType;
               _loc5_.push({
                  "id":_loc8_.id,
                  "num":_loc8_.count
               });
            }
            else if(_loc8_.type == "prevRank")
            {
               _loc3_ = int(_loc8_.count);
            }
            _loc12_++;
         }
      }
      _loc12_ = 0;
      while(_loc12_ < _loc2_.length)
      {
         txtContent.appendText(_loc2_[_loc12_] + "\n");
         _loc12_++;
      }
      var _loc9_:int = int(_loc5_.length);
      var _loc10_:PropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),_loc9_,_loc9_,20);
      mainPanel.addChild(_loc10_);
      _loc10_.y = 330;
      _loc10_.x = GameData.STAGE_WIDTH - _loc10_.width >> 1;
      _loc12_ = 0;
      while(_loc12_ < _loc9_)
      {
         _loc7_ = _loc5_[_loc12_];
         _loc6_ = new Prop(_loc7_.id);
         _loc10_.propBodys[_loc12_].addProp(_loc6_);
         _loc10_.propBodys[_loc12_].addFenShu(_loc7_.num);
         _loc12_++;
      }
      addPropBodyEvent(_loc10_);
      var _loc11_:String = this.moduleName == "arena" ? "竞技场" : "斗宠大会";
      txtTitle.htmlText = TipsManager.selectColors(["恭喜你在第 " + param1.index + " 届" + _loc11_ + "排名第  ",_loc3_],["#5F1E05","#FF0000"]);
   }
}
