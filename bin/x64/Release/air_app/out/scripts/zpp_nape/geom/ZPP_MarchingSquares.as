package zpp_nape.geom
{
   import nape.Config;
   import nape.geom.GeomPoly;
   import nape.geom.GeomPolyList;
   import nape.geom.IsoFunction;
   import nape.geom.Vec2;
   import zpp_nape.util.ZNPArray2_Float;
   import zpp_nape.util.ZNPArray2_ZPP_GeomVert;
   import zpp_nape.util.ZNPArray2_ZPP_MarchPair;
   import zpp_nape.util.ZPP_PubPool;
   
   public class ZPP_MarchingSquares
   {
      
      public static var isos:ZNPArray2_Float;
      
      public static var ints:ZNPArray2_ZPP_GeomVert;
      
      public static var map:ZNPArray2_ZPP_MarchPair;
      
      public static var look_march:Array = [-1,224,56,216,14,-1,54,214,131,99,-1,91,141,109,181,85];
      
      public static var me:ZPP_MarchingSquares = new ZPP_MarchingSquares();
      
      public function ZPP_MarchingSquares()
      {
      }
      
      public static function run(param1:IsoFunction, param2:Number, param3:Number, param4:Number, param5:Number, param6:Vec2, param7:int, param8:Boolean, param9:GeomPolyList) : void
      {
         var _loc11_:* = null as ZPP_Vec2;
         var _loc16_:* = 0;
         var _loc17_:int = 0;
         var _loc18_:Number = NaN;
         var _loc19_:int = 0;
         var _loc20_:* = 0;
         var _loc21_:int = 0;
         var _loc22_:Number = NaN;
         var _loc23_:* = null as ZNPArray2_Float;
         var _loc24_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:* = null as ZPP_MarchPair;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Boolean = false;
         var _loc31_:Boolean = false;
         var _loc32_:Boolean = false;
         var _loc33_:Boolean = false;
         var _loc34_:* = null as ZPP_MarchPair;
         var _loc35_:* = null as ZPP_GeomVert;
         var _loc36_:* = null as ZNPArray2_ZPP_MarchPair;
         var _loc37_:int = 0;
         var _loc38_:* = null as ZPP_MarchSpan;
         var _loc39_:* = null as ZPP_MarchPair;
         var _loc40_:int = 0;
         var _loc41_:* = null as ZPP_MarchSpan;
         var _loc42_:* = null as ZPP_MarchSpan;
         var _loc43_:* = null as ZPP_MarchSpan;
         var _loc44_:* = null as ZPP_MarchSpan;
         var _loc45_:* = null as ZPP_MarchSpan;
         var _loc46_:* = null as ZPP_MarchSpan;
         var _loc47_:* = null as ZPP_MarchSpan;
         §§push(param4 - param2);
         if((_loc11_ = param6.zpp_inner)._validate != null)
         {
            _loc11_._validate();
         }
         var _loc10_:Number;
         var _loc12_:int = _loc10_ = §§pop() / param6.zpp_inner.x;
         §§push(param5 - param3);
         if((_loc11_ = param6.zpp_inner)._validate != null)
         {
            _loc11_._validate();
         }
         var _loc13_:Number;
         var _loc14_:int = _loc13_ = §§pop() / param6.zpp_inner.y;
         if(_loc10_ != _loc12_)
         {
            _loc12_++;
         }
         if(_loc13_ != _loc14_)
         {
            _loc14_++;
         }
         if(param8)
         {
            if(ZPP_MarchingSquares.map == null)
            {
               ZPP_MarchingSquares.map = new ZNPArray2_ZPP_MarchPair(_loc12_,_loc14_);
            }
            else
            {
               ZPP_MarchingSquares.map.resize(_loc12_,_loc14_,null);
            }
         }
         if(ZPP_MarchingSquares.isos == null)
         {
            ZPP_MarchingSquares.isos = new ZNPArray2_Float(_loc12_ + 1,_loc14_ + 1);
         }
         else
         {
            ZPP_MarchingSquares.isos.resize(_loc12_ + 1,_loc14_ + 1,0);
         }
         var _loc15_:int = 0;
         _loc16_ = _loc14_ + 1;
         while(_loc15_ < _loc16_)
         {
            _loc17_ = _loc15_++;
            if(_loc17_ == 0)
            {
               _loc18_ = param3;
            }
            else if(_loc17_ <= _loc14_)
            {
               §§push(param3);
               if((_loc11_ = param6.zpp_inner)._validate != null)
               {
                  _loc11_._validate();
               }
               _loc18_ = §§pop() + param6.zpp_inner.y * _loc17_;
            }
            else
            {
               _loc18_ = param5;
            }
            _loc19_ = 0;
            _loc20_ = _loc12_ + 1;
            while(_loc19_ < _loc20_)
            {
               _loc21_ = _loc19_++;
               if(_loc21_ == 0)
               {
                  _loc22_ = param2;
               }
               else if(_loc21_ <= _loc12_)
               {
                  §§push(param2);
                  if((_loc11_ = param6.zpp_inner)._validate != null)
                  {
                     _loc11_._validate();
                  }
                  _loc22_ = §§pop() + param6.zpp_inner.x * _loc21_;
               }
               else
               {
                  _loc22_ = param4;
               }
               _loc23_ = ZPP_MarchingSquares.isos;
               _loc24_ = param1.iso(_loc22_,_loc18_);
               _loc23_.list[_loc17_ * _loc23_.width + _loc21_] = _loc24_;
            }
         }
         if(ZPP_MarchingSquares.ints == null)
         {
            ZPP_MarchingSquares.ints = new ZNPArray2_ZPP_GeomVert(_loc12_ + 1,(_loc14_ << 1) + 1);
         }
         else
         {
            ZPP_MarchingSquares.ints.resize(_loc12_ + 1,(_loc14_ << 1) + 1,null);
         }
         var _loc25_:ZPP_MarchSpan = null;
         if(param8)
         {
            if(ZPP_MarchSpan.zpp_pool == null)
            {
               _loc25_ = new ZPP_MarchSpan();
            }
            else
            {
               _loc25_ = ZPP_MarchSpan.zpp_pool;
               ZPP_MarchSpan.zpp_pool = _loc25_.next;
               _loc25_.next = null;
            }
            _loc25_.out = false;
            _loc25_.rank = 0;
         }
         _loc18_ = param3;
         _loc15_ = 0;
         while(_loc15_ < _loc14_)
         {
            _loc16_ = _loc15_++;
            _loc22_ = _loc18_;
            if(_loc16_ == _loc14_ - 1)
            {
               _loc24_ = param5;
            }
            else
            {
               §§push(param3);
               if((_loc11_ = param6.zpp_inner)._validate != null)
               {
                  _loc11_._validate();
               }
               _loc24_ = §§pop() + param6.zpp_inner.y * (_loc16_ + 1);
            }
            _loc18_ = _loc24_;
            _loc26_ = param2;
            _loc27_ = null;
            _loc17_ = 0;
            while(_loc17_ < _loc12_)
            {
               _loc19_ = _loc17_++;
               _loc28_ = _loc26_;
               if(_loc19_ == _loc12_ - 1)
               {
                  _loc29_ = param4;
               }
               else
               {
                  §§push(param2);
                  if((_loc11_ = param6.zpp_inner)._validate != null)
                  {
                     _loc11_._validate();
                  }
                  _loc29_ = §§pop() + param6.zpp_inner.x * (_loc19_ + 1);
               }
               _loc26_ = _loc29_;
               _loc30_ = _loc19_ == 0 || !param8;
               _loc31_ = _loc16_ == 0 || !param8;
               _loc32_ = _loc19_ == _loc12_ - 1 || !param8;
               _loc33_ = _loc16_ == _loc14_ - 1 || !param8;
               _loc34_ = ZPP_MarchingSquares.me.marchSquare(param1,ZPP_MarchingSquares.isos,ZPP_MarchingSquares.ints,_loc28_,_loc22_,_loc29_,_loc24_,_loc19_,_loc16_,_loc30_,_loc31_,_loc32_,_loc33_,param7);
               if(_loc34_ == null)
               {
                  _loc27_ = null;
               }
               else if(param8)
               {
                  if(_loc34_.p2 != null && _loc34_.okey2 != 14)
                  {
                     _loc35_ = _loc34_.p2;
                  }
                  else
                  {
                     _loc35_ = _loc34_.p1;
                  }
                  if(((_loc35_ == _loc34_.p2 ? _loc34_.okey2 : _loc34_.okey1) & 0x80) == 0)
                  {
                     _loc34_.pd = _loc35_.prev;
                  }
                  else
                  {
                     _loc34_.pd = _loc35_.prev.prev;
                  }
                  _loc36_ = ZPP_MarchingSquares.map;
                  _loc36_.list[_loc16_ * _loc36_.width + _loc19_] = _loc34_;
                  §§push(false);
                  if(_loc27_ != null)
                  {
                     §§pop();
                     _loc20_ = _loc34_.key1;
                     _loc21_ = _loc20_ & 1 | (_loc20_ & 0xC0) >> 5;
                     _loc37_ = 0;
                     if((_loc21_ & 1) != 0)
                     {
                        _loc37_++;
                     }
                     if((_loc21_ & 2) != 0)
                     {
                        _loc37_++;
                     }
                     if((_loc21_ & 4) != 0)
                     {
                        _loc37_++;
                     }
                     §§push(_loc37_ >= 2);
                  }
                  if(§§pop())
                  {
                     ZPP_MarchingSquares.me.combLR(_loc27_,_loc34_);
                     _loc34_.span1 = _loc27_.spanr;
                  }
                  else
                  {
                     if(ZPP_MarchSpan.zpp_pool == null)
                     {
                        _loc34_.span1 = new ZPP_MarchSpan();
                     }
                     else
                     {
                        _loc34_.span1 = ZPP_MarchSpan.zpp_pool;
                        ZPP_MarchSpan.zpp_pool = _loc34_.span1.next;
                        _loc34_.span1.next = null;
                     }
                     _loc38_ = _loc34_.span1;
                     _loc38_.out = false;
                     _loc38_.rank = 0;
                     _loc34_.span1.next = _loc25_;
                     _loc25_ = _loc34_.span1;
                  }
                  if(_loc34_.p2 != null)
                  {
                     if(ZPP_MarchSpan.zpp_pool == null)
                     {
                        _loc34_.span2 = new ZPP_MarchSpan();
                     }
                     else
                     {
                        _loc34_.span2 = ZPP_MarchSpan.zpp_pool;
                        ZPP_MarchSpan.zpp_pool = _loc34_.span2.next;
                        _loc34_.span2.next = null;
                     }
                     _loc38_ = _loc34_.span2;
                     _loc38_.out = false;
                     _loc38_.rank = 0;
                     _loc34_.span2.next = _loc25_;
                     _loc25_ = _loc34_.span2;
                     _loc34_.spanr = _loc34_.span2;
                  }
                  else
                  {
                     _loc34_.spanr = _loc34_.span1;
                  }
                  _loc20_ = (_loc34_.keyr & 0x1C) >> 2;
                  _loc21_ = 0;
                  if((_loc20_ & 1) != 0)
                  {
                     _loc21_++;
                  }
                  if((_loc20_ & 2) != 0)
                  {
                     _loc21_++;
                  }
                  if((_loc20_ & 4) != 0)
                  {
                     _loc21_++;
                  }
                  if(_loc21_ >= 2)
                  {
                     _loc27_ = _loc34_;
                  }
                  else
                  {
                     _loc27_ = null;
                  }
               }
               else
               {
                  ZPP_MarchingSquares.me.output(param9,_loc34_.p1);
                  if(_loc34_.p2 != null)
                  {
                     ZPP_MarchingSquares.me.output(param9,_loc34_.p2);
                  }
                  _loc39_ = _loc34_;
                  _loc39_.p1 = _loc39_.p2 = _loc39_.pr = _loc39_.pd = null;
                  _loc39_.span1 = _loc39_.span2 = _loc39_.spanr = null;
                  _loc39_.next = ZPP_MarchPair.zpp_pool;
                  ZPP_MarchPair.zpp_pool = _loc39_;
               }
            }
         }
         if(!param8)
         {
            return;
         }
         _loc15_ = 1;
         while(_loc15_ < _loc14_)
         {
            _loc16_ = _loc15_++;
            _loc38_ = null;
            _loc17_ = 0;
            while(_loc17_ < _loc12_)
            {
               _loc19_ = _loc17_++;
               _loc36_ = ZPP_MarchingSquares.map;
               _loc27_ = _loc36_.list[_loc16_ * _loc36_.width + _loc19_];
               if(_loc27_ == null)
               {
                  _loc38_ = null;
               }
               else
               {
                  if(_loc27_.p2 != null && _loc27_.okey2 == 14)
                  {
                     _loc20_ = _loc27_.okey2;
                  }
                  else
                  {
                     _loc20_ = _loc27_.okey1;
                  }
                  _loc21_ = _loc20_ & 7;
                  _loc37_ = 0;
                  if((_loc21_ & 1) != 0)
                  {
                     _loc37_++;
                  }
                  if((_loc21_ & 2) != 0)
                  {
                     _loc37_++;
                  }
                  if((_loc21_ & 4) != 0)
                  {
                     _loc37_++;
                  }
                  if(_loc37_ < 2)
                  {
                     _loc38_ = null;
                  }
                  else
                  {
                     _loc36_ = ZPP_MarchingSquares.map;
                     _loc34_ = _loc36_.list[(_loc16_ - 1) * _loc36_.width + _loc19_];
                     if(_loc34_ == null)
                     {
                        _loc38_ = null;
                     }
                     else
                     {
                        if(_loc34_.p2 != null && _loc34_.okey2 == 56)
                        {
                           _loc21_ = _loc34_.okey2;
                        }
                        else
                        {
                           _loc21_ = _loc34_.okey1;
                        }
                        _loc37_ = (_loc21_ & 0x70) >> 4;
                        _loc40_ = 0;
                        if((_loc37_ & 1) != 0)
                        {
                           _loc40_++;
                        }
                        if((_loc37_ & 2) != 0)
                        {
                           _loc40_++;
                        }
                        if((_loc37_ & 4) != 0)
                        {
                           _loc40_++;
                        }
                        if(_loc40_ < 2)
                        {
                           _loc38_ = null;
                        }
                        else
                        {
                           if(_loc34_.p2 != null && _loc34_.okey2 == 56)
                           {
                              _loc41_ = _loc34_.span2;
                           }
                           else
                           {
                              _loc41_ = _loc34_.span1;
                           }
                           if(_loc27_.p2 != null && _loc27_.okey2 == 14)
                           {
                              _loc42_ = _loc27_.span2;
                           }
                           else
                           {
                              _loc42_ = _loc27_.span1;
                           }
                           if(_loc41_ == _loc41_.parent)
                           {
                              §§push(_loc41_);
                           }
                           else
                           {
                              _loc43_ = _loc41_;
                              _loc44_ = null;
                              while(_loc43_ != _loc43_.parent)
                              {
                                 _loc45_ = _loc43_.parent;
                                 _loc43_.parent = _loc44_;
                                 _loc44_ = _loc43_;
                                 _loc43_ = _loc45_;
                              }
                              while(_loc44_ != null)
                              {
                                 _loc45_ = _loc44_.parent;
                                 _loc44_.parent = _loc43_;
                                 _loc44_ = _loc45_;
                              }
                              §§push(_loc43_);
                           }
                           if(_loc42_ == _loc42_.parent)
                           {
                              §§push(_loc42_);
                           }
                           else
                           {
                              _loc43_ = _loc42_;
                              _loc44_ = null;
                              while(_loc43_ != _loc43_.parent)
                              {
                                 _loc45_ = _loc43_.parent;
                                 _loc43_.parent = _loc44_;
                                 _loc44_ = _loc43_;
                                 _loc43_ = _loc45_;
                              }
                              while(_loc44_ != null)
                              {
                                 _loc45_ = _loc44_.parent;
                                 _loc44_.parent = _loc43_;
                                 _loc44_ = _loc45_;
                              }
                              §§push(_loc43_);
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc38_ != _loc42_)
                              {
                                 ZPP_MarchingSquares.me.combUD_virtual(_loc34_,_loc27_);
                              }
                           }
                           else
                           {
                              if(_loc41_ == _loc41_.parent)
                              {
                                 _loc43_ = _loc41_;
                              }
                              else
                              {
                                 _loc44_ = _loc41_;
                                 _loc45_ = null;
                                 while(_loc44_ != _loc44_.parent)
                                 {
                                    _loc46_ = _loc44_.parent;
                                    _loc44_.parent = _loc45_;
                                    _loc45_ = _loc44_;
                                    _loc44_ = _loc46_;
                                 }
                                 while(_loc45_ != null)
                                 {
                                    _loc46_ = _loc45_.parent;
                                    _loc45_.parent = _loc44_;
                                    _loc45_ = _loc46_;
                                 }
                                 _loc43_ = _loc44_;
                              }
                              if(_loc42_ == _loc42_.parent)
                              {
                                 _loc44_ = _loc42_;
                              }
                              else
                              {
                                 _loc45_ = _loc42_;
                                 _loc46_ = null;
                                 while(_loc45_ != _loc45_.parent)
                                 {
                                    _loc47_ = _loc45_.parent;
                                    _loc45_.parent = _loc46_;
                                    _loc46_ = _loc45_;
                                    _loc45_ = _loc47_;
                                 }
                                 while(_loc46_ != null)
                                 {
                                    _loc47_ = _loc46_.parent;
                                    _loc46_.parent = _loc45_;
                                    _loc46_ = _loc47_;
                                 }
                                 _loc44_ = _loc45_;
                              }
                              if(_loc43_ != _loc44_)
                              {
                                 if(_loc43_.rank < _loc44_.rank)
                                 {
                                    _loc43_.parent = _loc44_;
                                 }
                                 else if(_loc43_.rank > _loc44_.rank)
                                 {
                                    _loc44_.parent = _loc43_;
                                 }
                                 else
                                 {
                                    _loc44_.parent = _loc43_;
                                    ++_loc43_.rank;
                                 }
                              }
                              ZPP_MarchingSquares.me.combUD(_loc34_,_loc27_);
                           }
                           if(_loc42_ == _loc27_.span2)
                           {
                              _loc37_ = _loc27_.okey2;
                           }
                           else
                           {
                              _loc37_ = _loc27_.okey1;
                           }
                           if((_loc37_ & 4) != 0)
                           {
                              _loc38_ = _loc42_;
                           }
                           else
                           {
                              _loc38_ = null;
                           }
                        }
                     }
                  }
               }
            }
         }
         _loc15_ = 0;
         while(_loc15_ < _loc14_)
         {
            _loc16_ = _loc15_++;
            _loc17_ = 0;
            while(_loc17_ < _loc12_)
            {
               _loc19_ = _loc17_++;
               _loc36_ = ZPP_MarchingSquares.map;
               _loc27_ = _loc36_.list[_loc16_ * _loc36_.width + _loc19_];
               if(_loc27_ != null)
               {
                  if(_loc27_.span1 == _loc27_.span1.parent)
                  {
                     _loc38_ = _loc27_.span1;
                  }
                  else
                  {
                     _loc41_ = _loc27_.span1;
                     _loc42_ = null;
                     while(_loc41_ != _loc41_.parent)
                     {
                        _loc43_ = _loc41_.parent;
                        _loc41_.parent = _loc42_;
                        _loc42_ = _loc41_;
                        _loc41_ = _loc43_;
                     }
                     while(_loc42_ != null)
                     {
                        _loc43_ = _loc42_.parent;
                        _loc42_.parent = _loc41_;
                        _loc42_ = _loc43_;
                     }
                     _loc38_ = _loc41_;
                  }
                  if(!_loc38_.out)
                  {
                     _loc38_.out = true;
                     ZPP_MarchingSquares.me.output(param9,_loc27_.p1);
                  }
                  if(_loc27_.p2 != null)
                  {
                     if(_loc27_.span2 == _loc27_.span2.parent)
                     {
                        _loc38_ = _loc27_.span2;
                     }
                     else
                     {
                        _loc41_ = _loc27_.span2;
                        _loc42_ = null;
                        while(_loc41_ != _loc41_.parent)
                        {
                           _loc43_ = _loc41_.parent;
                           _loc41_.parent = _loc42_;
                           _loc42_ = _loc41_;
                           _loc41_ = _loc43_;
                        }
                        while(_loc42_ != null)
                        {
                           _loc43_ = _loc42_.parent;
                           _loc42_.parent = _loc41_;
                           _loc42_ = _loc43_;
                        }
                        _loc38_ = _loc41_;
                     }
                     if(!_loc38_.out)
                     {
                        _loc38_.out = true;
                        ZPP_MarchingSquares.me.output(param9,_loc27_.p2);
                     }
                  }
                  _loc34_ = _loc27_;
                  _loc34_.p1 = _loc34_.p2 = _loc34_.pr = _loc34_.pd = null;
                  _loc34_.span1 = _loc34_.span2 = _loc34_.spanr = null;
                  _loc34_.next = ZPP_MarchPair.zpp_pool;
                  ZPP_MarchPair.zpp_pool = _loc34_;
                  _loc36_ = ZPP_MarchingSquares.map;
                  _loc36_.list[_loc16_ * _loc36_.width + _loc19_] = null;
               }
            }
         }
         while(_loc25_ != null)
         {
            _loc38_ = _loc25_;
            _loc25_ = _loc38_.next;
            _loc41_ = _loc38_;
            _loc41_.parent = _loc41_;
            _loc41_.next = ZPP_MarchSpan.zpp_pool;
            ZPP_MarchSpan.zpp_pool = _loc41_;
         }
      }
      
      public static function ISO(param1:IsoFunction, param2:Number, param3:Number) : Number
      {
         return param1.iso(param2,param3);
      }
      
      public function ylerp(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:IsoFunction, param7:int) : Number
      {
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(param4 == 0)
         {
            _loc8_ = param1;
         }
         else if(param5 == 0)
         {
            _loc8_ = param2;
         }
         else
         {
            _loc9_ = param4 - param5;
            if(_loc9_ * _loc9_ < Config.epsilon * Config.epsilon)
            {
               _loc10_ = 0.5;
            }
            else
            {
               _loc10_ = param4 / _loc9_;
            }
            if(_loc10_ < 0)
            {
               _loc10_ = 0;
            }
            else if(_loc10_ > 1)
            {
               _loc10_ = 1;
            }
            _loc8_ = param1 + _loc10_ * (param2 - param1);
         }
         while(param7-- != 0 && param1 < _loc8_ && _loc8_ < param2)
         {
            _loc9_ = param6.iso(param3,_loc8_);
            if(_loc9_ == 0)
            {
               break;
            }
            if(param4 * _loc9_ < 0)
            {
               param2 = _loc8_;
               param5 = _loc9_;
            }
            else
            {
               param1 = _loc8_;
               param4 = _loc9_;
            }
            if(param4 == 0)
            {
               _loc8_ = param1;
            }
            else if(param5 == 0)
            {
               _loc8_ = param2;
            }
            else
            {
               _loc10_ = param4 - param5;
               if(_loc10_ * _loc10_ < Config.epsilon * Config.epsilon)
               {
                  _loc11_ = 0.5;
               }
               else
               {
                  _loc11_ = param4 / _loc10_;
               }
               if(_loc11_ < 0)
               {
                  _loc11_ = 0;
               }
               else if(_loc11_ > 1)
               {
                  _loc11_ = 1;
               }
               _loc8_ = param1 + _loc11_ * (param2 - param1);
            }
         }
         return _loc8_;
      }
      
      public function xlerp(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:IsoFunction, param7:int) : Number
      {
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(param4 == 0)
         {
            _loc8_ = param1;
         }
         else if(param5 == 0)
         {
            _loc8_ = param2;
         }
         else
         {
            _loc9_ = param4 - param5;
            if(_loc9_ * _loc9_ < Config.epsilon * Config.epsilon)
            {
               _loc10_ = 0.5;
            }
            else
            {
               _loc10_ = param4 / _loc9_;
            }
            if(_loc10_ < 0)
            {
               _loc10_ = 0;
            }
            else if(_loc10_ > 1)
            {
               _loc10_ = 1;
            }
            _loc8_ = param1 + _loc10_ * (param2 - param1);
         }
         while(param7-- != 0 && param1 < _loc8_ && _loc8_ < param2)
         {
            _loc9_ = param6.iso(_loc8_,param3);
            if(_loc9_ == 0)
            {
               break;
            }
            if(param4 * _loc9_ < 0)
            {
               param2 = _loc8_;
               param5 = _loc9_;
            }
            else
            {
               param1 = _loc8_;
               param4 = _loc9_;
            }
            if(param4 == 0)
            {
               _loc8_ = param1;
            }
            else if(param5 == 0)
            {
               _loc8_ = param2;
            }
            else
            {
               _loc10_ = param4 - param5;
               if(_loc10_ * _loc10_ < Config.epsilon * Config.epsilon)
               {
                  _loc11_ = 0.5;
               }
               else
               {
                  _loc11_ = param4 / _loc10_;
               }
               if(_loc11_ < 0)
               {
                  _loc11_ = 0;
               }
               else if(_loc11_ > 1)
               {
                  _loc11_ = 1;
               }
               _loc8_ = param1 + _loc11_ * (param2 - param1);
            }
         }
         return _loc8_;
      }
      
      public function output(param1:GeomPolyList, param2:ZPP_GeomVert) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:* = null as ZPP_GeomVert;
         var _loc6_:* = null as ZPP_GeomVert;
         var _loc7_:* = null as ZPP_GeomVert;
         var _loc8_:* = null as ZPP_GeomVert;
         if(param2 == null || param2.next == param2 || param2.next == param2.prev)
         {
            §§push(true);
         }
         else
         {
            _loc4_ = 0;
            _loc5_ = param2;
            _loc6_ = param2;
            if(_loc5_ != null)
            {
               _loc7_ = _loc5_;
               do
               {
                  _loc8_ = _loc7_;
                  _loc4_ += _loc8_.x * (_loc8_.next.y - _loc8_.prev.y);
               }
               while(_loc7_ = _loc7_.next, _loc7_ != _loc6_);
            }
            _loc3_ = _loc4_ * 0.5;
            §§push(_loc3_ * _loc3_ < Config.epsilon * Config.epsilon);
         }
         if(§§pop())
         {
            while(param2 != null)
            {
               if(param2 != null && param2.prev == param2)
               {
                  param2.next = param2.prev = null;
                  param2 = param2 = null;
               }
               else
               {
                  _loc5_ = param2.next;
                  param2.prev.next = param2.next;
                  param2.next.prev = param2.prev;
                  param2.next = param2.prev = null;
                  param2 = null;
                  param2 = _loc5_;
               }
            }
            return;
         }
         var _loc9_:GeomPoly = GeomPoly.get();
         _loc9_.zpp_inner.vertices = param2;
         if(param1.zpp_inner.reverse_flag)
         {
            param1.push(_loc9_);
         }
         else
         {
            param1.unshift(_loc9_);
         }
      }
      
      public function marchSquare(param1:IsoFunction, param2:ZNPArray2_Float, param3:ZNPArray2_ZPP_GeomVert, param4:Number, param5:Number, param6:Number, param7:Number, param8:int, param9:int, param10:Boolean, param11:Boolean, param12:Boolean, param13:Boolean, param14:int) : ZPP_MarchPair
      {
         var _loc20_:* = null as ZPP_MarchPair;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:* = null as ZPP_GeomVert;
         var _loc25_:* = null as ZPP_GeomVert;
         var _loc26_:Number = NaN;
         var _loc27_:* = null as ZPP_GeomVert;
         var _loc28_:Boolean = false;
         var _loc29_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Number = param2.list[param9 * param2.width + param8];
         if(_loc16_ < 0)
         {
            _loc15_ |= 8;
         }
         var _loc17_:Number = param2.list[param9 * param2.width + (param8 + 1)];
         if(_loc17_ < 0)
         {
            _loc15_ |= 4;
         }
         var _loc18_:Number = param2.list[(param9 + 1) * param2.width + (param8 + 1)];
         if(_loc18_ < 0)
         {
            _loc15_ |= 2;
         }
         var _loc19_:Number = param2.list[(param9 + 1) * param2.width + param8];
         if(_loc19_ < 0)
         {
            _loc15_ |= 1;
         }
         if(_loc15_ == 0)
         {
            return null;
         }
         if(ZPP_MarchPair.zpp_pool == null)
         {
            _loc20_ = new ZPP_MarchPair();
         }
         else
         {
            _loc20_ = ZPP_MarchPair.zpp_pool;
            ZPP_MarchPair.zpp_pool = _loc20_.next;
            _loc20_.next = null;
         }
         null;
         if(_loc15_ != 10 && _loc15_ != 5)
         {
            _loc21_ = int(ZPP_MarchingSquares.look_march[_loc15_]);
            _loc20_.okey1 = _loc21_;
            _loc22_ = 0;
            while(_loc22_ < 8)
            {
               _loc23_ = _loc22_++;
               if((_loc21_ & 1 << _loc23_) != 0)
               {
                  _loc24_ = null;
                  if(_loc23_ == 0)
                  {
                     if(ZPP_GeomVert.zpp_pool == null)
                     {
                        _loc25_ = new ZPP_GeomVert();
                     }
                     else
                     {
                        _loc25_ = ZPP_GeomVert.zpp_pool;
                        ZPP_GeomVert.zpp_pool = _loc25_.next;
                        _loc25_.next = null;
                     }
                     _loc25_.forced = false;
                     _loc25_.x = param4;
                     _loc25_.y = param5;
                     _loc24_ = _loc25_;
                     if(param10 || param11)
                     {
                        _loc24_.forced = true;
                     }
                  }
                  else if(_loc23_ == 2)
                  {
                     if(ZPP_GeomVert.zpp_pool == null)
                     {
                        _loc25_ = new ZPP_GeomVert();
                     }
                     else
                     {
                        _loc25_ = ZPP_GeomVert.zpp_pool;
                        ZPP_GeomVert.zpp_pool = _loc25_.next;
                        _loc25_.next = null;
                     }
                     _loc25_.forced = false;
                     _loc25_.x = param6;
                     _loc25_.y = param5;
                     _loc24_ = _loc25_;
                     if(param12 || param11)
                     {
                        _loc24_.forced = true;
                     }
                  }
                  else if(_loc23_ == 4)
                  {
                     if(ZPP_GeomVert.zpp_pool == null)
                     {
                        _loc25_ = new ZPP_GeomVert();
                     }
                     else
                     {
                        _loc25_ = ZPP_GeomVert.zpp_pool;
                        ZPP_GeomVert.zpp_pool = _loc25_.next;
                        _loc25_.next = null;
                     }
                     _loc25_.forced = false;
                     _loc25_.x = param6;
                     _loc25_.y = param7;
                     _loc24_ = _loc25_;
                     if(param12 || param13)
                     {
                        _loc24_.forced = true;
                     }
                  }
                  else if(_loc23_ == 6)
                  {
                     if(ZPP_GeomVert.zpp_pool == null)
                     {
                        _loc25_ = new ZPP_GeomVert();
                     }
                     else
                     {
                        _loc25_ = ZPP_GeomVert.zpp_pool;
                        ZPP_GeomVert.zpp_pool = _loc25_.next;
                        _loc25_.next = null;
                     }
                     _loc25_.forced = false;
                     _loc25_.x = param4;
                     _loc25_.y = param7;
                     _loc24_ = _loc25_;
                     if(param10 || param13)
                     {
                        _loc24_.forced = true;
                     }
                  }
                  else if(_loc23_ == 1)
                  {
                     _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                     if(_loc24_ == null)
                     {
                        _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc26_;
                        _loc25_.y = param5;
                        _loc24_ = _loc25_;
                        param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                     }
                     else
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc24_.x;
                        _loc25_.y = _loc24_.y;
                        _loc24_ = _loc25_;
                     }
                     if(param11)
                     {
                        _loc24_.forced = true;
                     }
                     if(_loc24_.x == param4 || _loc24_.x == param6)
                     {
                        if(_loc24_.x == param4 && (_loc21_ & 1) != 0 || _loc24_.x == param6 && (_loc21_ & 4) != 0)
                        {
                           _loc21_ ^= 2;
                        }
                     }
                  }
                  else if(_loc23_ == 5)
                  {
                     _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                     if(_loc24_ == null)
                     {
                        _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc26_;
                        _loc25_.y = param7;
                        _loc24_ = _loc25_;
                        param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                     }
                     else
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc24_.x;
                        _loc25_.y = _loc24_.y;
                        _loc24_ = _loc25_;
                     }
                     if(param13)
                     {
                        _loc24_.forced = true;
                     }
                     if(_loc24_.x == param4 || _loc24_.x == param6)
                     {
                        if(_loc24_.x == param4 && (_loc21_ & 0x40) != 0 || _loc24_.x == param6 && (_loc21_ & 0x10) != 0)
                        {
                           _loc21_ ^= 32;
                        }
                     }
                  }
                  else if(_loc23_ == 3)
                  {
                     _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                     if(_loc24_ == null)
                     {
                        _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param6;
                        _loc25_.y = _loc26_;
                        _loc24_ = _loc25_;
                        param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                     }
                     else
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc24_.x;
                        _loc25_.y = _loc24_.y;
                        _loc24_ = _loc25_;
                     }
                     if(param12)
                     {
                        _loc24_.forced = true;
                     }
                     if(_loc24_.y == param5 || _loc24_.y == param7)
                     {
                        if(_loc24_.y == param5 && (_loc21_ & 4) != 0 || _loc24_.y == param7 && (_loc21_ & 0x10) != 0)
                        {
                           _loc21_ ^= 8;
                        }
                     }
                  }
                  else
                  {
                     _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                     if(_loc24_ == null)
                     {
                        _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param4;
                        _loc25_.y = _loc26_;
                        _loc24_ = _loc25_;
                        param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                     }
                     else
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = _loc24_.x;
                        _loc25_.y = _loc24_.y;
                        _loc24_ = _loc25_;
                     }
                     if(param10)
                     {
                        _loc24_.forced = true;
                     }
                     if(_loc24_.y == param5 || _loc24_.y == param7)
                     {
                        if(_loc24_.y == param5 && (_loc21_ & 1) != 0 || _loc24_.y == param7 && (_loc21_ & 0x40) != 0)
                        {
                           _loc21_ ^= 128;
                        }
                     }
                  }
                  _loc25_ = _loc24_;
                  if(_loc20_.p1 == null)
                  {
                     _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                  }
                  else
                  {
                     _loc25_.prev = _loc20_.p1;
                     _loc25_.next = _loc20_.p1.next;
                     _loc20_.p1.next.prev = _loc25_;
                     _loc20_.p1.next = _loc25_;
                  }
                  _loc20_.p1 = _loc25_;
               }
            }
            _loc20_.p1 = _loc20_.p1.next;
            _loc20_.key1 = _loc21_;
            if(_loc21_ == 1 || _loc21_ == 4 || _loc21_ == 16 || _loc21_ == 64 || _loc21_ == 3 || _loc21_ == 12 || _loc21_ == 48 || _loc21_ == 192 || _loc21_ == 129 || _loc21_ == 6 || _loc21_ == 24 || _loc21_ == 96 || _loc21_ == 5 || _loc21_ == 20 || _loc21_ == 80 || _loc21_ == 65 || _loc21_ == 17 || _loc21_ == 68)
            {
               _loc21_ = 0;
               _loc20_.key1 = 0;
               _loc20_.p1 = null;
            }
            if(_loc21_ == 0)
            {
               _loc20_ = null;
            }
            else
            {
               _loc20_.pr = _loc20_.p1;
               _loc20_.okeyr = _loc20_.okey1;
               _loc20_.keyr = _loc20_.key1;
            }
         }
         else
         {
            _loc28_ = param1.iso(0.5 * (param4 + param6),0.5 * (param5 + param7)) < 0;
            if(_loc15_ == 10)
            {
               if(_loc28_)
               {
                  _loc21_ = 187;
                  _loc20_.okey1 = _loc21_;
                  _loc22_ = 0;
                  while(_loc22_ < 8)
                  {
                     _loc23_ = _loc22_++;
                     if((_loc21_ & 1 << _loc23_) != 0)
                     {
                        _loc24_ = null;
                        if(_loc23_ == 0)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param10 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 2)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param12 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 4)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param12 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 6)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param10 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 1)
                        {
                           _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param11)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc21_ & 1) != 0 || _loc24_.x == param6 && (_loc21_ & 4) != 0)
                              {
                                 _loc21_ ^= 2;
                              }
                           }
                        }
                        else if(_loc23_ == 5)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param13)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc21_ & 0x40) != 0 || _loc24_.x == param6 && (_loc21_ & 0x10) != 0)
                              {
                                 _loc21_ ^= 32;
                              }
                           }
                        }
                        else if(_loc23_ == 3)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param12)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc21_ & 4) != 0 || _loc24_.y == param7 && (_loc21_ & 0x10) != 0)
                              {
                                 _loc21_ ^= 8;
                              }
                           }
                        }
                        else
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param10)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc21_ & 1) != 0 || _loc24_.y == param7 && (_loc21_ & 0x40) != 0)
                              {
                                 _loc21_ ^= 128;
                              }
                           }
                        }
                        _loc25_ = _loc24_;
                        if(_loc20_.p1 == null)
                        {
                           _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                        }
                        else
                        {
                           _loc25_.prev = _loc20_.p1;
                           _loc25_.next = _loc20_.p1.next;
                           _loc20_.p1.next.prev = _loc25_;
                           _loc20_.p1.next = _loc25_;
                        }
                        _loc20_.p1 = _loc25_;
                     }
                  }
                  _loc20_.p1 = _loc20_.p1.next;
                  _loc20_.key1 = _loc21_;
                  if(_loc21_ == 1 || _loc21_ == 4 || _loc21_ == 16 || _loc21_ == 64 || _loc21_ == 3 || _loc21_ == 12 || _loc21_ == 48 || _loc21_ == 192 || _loc21_ == 129 || _loc21_ == 6 || _loc21_ == 24 || _loc21_ == 96 || _loc21_ == 5 || _loc21_ == 20 || _loc21_ == 80 || _loc21_ == 65 || _loc21_ == 17 || _loc21_ == 68)
                  {
                     _loc21_ = 0;
                     _loc20_.key1 = 0;
                     _loc20_.p1 = null;
                  }
                  if(_loc21_ == 0)
                  {
                     _loc20_ = null;
                  }
                  else
                  {
                     _loc20_.pr = _loc20_.p1;
                     _loc20_.okeyr = _loc20_.okey1;
                     _loc20_.keyr = _loc20_.key1;
                  }
               }
               else
               {
                  _loc21_ = 131;
                  _loc20_.okey1 = _loc21_;
                  _loc22_ = 0;
                  while(_loc22_ < 8)
                  {
                     _loc23_ = _loc22_++;
                     if((_loc21_ & 1 << _loc23_) != 0)
                     {
                        _loc24_ = null;
                        if(_loc23_ == 0)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param10 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 2)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param12 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 4)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param12 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 6)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param10 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc23_ == 1)
                        {
                           _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param11)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc21_ & 1) != 0 || _loc24_.x == param6 && (_loc21_ & 4) != 0)
                              {
                                 _loc21_ ^= 2;
                              }
                           }
                        }
                        else if(_loc23_ == 5)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param13)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc21_ & 0x40) != 0 || _loc24_.x == param6 && (_loc21_ & 0x10) != 0)
                              {
                                 _loc21_ ^= 32;
                              }
                           }
                        }
                        else if(_loc23_ == 3)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param12)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc21_ & 4) != 0 || _loc24_.y == param7 && (_loc21_ & 0x10) != 0)
                              {
                                 _loc21_ ^= 8;
                              }
                           }
                        }
                        else
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param10)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc21_ & 1) != 0 || _loc24_.y == param7 && (_loc21_ & 0x40) != 0)
                              {
                                 _loc21_ ^= 128;
                              }
                           }
                        }
                        _loc25_ = _loc24_;
                        if(_loc20_.p1 == null)
                        {
                           _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                        }
                        else
                        {
                           _loc25_.prev = _loc20_.p1;
                           _loc25_.next = _loc20_.p1.next;
                           _loc20_.p1.next.prev = _loc25_;
                           _loc20_.p1.next = _loc25_;
                        }
                        _loc20_.p1 = _loc25_;
                     }
                  }
                  _loc20_.p1 = _loc20_.p1.next;
                  _loc20_.key1 = _loc21_;
                  if(_loc21_ == 1 || _loc21_ == 4 || _loc21_ == 16 || _loc21_ == 64 || _loc21_ == 3 || _loc21_ == 12 || _loc21_ == 48 || _loc21_ == 192 || _loc21_ == 129 || _loc21_ == 6 || _loc21_ == 24 || _loc21_ == 96 || _loc21_ == 5 || _loc21_ == 20 || _loc21_ == 80 || _loc21_ == 65 || _loc21_ == 17 || _loc21_ == 68)
                  {
                     _loc21_ = 0;
                     _loc20_.key1 = 0;
                     _loc20_.p1 = null;
                  }
                  if(_loc21_ != 0)
                  {
                     _loc22_ = 56;
                     _loc20_.okey2 = _loc22_;
                     _loc23_ = 0;
                     while(_loc23_ < 8)
                     {
                        _loc29_ = _loc23_++;
                        if((_loc22_ & 1 << _loc29_) != 0)
                        {
                           _loc24_ = null;
                           if(_loc29_ == 0)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              if(param10 || param11)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 2)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              if(param12 || param11)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 4)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              if(param12 || param13)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 6)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              if(param10 || param13)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 1)
                           {
                              _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc26_;
                                 _loc25_.y = param5;
                                 _loc24_ = _loc25_;
                                 param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param11)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.x == param4 || _loc24_.x == param6)
                              {
                                 if(_loc24_.x == param4 && (_loc22_ & 1) != 0 || _loc24_.x == param6 && (_loc22_ & 4) != 0)
                                 {
                                    _loc22_ ^= 2;
                                 }
                              }
                           }
                           else if(_loc29_ == 5)
                           {
                              _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc26_;
                                 _loc25_.y = param7;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param13)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.x == param4 || _loc24_.x == param6)
                              {
                                 if(_loc24_.x == param4 && (_loc22_ & 0x40) != 0 || _loc24_.x == param6 && (_loc22_ & 0x10) != 0)
                                 {
                                    _loc22_ ^= 32;
                                 }
                              }
                           }
                           else if(_loc29_ == 3)
                           {
                              _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = param6;
                                 _loc25_.y = _loc26_;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param12)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.y == param5 || _loc24_.y == param7)
                              {
                                 if(_loc24_.y == param5 && (_loc22_ & 4) != 0 || _loc24_.y == param7 && (_loc22_ & 0x10) != 0)
                                 {
                                    _loc22_ ^= 8;
                                 }
                              }
                           }
                           else
                           {
                              _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = param4;
                                 _loc25_.y = _loc26_;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param10)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.y == param5 || _loc24_.y == param7)
                              {
                                 if(_loc24_.y == param5 && (_loc22_ & 1) != 0 || _loc24_.y == param7 && (_loc22_ & 0x40) != 0)
                                 {
                                    _loc22_ ^= 128;
                                 }
                              }
                           }
                           _loc25_ = _loc24_;
                           if(_loc20_.p2 == null)
                           {
                              _loc20_.p2 = _loc25_.prev = _loc25_.next = _loc25_;
                           }
                           else
                           {
                              _loc25_.prev = _loc20_.p2;
                              _loc25_.next = _loc20_.p2.next;
                              _loc20_.p2.next.prev = _loc25_;
                              _loc20_.p2.next = _loc25_;
                           }
                           _loc20_.p2 = _loc25_;
                        }
                     }
                     _loc20_.p2 = _loc20_.p2.next;
                     _loc20_.key2 = _loc22_;
                     if(_loc22_ == 1 || _loc22_ == 4 || _loc22_ == 16 || _loc22_ == 64 || _loc22_ == 3 || _loc22_ == 12 || _loc22_ == 48 || _loc22_ == 192 || _loc22_ == 129 || _loc22_ == 6 || _loc22_ == 24 || _loc22_ == 96 || _loc22_ == 5 || _loc22_ == 20 || _loc22_ == 80 || _loc22_ == 65 || _loc22_ == 17 || _loc22_ == 68)
                     {
                        _loc22_ = 0;
                        _loc20_.key2 = 0;
                        _loc20_.p2 = null;
                     }
                     if(_loc22_ == 0)
                     {
                        _loc20_.pr = _loc20_.p1;
                        _loc20_.okeyr = _loc20_.okey1;
                        _loc20_.keyr = _loc20_.key1;
                     }
                     else
                     {
                        _loc20_.pr = _loc20_.p2;
                        _loc20_.okeyr = _loc20_.okey2;
                        _loc20_.keyr = _loc20_.key2;
                     }
                  }
                  else
                  {
                     _loc22_ = 56;
                     _loc20_.okey1 = _loc22_;
                     _loc23_ = 0;
                     while(_loc23_ < 8)
                     {
                        _loc29_ = _loc23_++;
                        if((_loc22_ & 1 << _loc29_) != 0)
                        {
                           _loc24_ = null;
                           if(_loc29_ == 0)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              if(param10 || param11)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 2)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              if(param12 || param11)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 4)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              if(param12 || param13)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 6)
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              if(param10 || param13)
                              {
                                 _loc24_.forced = true;
                              }
                           }
                           else if(_loc29_ == 1)
                           {
                              _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc26_;
                                 _loc25_.y = param5;
                                 _loc24_ = _loc25_;
                                 param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param11)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.x == param4 || _loc24_.x == param6)
                              {
                                 if(_loc24_.x == param4 && (_loc22_ & 1) != 0 || _loc24_.x == param6 && (_loc22_ & 4) != 0)
                                 {
                                    _loc22_ ^= 2;
                                 }
                              }
                           }
                           else if(_loc29_ == 5)
                           {
                              _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc26_;
                                 _loc25_.y = param7;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param13)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.x == param4 || _loc24_.x == param6)
                              {
                                 if(_loc24_.x == param4 && (_loc22_ & 0x40) != 0 || _loc24_.x == param6 && (_loc22_ & 0x10) != 0)
                                 {
                                    _loc22_ ^= 32;
                                 }
                              }
                           }
                           else if(_loc29_ == 3)
                           {
                              _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = param6;
                                 _loc25_.y = _loc26_;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param12)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.y == param5 || _loc24_.y == param7)
                              {
                                 if(_loc24_.y == param5 && (_loc22_ & 4) != 0 || _loc24_.y == param7 && (_loc22_ & 0x10) != 0)
                                 {
                                    _loc22_ ^= 8;
                                 }
                              }
                           }
                           else
                           {
                              _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                              if(_loc24_ == null)
                              {
                                 _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = param4;
                                 _loc25_.y = _loc26_;
                                 _loc24_ = _loc25_;
                                 param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                              }
                              else
                              {
                                 if(ZPP_GeomVert.zpp_pool == null)
                                 {
                                    _loc25_ = new ZPP_GeomVert();
                                 }
                                 else
                                 {
                                    _loc25_ = ZPP_GeomVert.zpp_pool;
                                    ZPP_GeomVert.zpp_pool = _loc25_.next;
                                    _loc25_.next = null;
                                 }
                                 _loc25_.forced = false;
                                 _loc25_.x = _loc24_.x;
                                 _loc25_.y = _loc24_.y;
                                 _loc24_ = _loc25_;
                              }
                              if(param10)
                              {
                                 _loc24_.forced = true;
                              }
                              if(_loc24_.y == param5 || _loc24_.y == param7)
                              {
                                 if(_loc24_.y == param5 && (_loc22_ & 1) != 0 || _loc24_.y == param7 && (_loc22_ & 0x40) != 0)
                                 {
                                    _loc22_ ^= 128;
                                 }
                              }
                           }
                           _loc25_ = _loc24_;
                           if(_loc20_.p1 == null)
                           {
                              _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                           }
                           else
                           {
                              _loc25_.prev = _loc20_.p1;
                              _loc25_.next = _loc20_.p1.next;
                              _loc20_.p1.next.prev = _loc25_;
                              _loc20_.p1.next = _loc25_;
                           }
                           _loc20_.p1 = _loc25_;
                        }
                     }
                     _loc20_.p1 = _loc20_.p1.next;
                     _loc20_.key1 = _loc22_;
                     if(_loc22_ == 1 || _loc22_ == 4 || _loc22_ == 16 || _loc22_ == 64 || _loc22_ == 3 || _loc22_ == 12 || _loc22_ == 48 || _loc22_ == 192 || _loc22_ == 129 || _loc22_ == 6 || _loc22_ == 24 || _loc22_ == 96 || _loc22_ == 5 || _loc22_ == 20 || _loc22_ == 80 || _loc22_ == 65 || _loc22_ == 17 || _loc22_ == 68)
                     {
                        _loc22_ = 0;
                        _loc20_.key1 = 0;
                        _loc20_.p1 = null;
                     }
                     if(_loc22_ == 0)
                     {
                        _loc20_ = null;
                     }
                     else
                     {
                        _loc20_.pr = _loc20_.p1;
                        _loc20_.okeyr = _loc20_.okey1;
                        _loc20_.keyr = _loc20_.key1;
                     }
                  }
               }
            }
            else if(_loc28_)
            {
               _loc21_ = 238;
               _loc20_.okey1 = _loc21_;
               _loc22_ = 0;
               while(_loc22_ < 8)
               {
                  _loc23_ = _loc22_++;
                  if((_loc21_ & 1 << _loc23_) != 0)
                  {
                     _loc24_ = null;
                     if(_loc23_ == 0)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param4;
                        _loc25_.y = param5;
                        _loc24_ = _loc25_;
                        if(param10 || param11)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 2)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param6;
                        _loc25_.y = param5;
                        _loc24_ = _loc25_;
                        if(param12 || param11)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 4)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param6;
                        _loc25_.y = param7;
                        _loc24_ = _loc25_;
                        if(param12 || param13)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 6)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param4;
                        _loc25_.y = param7;
                        _loc24_ = _loc25_;
                        if(param10 || param13)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 1)
                     {
                        _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc26_;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param11)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.x == param4 || _loc24_.x == param6)
                        {
                           if(_loc24_.x == param4 && (_loc21_ & 1) != 0 || _loc24_.x == param6 && (_loc21_ & 4) != 0)
                           {
                              _loc21_ ^= 2;
                           }
                        }
                     }
                     else if(_loc23_ == 5)
                     {
                        _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc26_;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param13)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.x == param4 || _loc24_.x == param6)
                        {
                           if(_loc24_.x == param4 && (_loc21_ & 0x40) != 0 || _loc24_.x == param6 && (_loc21_ & 0x10) != 0)
                           {
                              _loc21_ ^= 32;
                           }
                        }
                     }
                     else if(_loc23_ == 3)
                     {
                        _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                        if(_loc24_ == null)
                        {
                           _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = _loc26_;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param12)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.y == param5 || _loc24_.y == param7)
                        {
                           if(_loc24_.y == param5 && (_loc21_ & 4) != 0 || _loc24_.y == param7 && (_loc21_ & 0x10) != 0)
                           {
                              _loc21_ ^= 8;
                           }
                        }
                     }
                     else
                     {
                        _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = _loc26_;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param10)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.y == param5 || _loc24_.y == param7)
                        {
                           if(_loc24_.y == param5 && (_loc21_ & 1) != 0 || _loc24_.y == param7 && (_loc21_ & 0x40) != 0)
                           {
                              _loc21_ ^= 128;
                           }
                        }
                     }
                     _loc25_ = _loc24_;
                     if(_loc20_.p1 == null)
                     {
                        _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                     }
                     else
                     {
                        _loc25_.prev = _loc20_.p1;
                        _loc25_.next = _loc20_.p1.next;
                        _loc20_.p1.next.prev = _loc25_;
                        _loc20_.p1.next = _loc25_;
                     }
                     _loc20_.p1 = _loc25_;
                  }
               }
               _loc20_.p1 = _loc20_.p1.next;
               _loc20_.key1 = _loc21_;
               if(_loc21_ == 1 || _loc21_ == 4 || _loc21_ == 16 || _loc21_ == 64 || _loc21_ == 3 || _loc21_ == 12 || _loc21_ == 48 || _loc21_ == 192 || _loc21_ == 129 || _loc21_ == 6 || _loc21_ == 24 || _loc21_ == 96 || _loc21_ == 5 || _loc21_ == 20 || _loc21_ == 80 || _loc21_ == 65 || _loc21_ == 17 || _loc21_ == 68)
               {
                  _loc21_ = 0;
                  _loc20_.key1 = 0;
                  _loc20_.p1 = null;
               }
               if(_loc21_ == 0)
               {
                  _loc20_ = null;
               }
               else
               {
                  _loc20_.pr = _loc20_.p1;
                  _loc20_.okeyr = _loc20_.okey1;
                  _loc20_.keyr = _loc20_.key1;
               }
            }
            else
            {
               _loc21_ = 224;
               _loc20_.okey1 = _loc21_;
               _loc22_ = 0;
               while(_loc22_ < 8)
               {
                  _loc23_ = _loc22_++;
                  if((_loc21_ & 1 << _loc23_) != 0)
                  {
                     _loc24_ = null;
                     if(_loc23_ == 0)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param4;
                        _loc25_.y = param5;
                        _loc24_ = _loc25_;
                        if(param10 || param11)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 2)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param6;
                        _loc25_.y = param5;
                        _loc24_ = _loc25_;
                        if(param12 || param11)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 4)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param6;
                        _loc25_.y = param7;
                        _loc24_ = _loc25_;
                        if(param12 || param13)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 6)
                     {
                        if(ZPP_GeomVert.zpp_pool == null)
                        {
                           _loc25_ = new ZPP_GeomVert();
                        }
                        else
                        {
                           _loc25_ = ZPP_GeomVert.zpp_pool;
                           ZPP_GeomVert.zpp_pool = _loc25_.next;
                           _loc25_.next = null;
                        }
                        _loc25_.forced = false;
                        _loc25_.x = param4;
                        _loc25_.y = param7;
                        _loc24_ = _loc25_;
                        if(param10 || param13)
                        {
                           _loc24_.forced = true;
                        }
                     }
                     else if(_loc23_ == 1)
                     {
                        _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc26_;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param11)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.x == param4 || _loc24_.x == param6)
                        {
                           if(_loc24_.x == param4 && (_loc21_ & 1) != 0 || _loc24_.x == param6 && (_loc21_ & 4) != 0)
                           {
                              _loc21_ ^= 2;
                           }
                        }
                     }
                     else if(_loc23_ == 5)
                     {
                        _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc26_;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param13)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.x == param4 || _loc24_.x == param6)
                        {
                           if(_loc24_.x == param4 && (_loc21_ & 0x40) != 0 || _loc24_.x == param6 && (_loc21_ & 0x10) != 0)
                           {
                              _loc21_ ^= 32;
                           }
                        }
                     }
                     else if(_loc23_ == 3)
                     {
                        _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                        if(_loc24_ == null)
                        {
                           _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = _loc26_;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param12)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.y == param5 || _loc24_.y == param7)
                        {
                           if(_loc24_.y == param5 && (_loc21_ & 4) != 0 || _loc24_.y == param7 && (_loc21_ & 0x10) != 0)
                           {
                              _loc21_ ^= 8;
                           }
                        }
                     }
                     else
                     {
                        _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                        if(_loc24_ == null)
                        {
                           _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = _loc26_;
                           _loc24_ = _loc25_;
                           param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                        }
                        else
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = _loc24_.x;
                           _loc25_.y = _loc24_.y;
                           _loc24_ = _loc25_;
                        }
                        if(param10)
                        {
                           _loc24_.forced = true;
                        }
                        if(_loc24_.y == param5 || _loc24_.y == param7)
                        {
                           if(_loc24_.y == param5 && (_loc21_ & 1) != 0 || _loc24_.y == param7 && (_loc21_ & 0x40) != 0)
                           {
                              _loc21_ ^= 128;
                           }
                        }
                     }
                     _loc25_ = _loc24_;
                     if(_loc20_.p1 == null)
                     {
                        _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                     }
                     else
                     {
                        _loc25_.prev = _loc20_.p1;
                        _loc25_.next = _loc20_.p1.next;
                        _loc20_.p1.next.prev = _loc25_;
                        _loc20_.p1.next = _loc25_;
                     }
                     _loc20_.p1 = _loc25_;
                  }
               }
               _loc20_.p1 = _loc20_.p1.next;
               _loc20_.key1 = _loc21_;
               if(_loc21_ == 1 || _loc21_ == 4 || _loc21_ == 16 || _loc21_ == 64 || _loc21_ == 3 || _loc21_ == 12 || _loc21_ == 48 || _loc21_ == 192 || _loc21_ == 129 || _loc21_ == 6 || _loc21_ == 24 || _loc21_ == 96 || _loc21_ == 5 || _loc21_ == 20 || _loc21_ == 80 || _loc21_ == 65 || _loc21_ == 17 || _loc21_ == 68)
               {
                  _loc21_ = 0;
                  _loc20_.key1 = 0;
                  _loc20_.p1 = null;
               }
               if(_loc21_ != 0)
               {
                  _loc22_ = 14;
                  _loc20_.okey2 = _loc22_;
                  _loc23_ = 0;
                  while(_loc23_ < 8)
                  {
                     _loc29_ = _loc23_++;
                     if((_loc22_ & 1 << _loc29_) != 0)
                     {
                        _loc24_ = null;
                        if(_loc29_ == 0)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param10 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 2)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param12 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 4)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param12 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 6)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param10 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 1)
                        {
                           _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param11)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc22_ & 1) != 0 || _loc24_.x == param6 && (_loc22_ & 4) != 0)
                              {
                                 _loc22_ ^= 2;
                              }
                           }
                        }
                        else if(_loc29_ == 5)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param13)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc22_ & 0x40) != 0 || _loc24_.x == param6 && (_loc22_ & 0x10) != 0)
                              {
                                 _loc22_ ^= 32;
                              }
                           }
                        }
                        else if(_loc29_ == 3)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param12)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc22_ & 4) != 0 || _loc24_.y == param7 && (_loc22_ & 0x10) != 0)
                              {
                                 _loc22_ ^= 8;
                              }
                           }
                        }
                        else
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param10)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc22_ & 1) != 0 || _loc24_.y == param7 && (_loc22_ & 0x40) != 0)
                              {
                                 _loc22_ ^= 128;
                              }
                           }
                        }
                        _loc25_ = _loc24_;
                        if(_loc20_.p2 == null)
                        {
                           _loc20_.p2 = _loc25_.prev = _loc25_.next = _loc25_;
                        }
                        else
                        {
                           _loc25_.prev = _loc20_.p2;
                           _loc25_.next = _loc20_.p2.next;
                           _loc20_.p2.next.prev = _loc25_;
                           _loc20_.p2.next = _loc25_;
                        }
                        _loc20_.p2 = _loc25_;
                     }
                  }
                  _loc20_.p2 = _loc20_.p2.next;
                  _loc20_.key2 = _loc22_;
                  if(_loc22_ == 1 || _loc22_ == 4 || _loc22_ == 16 || _loc22_ == 64 || _loc22_ == 3 || _loc22_ == 12 || _loc22_ == 48 || _loc22_ == 192 || _loc22_ == 129 || _loc22_ == 6 || _loc22_ == 24 || _loc22_ == 96 || _loc22_ == 5 || _loc22_ == 20 || _loc22_ == 80 || _loc22_ == 65 || _loc22_ == 17 || _loc22_ == 68)
                  {
                     _loc22_ = 0;
                     _loc20_.key2 = 0;
                     _loc20_.p2 = null;
                  }
                  if(_loc22_ == 0)
                  {
                     _loc20_.pr = _loc20_.p1;
                     _loc20_.okeyr = _loc20_.okey1;
                     _loc20_.keyr = _loc20_.key1;
                  }
                  else
                  {
                     _loc20_.pr = _loc20_.p2;
                     _loc20_.okeyr = _loc20_.okey2;
                     _loc20_.keyr = _loc20_.key2;
                  }
               }
               else
               {
                  _loc22_ = 14;
                  _loc20_.okey1 = _loc22_;
                  _loc23_ = 0;
                  while(_loc23_ < 8)
                  {
                     _loc29_ = _loc23_++;
                     if((_loc22_ & 1 << _loc29_) != 0)
                     {
                        _loc24_ = null;
                        if(_loc29_ == 0)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param10 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 2)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param5;
                           _loc24_ = _loc25_;
                           if(param12 || param11)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 4)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param6;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param12 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 6)
                        {
                           if(ZPP_GeomVert.zpp_pool == null)
                           {
                              _loc25_ = new ZPP_GeomVert();
                           }
                           else
                           {
                              _loc25_ = ZPP_GeomVert.zpp_pool;
                              ZPP_GeomVert.zpp_pool = _loc25_.next;
                              _loc25_.next = null;
                           }
                           _loc25_.forced = false;
                           _loc25_.x = param4;
                           _loc25_.y = param7;
                           _loc24_ = _loc25_;
                           if(param10 || param13)
                           {
                              _loc24_.forced = true;
                           }
                        }
                        else if(_loc29_ == 1)
                        {
                           _loc24_ = param3.list[(param9 << 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param5,_loc16_,_loc17_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param5;
                              _loc24_ = _loc25_;
                              param3.list[(param9 << 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param11)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc22_ & 1) != 0 || _loc24_.x == param6 && (_loc22_ & 4) != 0)
                              {
                                 _loc22_ ^= 2;
                              }
                           }
                        }
                        else if(_loc29_ == 5)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 2) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = xlerp(param4,param6,param7,_loc19_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc26_;
                              _loc25_.y = param7;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 2) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param13)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.x == param4 || _loc24_.x == param6)
                           {
                              if(_loc24_.x == param4 && (_loc22_ & 0x40) != 0 || _loc24_.x == param6 && (_loc22_ & 0x10) != 0)
                              {
                                 _loc22_ ^= 32;
                              }
                           }
                        }
                        else if(_loc29_ == 3)
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param6,_loc17_,_loc18_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param6;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + (param8 + 1)] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param12)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc22_ & 4) != 0 || _loc24_.y == param7 && (_loc22_ & 0x10) != 0)
                              {
                                 _loc22_ ^= 8;
                              }
                           }
                        }
                        else
                        {
                           _loc24_ = param3.list[((param9 << 1) + 1) * param3.width + param8];
                           if(_loc24_ == null)
                           {
                              _loc26_ = ylerp(param5,param7,param4,_loc16_,_loc19_,param1,param14);
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = param4;
                              _loc25_.y = _loc26_;
                              _loc24_ = _loc25_;
                              param3.list[((param9 << 1) + 1) * param3.width + param8] = _loc24_;
                           }
                           else
                           {
                              if(ZPP_GeomVert.zpp_pool == null)
                              {
                                 _loc25_ = new ZPP_GeomVert();
                              }
                              else
                              {
                                 _loc25_ = ZPP_GeomVert.zpp_pool;
                                 ZPP_GeomVert.zpp_pool = _loc25_.next;
                                 _loc25_.next = null;
                              }
                              _loc25_.forced = false;
                              _loc25_.x = _loc24_.x;
                              _loc25_.y = _loc24_.y;
                              _loc24_ = _loc25_;
                           }
                           if(param10)
                           {
                              _loc24_.forced = true;
                           }
                           if(_loc24_.y == param5 || _loc24_.y == param7)
                           {
                              if(_loc24_.y == param5 && (_loc22_ & 1) != 0 || _loc24_.y == param7 && (_loc22_ & 0x40) != 0)
                              {
                                 _loc22_ ^= 128;
                              }
                           }
                        }
                        _loc25_ = _loc24_;
                        if(_loc20_.p1 == null)
                        {
                           _loc20_.p1 = _loc25_.prev = _loc25_.next = _loc25_;
                        }
                        else
                        {
                           _loc25_.prev = _loc20_.p1;
                           _loc25_.next = _loc20_.p1.next;
                           _loc20_.p1.next.prev = _loc25_;
                           _loc20_.p1.next = _loc25_;
                        }
                        _loc20_.p1 = _loc25_;
                     }
                  }
                  _loc20_.p1 = _loc20_.p1.next;
                  _loc20_.key1 = _loc22_;
                  if(_loc22_ == 1 || _loc22_ == 4 || _loc22_ == 16 || _loc22_ == 64 || _loc22_ == 3 || _loc22_ == 12 || _loc22_ == 48 || _loc22_ == 192 || _loc22_ == 129 || _loc22_ == 6 || _loc22_ == 24 || _loc22_ == 96 || _loc22_ == 5 || _loc22_ == 20 || _loc22_ == 80 || _loc22_ == 65 || _loc22_ == 17 || _loc22_ == 68)
                  {
                     _loc22_ = 0;
                     _loc20_.key1 = 0;
                     _loc20_.p1 = null;
                  }
                  if(_loc22_ == 0)
                  {
                     _loc20_ = null;
                  }
                  else
                  {
                     _loc20_.pr = _loc20_.p1;
                     _loc20_.okeyr = _loc20_.okey1;
                     _loc20_.keyr = _loc20_.key1;
                  }
               }
            }
         }
         return _loc20_;
      }
      
      public function lerp(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param3 == 0)
         {
            return param1;
         }
         if(param4 == 0)
         {
            return param2;
         }
         _loc5_ = param3 - param4;
         if(_loc5_ * _loc5_ < Config.epsilon * Config.epsilon)
         {
            _loc6_ = 0.5;
         }
         else
         {
            _loc6_ = param3 / _loc5_;
         }
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         else if(_loc6_ > 1)
         {
            _loc6_ = 1;
         }
         return param1 + _loc6_ * (param2 - param1);
      }
      
      public function combUD_virtual(param1:ZPP_MarchPair, param2:ZPP_MarchPair) : void
      {
         var _loc3_:* = null as ZPP_GeomVert;
         var _loc4_:* = null as ZPP_GeomVert;
         if(param1.p2 != null && param1.key2 == 56)
         {
            _loc3_ = param1.p2;
         }
         else
         {
            _loc3_ = param1.p1;
         }
         if(param2.p2 != null && param2.key2 == 14)
         {
            _loc4_ = param2.p2;
         }
         else
         {
            _loc4_ = param2.p1;
         }
         var _loc5_:ZPP_GeomVert = param1.pd;
         var _loc6_:ZPP_GeomVert = _loc4_;
         var _loc7_:ZPP_GeomVert = _loc5_.prev;
         var _loc8_:ZPP_GeomVert = _loc6_.next;
         _loc5_.forced = _loc6_.forced = Boolean(_loc7_.forced = Boolean(_loc8_.forced = true));
      }
      
      public function combUD(param1:ZPP_MarchPair, param2:ZPP_MarchPair) : void
      {
         var _loc3_:* = null as ZPP_GeomVert;
         var _loc4_:* = null as ZPP_GeomVert;
         var _loc10_:* = null as Vec2;
         var _loc11_:* = null as ZPP_Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as ZPP_Vec2;
         if(param1.p2 != null && param1.key2 == 56)
         {
            _loc3_ = param1.p2;
         }
         else
         {
            _loc3_ = param1.p1;
         }
         if(param2.p2 != null && param2.key2 == 14)
         {
            _loc4_ = param2.p2;
         }
         else
         {
            _loc4_ = param2.p1;
         }
         var _loc5_:ZPP_GeomVert = param1.pd;
         var _loc6_:ZPP_GeomVert = _loc4_;
         var _loc7_:ZPP_GeomVert = _loc5_.prev;
         var _loc8_:ZPP_GeomVert = _loc6_.next;
         _loc6_.next = _loc5_.next;
         _loc5_.next.prev = _loc6_;
         var _loc9_:ZPP_GeomVert = _loc5_;
         if(_loc9_.wrap != null)
         {
            _loc9_.wrap.zpp_inner._inuse = false;
            _loc10_ = _loc9_.wrap;
            _loc11_ = _loc10_.zpp_inner;
            _loc10_.zpp_inner.outer = null;
            _loc10_.zpp_inner = null;
            _loc12_ = _loc10_;
            _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc12_;
            _loc13_ = _loc11_;
            if(_loc13_.outer != null)
            {
               _loc13_.outer.zpp_inner = null;
               _loc13_.outer = null;
            }
            _loc13_._isimmutable = null;
            _loc13_._validate = null;
            _loc13_._invalidate = null;
            _loc13_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc13_;
            _loc9_.wrap = null;
         }
         _loc9_.prev = _loc9_.next = null;
         _loc9_.next = ZPP_GeomVert.zpp_pool;
         ZPP_GeomVert.zpp_pool = _loc9_;
         _loc8_.prev = _loc7_.prev;
         _loc7_.prev.next = _loc8_;
         if(_loc7_ == param1.p1)
         {
            param1.p1 = _loc8_;
         }
         _loc9_ = _loc7_;
         if(_loc9_.wrap != null)
         {
            _loc9_.wrap.zpp_inner._inuse = false;
            _loc10_ = _loc9_.wrap;
            _loc11_ = _loc10_.zpp_inner;
            _loc10_.zpp_inner.outer = null;
            _loc10_.zpp_inner = null;
            _loc12_ = _loc10_;
            _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc12_;
            _loc13_ = _loc11_;
            if(_loc13_.outer != null)
            {
               _loc13_.outer.zpp_inner = null;
               _loc13_.outer = null;
            }
            _loc13_._isimmutable = null;
            _loc13_._validate = null;
            _loc13_._invalidate = null;
            _loc13_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc13_;
            _loc9_.wrap = null;
         }
         _loc9_.prev = _loc9_.next = null;
         _loc9_.next = ZPP_GeomVert.zpp_pool;
         ZPP_GeomVert.zpp_pool = _loc9_;
      }
      
      public function combLR(param1:ZPP_MarchPair, param2:ZPP_MarchPair) : void
      {
         var _loc3_:* = null as ZPP_GeomVert;
         var _loc4_:* = null as ZPP_GeomVert;
         var _loc8_:* = null as ZPP_GeomVert;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as ZPP_Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as ZPP_Vec2;
         var _loc13_:* = null as ZPP_GeomVert;
         _loc4_ = param1.pr;
         var _loc5_:int = param1.okeyr & 7;
         if(_loc5_ == 0)
         {
            _loc3_ = _loc4_;
         }
         else if(_loc5_ == 3)
         {
            _loc3_ = _loc4_.next.next;
         }
         else
         {
            _loc3_ = _loc4_.next;
         }
         var _loc6_:ZPP_GeomVert = param2.p1;
         if((param2.okey1 & 1) == 0)
         {
            _loc4_ = _loc6_.prev;
         }
         else
         {
            _loc4_ = _loc6_;
         }
         _loc6_ = _loc3_.next;
         var _loc7_:ZPP_GeomVert = _loc4_.prev;
         if((param1.keyr & 4) != 0)
         {
            if(param2.pr == param2.p1)
            {
               param2.pr = _loc3_.prev;
            }
            param2.p1 = _loc3_.prev;
            _loc3_.prev.next = _loc4_.next;
            _loc4_.next.prev = _loc3_.prev;
            _loc8_ = _loc3_;
            if(_loc8_.wrap != null)
            {
               _loc8_.wrap.zpp_inner._inuse = false;
               _loc9_ = _loc8_.wrap;
               _loc10_ = _loc9_.zpp_inner;
               _loc9_.zpp_inner.outer = null;
               _loc9_.zpp_inner = null;
               _loc11_ = _loc9_;
               _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc11_;
               _loc12_ = _loc10_;
               if(_loc12_.outer != null)
               {
                  _loc12_.outer.zpp_inner = null;
                  _loc12_.outer = null;
               }
               _loc12_._isimmutable = null;
               _loc12_._validate = null;
               _loc12_._invalidate = null;
               _loc12_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc12_;
               _loc8_.wrap = null;
            }
            _loc8_.prev = _loc8_.next = null;
            _loc8_.next = ZPP_GeomVert.zpp_pool;
            ZPP_GeomVert.zpp_pool = _loc8_;
         }
         else
         {
            _loc3_.next = _loc4_.next;
            _loc4_.next.prev = _loc3_;
         }
         _loc8_ = _loc4_;
         if(_loc8_.wrap != null)
         {
            _loc8_.wrap.zpp_inner._inuse = false;
            _loc9_ = _loc8_.wrap;
            _loc10_ = _loc9_.zpp_inner;
            _loc9_.zpp_inner.outer = null;
            _loc9_.zpp_inner = null;
            _loc11_ = _loc9_;
            _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc11_;
            _loc12_ = _loc10_;
            if(_loc12_.outer != null)
            {
               _loc12_.outer.zpp_inner = null;
               _loc12_.outer = null;
            }
            _loc12_._isimmutable = null;
            _loc12_._validate = null;
            _loc12_._invalidate = null;
            _loc12_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc12_;
            _loc8_.wrap = null;
         }
         _loc8_.prev = _loc8_.next = null;
         _loc8_.next = ZPP_GeomVert.zpp_pool;
         ZPP_GeomVert.zpp_pool = _loc8_;
         if((param1.keyr & 0x10) != 0)
         {
            param2.pd = _loc6_.next;
            _loc6_.next.prev = _loc7_.prev;
            _loc7_.prev.next = _loc6_.next;
            _loc8_ = _loc6_;
            if(_loc8_.wrap != null)
            {
               _loc8_.wrap.zpp_inner._inuse = false;
               _loc9_ = _loc8_.wrap;
               _loc10_ = _loc9_.zpp_inner;
               _loc9_.zpp_inner.outer = null;
               _loc9_.zpp_inner = null;
               _loc11_ = _loc9_;
               _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc11_;
               _loc12_ = _loc10_;
               if(_loc12_.outer != null)
               {
                  _loc12_.outer.zpp_inner = null;
                  _loc12_.outer = null;
               }
               _loc12_._isimmutable = null;
               _loc12_._validate = null;
               _loc12_._invalidate = null;
               _loc12_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc12_;
               _loc8_.wrap = null;
            }
            _loc8_.prev = _loc8_.next = null;
            _loc8_.next = ZPP_GeomVert.zpp_pool;
            ZPP_GeomVert.zpp_pool = _loc8_;
         }
         else
         {
            _loc6_.prev = _loc7_.prev;
            _loc7_.prev.next = _loc6_;
         }
         _loc8_ = _loc7_;
         if(_loc8_.wrap != null)
         {
            _loc8_.wrap.zpp_inner._inuse = false;
            _loc9_ = _loc8_.wrap;
            _loc10_ = _loc9_.zpp_inner;
            _loc9_.zpp_inner.outer = null;
            _loc9_.zpp_inner = null;
            _loc11_ = _loc9_;
            _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc11_;
            _loc12_ = _loc10_;
            if(_loc12_.outer != null)
            {
               _loc12_.outer.zpp_inner = null;
               _loc12_.outer = null;
            }
            _loc12_._isimmutable = null;
            _loc12_._validate = null;
            _loc12_._invalidate = null;
            _loc12_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc12_;
            _loc8_.wrap = null;
         }
         _loc8_.prev = _loc8_.next = null;
         _loc8_.next = ZPP_GeomVert.zpp_pool;
         ZPP_GeomVert.zpp_pool = _loc8_;
      }
   }
}

