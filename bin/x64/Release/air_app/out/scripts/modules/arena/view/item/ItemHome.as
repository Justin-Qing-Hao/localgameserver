package modules.arena.view.item
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.arena.model.ArenaProxy;
   import modules.basic.BasicListItem;
   import org.moon.event.MoonEvent;
   
   public class ItemHome extends BasicListItem
   {
      
      protected var data:Object;
      
      protected var index:int;
      
      protected var myPower:int;
      
      public function ItemHome(param1:Sprite, param2:String)
      {
         super(param1,0,0,param2);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("homeItem");
         this.createText();
         this.setMcButton();
         this.addBtnEventByName("btnSweep");
      }
      
      protected function createText() : void
      {
         txtName = createTextField(15,89,125,25,"center",18);
         txtRank = createTextField(18,122,122,23,"center",16,16711680);
         txtFight = createTextField(18,146,122,23);
      }
      
      protected function setMcButton() : void
      {
         createMcButton("p1");
         createMcButton("p2");
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",data);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("start",data);
      }
      
      public function setPower(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1.self.p1)
         {
            _loc2_ = int(param1.self.index || 0);
            myPower = param1.self.p1.fightPower;
            if(_loc2_ != 0)
            {
               if(param1.self.p2)
               {
                  myPower = param1.self.p2.fightPower;
               }
            }
         }
      }
      
      override public function setData(param1:Object) : void
      {
         this.data = param1;
         index = param1.index || 0;
         var _loc3_:Number = int(index == 0 ? param1.p1.fightPower : param1.p2.fightPower);
         setName(param1.name);
         txtRank.text = "排名：" + (int(param1.rank + 1));
         txtFight.text = "战力：" + _loc3_;
         this.setRoleHead();
         var _loc2_:Number = ArenaProxy.challengeVo.sweepPower * myPower;
         trace(_loc2_,_loc3_);
         this.getBtn("btnSweep").visible = _loc2_ >= _loc3_;
      }
      
      protected function setRoleHead() : void
      {
         mainPanel.p1.head.removeChildren();
         mainPanel.p2.head.removeChildren();
         if(index == 0)
         {
            getRoleHead(mainPanel.p1.head,data.p1.charId);
         }
         if(index == 1)
         {
            getRoleHead(mainPanel.p1.head,data.p2.charId);
         }
         mainPanel.p1.x = 45;
         mainPanel.p2.visible = false;
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btnSweep");
         data = null;
      }
   }
}

