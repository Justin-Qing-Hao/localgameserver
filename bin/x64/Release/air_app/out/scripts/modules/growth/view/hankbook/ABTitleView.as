package modules.growth.view.hankbook
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import org.moon.TextManager;
   
   public class ABTitleView extends ABItemView
   {
      
      private var txtProperty:TextField;
      
      private var txtLevel:TextField;
      
      private var txtDes:TextField;
      
      private var titleVo:TitleVo;
      
      private var prop:Prop;
      
      public function ABTitleView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("titleItem");
         txtProperty = this.createtTitleTextMultiline(9,64,140,220,"",0,14,6233605,0,0,3);
         txtLevel = this.createTextField(106,45,38,21,"center",14);
         txtDes = this.createtTitleTextMultiline(9,288,140,50,"",0,14,6233605,false,0,0);
         tipType = "mall";
      }
      
      override public function setData(param1:Number) : void
      {
         var values:Array;
         var i:int;
         var v:Object;
         var len:int;
         var doValue:*;
         var buffId:int;
         var str:String;
         var id:Number = param1;
         titleVo = Unify.vo(id,"Title");
         this.visible = titleVo != null;
         if(titleVo)
         {
            doValue = function(param1:Object):String
            {
               var _loc2_:Object = titleVo.showDataJson;
               if(_loc2_)
               {
                  if(_loc2_[param1.attrName])
                  {
                     return _loc2_[param1.attrName];
                  }
               }
               return param1.value;
            };
            values = AttributeValue.getConfigAttributeArray(titleVo.cloneToObject());
            addProp();
            txtLevel.text = Unify.getLevelFormat(titleVo.lv);
            txtProperty.text = "";
            if(values.length > 10)
            {
               TextManager.setFontSize(txtProperty,12);
            }
            else
            {
               TextManager.setFontSize(txtProperty,14);
            }
            i = 0;
            while(i < values.length)
            {
               v = values[i];
               v["order"] = ItemVoManager.getIns().getConfigVoByProperty("name",v.attrName,"AttributeOrder").id;
               i = i + 1;
            }
            Unify.arraySortByParam(values,"order");
            len = Math.ceil(values.length / 1);
            i = 0;
            while(i < len)
            {
               v = values[i];
               txtProperty.appendText(v.name + ":" + doValue(v) + "\n");
               i = i + 1;
            }
            if(titleVo.isBuff == 1)
            {
               buffId = int(prop.titleVo.buffSceneIds[0]);
               str = ItemVoManager.getIns().getConfigVoById(buffId,"BuffScene").describe;
               txtProperty.appendText(str + "\n");
            }
            txtDes.text = titleVo.wayDescribe;
         }
      }
      
      private function addProp() : void
      {
         if(prop)
         {
            prop.removeFromParent(true);
            prop = null;
         }
         prop = new Prop(null);
         prop.newAddEventListener("complete",onPropCom);
         prop.isCenter = false;
         this.addChild(prop);
         prop.setPropId(titleVo.id);
      }
      
      private function onPropCom(param1:*) : void
      {
         prop.x = (-prop.width >> 1) + 78;
         prop.y = (-prop.height >> 1) + 25;
      }
   }
}

