package edit
{
   import com.bit101.components.HBox;
   import com.bit101.components.Label;
   import com.bit101.components.Panel;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.utils.setTimeout;
   
   public class SkillParamWindow extends Window
   {
      
      private var self:SkillParamWindow;
      
      private var h:HBox;
      
      private var skc:SkillConfigVO;
      
      private var json:Object;
      
      private var _currSkillPane:ScrollPane;
      
      private var types:Array;
      
      private var h2:HBox;
      
      private var _currData:Object;
      
      public var currSbutton:SButton;
      
      private var skillButtonV2:VBox;
      
      public function SkillParamWindow(param1:SkillConfigVO, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:String = "参数")
      {
         this.addSkc(param1);
         super(param2,param3,param4,param5);
         this.parent.addEventListener("updateSkillParam",this.updateSkillParam);
      }
      
      protected function updateSkillParam(param1:Event) : void
      {
         this.showData(this._currData);
      }
      
      override protected function init() : void
      {
         var th:HBox;
         var addp:Panel;
         var v:VBox;
         var maxbwidth:int;
         var i:int;
         var data:Object;
         var b:SButton;
         var json:Object;
         var j:int;
         super.init();
         setSize(600,590);
         this.hasCloseButton = true;
         self = this;
         th = new HBox(this);
         addp = new Panel(th);
         v = new VBox(addp);
         types = [{
            "label":"一跟着玩家",
            "type":1
         },{
            "label":"二子弹",
            "type":2
         },{
            "label":"三抛物线",
            "type":3
         },{
            "label":"四人物分段向前冲",
            "type":4
         },{
            "label":"五自向移动",
            "type":5
         },{
            "label":"六跳",
            "type":6
         },{
            "label":"七Buff己方",
            "type":7
         },{
            "label":"八飞行自身冲",
            "type":8
         },{
            "label":"九_召唤",
            "type":9
         },{
            "label":"十范围",
            "type":10
         },{
            "label":"十一瞬移",
            "type":11
         },{
            "label":"十二直线飞回到召唤者位置",
            "type":12
         },{
            "label":"十三环形聚拢子弹",
            "type":13
         },{
            "label":"十四MyBuff",
            "type":14
         },{
            "label":"十五外范围",
            "type":15
         },{
            "label":"十六环绕",
            "type":16
         },{
            "label":"十七来回飞",
            "type":17
         },{
            "label":"",
            "type":18
         },{
            "label":"十九模拟抛物",
            "type":19
         },{
            "label":"",
            "type":20
         },{
            "label":"21_追踪",
            "type":21
         },{
            "label":"",
            "type":22
         },{
            "label":"飞到固定点或者范围内固定点",
            "type":23
         },{
            "label":"",
            "type":24
         },{
            "label":"",
            "type":25
         },{
            "label":"",
            "type":26
         },{
            "label":"",
            "type":27
         },{
            "label":"",
            "type":28
         },{
            "label":"",
            "type":29
         },{
            "label":"",
            "type":30
         },{
            "label":"31_射线",
            "type":31
         },{
            "label":"32_射线",
            "type":32
         },{
            "label":"33_抛人",
            "type":33
         }];
         new Label(v,0,0,"新增");
         maxbwidth = 0;
         i = 0;
         while(i < types.length)
         {
            data = types[i];
            if(data.label != "")
            {
               b = new SButton(v,0,0,types[i].label,function(param1:*):*
               {
                  self.addData(param1.target.data);
               });
               b.width;
               b.data = data;
               maxbwidth = Math.max(maxbwidth,b.width);
            }
            i = i + 1;
         }
         addp.width = maxbwidth;
         addp.height = v.height;
         skillButtonV2 = new VBox(th);
         new Label(skillButtonV2,0,0,"现有");
         if(!this.skc.data)
         {
            this.skc.data = {"s":[]};
         }
         json = this.skc.data.s;
         this.json = json;
         j = 0;
         while(j < json.length)
         {
            data = json[j];
            data.__id = j;
            addSkillButton(data);
            j = j + 1;
         }
         h2 = new HBox(th);
      }
      
      private function addSkillButton(param1:Object) : SButton
      {
         var label:String;
         var b:SButton;
         var data:Object = param1;
         if(!data.label)
         {
            label = "";
            if(data.hasOwnProperty("shootFrame"))
            {
               label = data.shootFrame + "帧 ";
            }
            label += data.type;
         }
         b = new SButton(skillButtonV2,0,0,label,function(param1:*):*
         {
            self.showData(param1.target.data);
            self.showBtn(param1.target);
         });
         b.toggle = true;
         b.width;
         b.data = data;
         return b;
      }
      
      public function addSkc(param1:SkillConfigVO) : void
      {
         this.skc = param1;
      }
      
      public function showBtn(param1:SButton) : void
      {
         if(currSbutton)
         {
            currSbutton.selected = false;
         }
         param1.selected = true;
         currSbutton = param1;
      }
      
      public function addData(param1:Object) : void
      {
         var _loc3_:Object = STypeConst.getSkillData(param1);
         this.json.push(_loc3_);
         var _loc2_:SButton = this.addSkillButton(_loc3_);
         this.showData(_loc3_);
         showBtn(_loc2_);
      }
      
      public function showData(param1:Object) : void
      {
         var v:VBox;
         var vvs:Array;
         var j:int;
         var f:Object;
         var i:int;
         var va1:*;
         var type:*;
         var sf:SField;
         var self:SkillParamWindow;
         var data:Object = param1;
         if(data)
         {
            trace("showData==",JSON.stringify(data));
            if(this._currSkillPane)
            {
               this._currSkillPane.removeChildren();
               this._currSkillPane.parent.removeChild(this._currSkillPane);
            }
            v = new VBox();
            this._currData = data;
            vvs = [];
            j = 0;
            while(j < STypeConst.FIELDS.length)
            {
               f = STypeConst.FIELDS[j];
               if(f.showIntype.indexOf(data.type) != -1 || f.showIntype.indexOf(0) != -1)
               {
                  vvs.push({
                     "key":f.name || f.label,
                     "value":0,
                     "data":f,
                     "field":f.label
                  });
               }
               j = j + 1;
            }
            new SButton(v,0,0,"测试",this.onTest);
            new SButton(v,0,0,"删除",this.onDel);
            i = 0;
            while(i < vvs.length)
            {
               va1 = this._currData[vvs[i].field];
               type = vvs[i].data.vt;
               sf = new SField(vvs[i].key,vvs[i].field,va1,type,this._currData,v);
               if(vvs[i].key == "summonCoordType" || vvs[i].key == "locatePostionType" || vvs[i].key == "targetTransType")
               {
                  sf.showCombobx(STypeConst.locate_names);
               }
               i = i + 1;
            }
            v.draw();
            self = this;
            setTimeout(function():void
            {
               var _loc1_:ScrollPane = new ScrollPane(h2);
               _loc1_.addChild(v);
               _loc1_.autoHideScrollBar = true;
               _loc1_.setSize(Math.min(310,v.width + 20),stage.stageHeight - 100);
               self._currSkillPane = _loc1_;
            },300);
         }
      }
      
      private function onTest(param1:*) : void
      {
         updateData();
         this.stage.dispatchEvent(new Event("onTest"));
      }
      
      private function onDel(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < this.json.length)
         {
            _loc2_ = this.json[_loc3_];
            _loc2_.__id = _loc3_;
            if(_loc2_.__id == this._currData.__id)
            {
               this.json.splice(_loc3_,1);
            }
            _loc3_++;
         }
         trace(" json====",JSON.stringify(this.json));
         if(currSbutton)
         {
            currSbutton.parent.removeChild(currSbutton);
         }
         currSbutton = null;
         if(this._currSkillPane)
         {
            this._currSkillPane.removeChildren();
            this._currSkillPane.parent.removeChild(this._currSkillPane);
         }
         this._currSkillPane = null;
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         super.onClose(param1);
         updateData();
         this.destroy();
      }
      
      private function updateData() : void
      {
         var _loc1_:String = JSON.stringify({"s":this.json});
         trace(" json====",_loc1_);
         this.skc.param = _loc1_;
         System.setClipboard(_loc1_);
      }
      
      public function destroy() : void
      {
         this.parent.removeEventListener("updateSkillParam",this.updateSkillParam);
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

