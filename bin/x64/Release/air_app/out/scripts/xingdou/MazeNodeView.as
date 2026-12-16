package xingdou
{
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.LocalStarMazeUI;
   
   public class MazeNodeView extends Sprite
   {
      
      public var Parents:Vector.<MazeNodeView> = new Vector.<MazeNodeView>();
      
      public var Childrens:Vector.<MazeNodeView> = new Vector.<MazeNodeView>();
      
      public var Text:TextField;
      
      private var node:MazeNode;
      
      private var lightc:Class;
      
      private var skinClass:Class;
      
      private var mc:MovieClip;
      
      private var _lightMc:MovieClip;
      
      private var _enabled:Boolean;
      
      public function MazeNodeView(param1:MazeNode, param2:Class, param3:Class)
      {
         super();
         this.lightc = param3;
         this.skinClass = param2;
         this.node = param1;
         this.addEventListener("click",onClick);
         this.buttonMode = true;
         if(this.skinClass != null)
         {
            mc = new this.skinClass();
            mc.mouseChildren = false;
            this.addChildAt(mc,0);
            mc.gotoAndStop(1);
            this.mc.addEventListener("mouseOver",onMouseOver);
            this.mc.addEventListener("mouseOut",onMouseOut);
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         if(mc)
         {
            mc.gotoAndStop(2);
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         if(mc)
         {
            mc.gotoAndStop(1);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdGotoNode",this.node);
      }
      
      public function ShowNotConnect() : void
      {
         this.visible = false;
      }
      
      public function UpdateState() : void
      {
         this.mc = LocalStarMazeUI.skin(this,this.node,this.mc,this.onMouseOver,this.onMouseOut);
         var _loc1_:uint = 0;
         var _loc3_:Number = 0.2;
         if(_lightMc)
         {
            this.removeChild(_lightMc);
            _lightMc = null;
         }
         switch(node.state)
         {
            case "open":
               _loc1_ = 16711680;
               _loc3_ = 1;
               _lightMc = new this.lightc();
               _lightMc.cacheAsBitmap = true;
               _lightMc.mouseEnabled = _lightMc.mouseChildren = false;
               this.addChild(_lightMc);
               break;
            case "close":
               _loc1_ = 0;
         }
         var _loc2_:Boolean = false;
         if(this.node.state == "close")
         {
            SetEnabled(false);
         }
         else if(this.node.state == "open")
         {
            SetEnabled(true);
         }
         else if(this.node.state == "active")
         {
            if(this.node.hasEnter == true)
            {
               if(this.node.event[0] == 301)
               {
                  _loc2_ = true;
               }
               else if(this.node.event[0] == 201 || this.node.event[0] == 202 || this.node.event[0] == 203)
               {
                  if(this.node.hasPass == false)
                  {
                     _loc2_ = true;
                  }
                  else
                  {
                     this.mc.gotoAndStop(4);
                  }
               }
               else
               {
                  SimpleTextLog.getIns().log2("已通过，不能点");
               }
               this.SetEnabled(_loc2_);
            }
            else if(this.node.hasEnter == false)
            {
               this.SetEnabled(true);
            }
         }
         if(this.node.posData)
         {
            if(this.node.posData.event == 500)
            {
               _loc2_ = true;
            }
            else if(this.node.event[0] == 301)
            {
               _loc2_ = true;
            }
            else if(this.node.posData.event == 101)
            {
               if(this.node.hasPass == false)
               {
                  _loc2_ = true;
               }
            }
            else if(this.node.posData.event == 201 || this.node.posData.event == 202 || this.node.posData.event == 203)
            {
               if(this.node.hasPass == false)
               {
                  _loc2_ = true;
               }
            }
            this.SetEnabled(_loc2_);
         }
         if(this.mc)
         {
            this.mc.filters = null;
            if(!_enabled)
            {
               if(this.node.state == "passed")
               {
                  this.mc.gotoAndStop(4);
               }
               else
               {
                  this.mc.filters = [Filter.grayFilter];
               }
            }
         }
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         this.mouseEnabled = this.mouseChildren = param1;
         _enabled = param1;
      }
   }
}

