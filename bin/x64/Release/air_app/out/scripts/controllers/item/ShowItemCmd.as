package controllers.item
{
   import com.greensock.TweenLite;
   import controllers.ModuleCommand;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.double11Dog.model.D11DProxy;
   import modules.utils.MaterialManager;
   import modules.utils.prop.ItemType;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowItemCmd extends ModuleCommand
   {
      
      protected var items:Array = [];
      
      protected var texts:Array = [];
      
      protected var mainPanel:MovieClip;
      
      protected var timeId:Number;
      
      protected var bottomY:Number;
      
      protected var propMessage:PropMessage;
      
      public function ShowItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var data:Object;
         var name:String;
         var fashionData:Object;
         var give:Array;
         var i:int;
         var obj:Object;
         var dogObj:Object;
         var o:Object;
         var isCardItem:Boolean;
         var propVo:PropVo;
         var buff:BuffSceneConfigVo;
         var text:TextField;
         var arr:Array;
         var money:TextField;
         var giveTextBg:MovieClip;
         var giveItemBg:MovieClip;
         var str:String;
         var offy:int;
         var len:int;
         var pData:Object;
         var prop:Prop;
         var notification:INotification = param1;
         "CMD_SHOW_ITEM";
         data = notification.getBody();
         fashionData = {
            "id":0,
            "count":0
         };
         if(data.hasOwnProperty("give"))
         {
            give = data.give;
            i = 0;
            for(; i < give.length; i = i + 1)
            {
               obj = give[i];
               if(obj.type == "coin")
               {
                  if(ItemVoManager.getIns().getIsShowMoney(obj.subType))
                  {
                     if(obj.subType == "duelPoint")
                     {
                        continue;
                     }
                     texts.push(ItemType.getMoneyName(obj.subType) + ":" + obj.count);
                     if(String(obj.subType).split("_")[0] == "dog")
                     {
                        dogObj = ItemVoManager.getIns().getConfigData("Double11Dog");
                        for each(o in dogObj)
                        {
                           if(o.consume_subType == obj.subType)
                           {
                              obj.id = o.propId;
                              items.push({
                                 "id":obj.id,
                                 "num":1
                              });
                              D11DProxy.doubleDogVo.addDog(obj.subType);
                           }
                        }
                     }
                  }
               }
               else
               {
                  if(obj.type == "petEgg")
                  {
                     texts.push("宠物:" + ItemVoManager.getIns().getPropName(obj.data.id));
                     break;
                  }
                  if(obj.type == "fashion")
                  {
                     if(fashionData.id == 0 || fashionData.id == obj.subType)
                     {
                        fashionData.id = obj.subType;
                        fashionData.count += obj.count;
                     }
                     else
                     {
                        obj.id = obj.subType;
                        items.push({
                           "id":obj.id,
                           "num":obj.count
                        });
                     }
                  }
                  else if(ItemType.isSeven(obj.type))
                  {
                     if(obj.type == "item")
                     {
                        propVo = ItemVoManager.getIns().getPropVoById(obj.id);
                        isCardItem = propVo.resourceId == -1;
                     }
                     if(isCardItem)
                     {
                        texts.push(propVo.name);
                     }
                     else
                     {
                        obj.id = obj.subType;
                        items.push({
                           "id":obj.id,
                           "num":obj.count
                        });
                     }
                  }
                  else if(obj.type == "buff")
                  {
                     buff = ItemVoManager.getIns().getConfigVoById(int(obj.subType),"BuffScene") as BuffSceneConfigVo;
                     texts.push(buff.giveDescribe);
                  }
                  else if(obj.type == "mazeProp")
                  {
                     obj.id = obj.subType;
                     items.push({
                        "id":obj.id,
                        "num":obj.count
                     });
                  }
               }
            }
            if(fashionData.id > 0)
            {
               items.push({
                  "id":fashionData.id,
                  "num":fashionData.count
               });
            }
         }
         if(facade.retrieveMediator("backpack") != null)
         {
            if(texts.length == 1)
            {
               arr = String(texts[0]).split(":");
               if(arr[0] == "灵魂")
               {
                  text = facade.retrieveMediator("BAG_MEDIATOR").getViewComponent().textSpirit;
                  money = TextManager.createTextField(text.x + text.width,text.y,20,20,"left",16,16711680);
                  money.text = "+" + arr[1];
                  text.parent.addChild(money);
                  TweenLite.to(money,2,{
                     "y":money.y - 20,
                     "alpha":0,
                     "onComplete":(function():*
                     {
                        var onCom:Function;
                        return onCom = function():void
                        {
                           if(text.parent)
                           {
                              text.parent.removeChild(money);
                           }
                        };
                     })()
                  });
                  return;
               }
            }
         }
         mainPanel = this.getMainPanel();
         giveTextBg = mainPanel["giveTextBg"];
         giveItemBg = mainPanel["giveItemBg"];
         if(data.hasOwnProperty("isDirectShow"))
         {
            texts = notification.getBody().texts;
         }
         if(data.hasOwnProperty("tips"))
         {
            texts.push(data.tips);
         }
         if(texts.length == 0)
         {
            giveTextBg.visible = false;
            giveItemBg.y = giveTextBg.y;
         }
         else
         {
            text = TextManager.createTextField(453,283,28,28,"center",20,16777215);
            mainPanel.addChild(text);
         }
         if(items.length == 0)
         {
            giveItemBg.visible = false;
         }
         if(giveTextBg.visible)
         {
            i = 0;
            while(i < texts.length)
            {
               str = texts[i];
               if(str != "")
               {
                  text.appendText(str);
                  if(i < texts.length - 1)
                  {
                     text.appendText("    ");
                  }
               }
               i = i + 1;
            }
         }
         offy = 10;
         if(text)
         {
            offy = text.textHeight / 2;
         }
         if(giveItemBg.visible)
         {
            len = int(items.length);
            propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),len,len,20);
            mainPanel.addChild(propMessage);
            propMessage.y = giveItemBg.y + offy;
            propMessage.x = GameData.STAGE_WIDTH - propMessage.width >> 1;
            i = 0;
            while(i < len)
            {
               pData = items[i];
               prop = new Prop(pData.id);
               propMessage.propBodys[i].addProp(prop);
               propMessage.propBodys[i].addFenShu(pData.num);
               i = i + 1;
            }
         }
         bottomY = giveItemBg.y + giveItemBg.height;
         this.addChild(mainPanel);
         mainPanel.alpha = 0;
         TweenLite.to(mainPanel,0.5,{"alpha":1});
         this.createTimeEvent();
      }
      
      protected function getMainPanel() : MovieClip
      {
         return MaterialManager.getIns().getMovieClip("showPanel");
      }
      
      protected function createTimeEvent() : void
      {
         timeId = setTimeout((function():*
         {
            var close:Function;
            return close = function():void
            {
               TweenLite.to(mainPanel,0.5,{
                  "alpha":0,
                  "onComplete":(function():*
                  {
                     var onCom:Function;
                     return onCom = function():void
                     {
                        remove();
                     };
                  })()
               });
            };
         })(),1500);
         mainPanel.addEventListener("click",onClose);
      }
      
      protected function onClose(param1:MouseEvent = null) : void
      {
         this.remove();
      }
      
      protected function remove() : void
      {
         mainPanel.removeEventListener("click",onClose);
         clearTimeout(timeId);
         this.removeChild(mainPanel);
         facade.sendNotification("CLOSE_SHOW_ITEM");
      }
   }
}

