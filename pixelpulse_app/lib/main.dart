import 'package:material_ui/material_ui.dart';

void main() => runApp(const PixelPulse());

class C {
  static const ink=Color(0xFF202024);
  static const bg=Color(0xFFF8F6F3);
  static const lilac=Color(0xFFE8D6FF);
  static const mint=Color(0xFFC9F3E3);
  static const peach=Color(0xFFFFD9CD);
  static const yellow=Color(0xFFFFE9AE);
  static const blue=Color(0xFFD1EBFD);
}
class PixelPulse extends StatelessWidget {
  const PixelPulse({super.key});
  @override
  Widget build(BuildContext context)=>MaterialApp(
    debugShowCheckedModeBanner:false,
    title:'PixelPulse',
    theme:ThemeData(useMaterial3:true,scaffoldBackgroundColor:C.bg,
      colorScheme:ColorScheme.fromSeed(seedColor:C.lilac)),
    home:const CapsulePreview(),
  );
}
class CapsulePreview extends StatefulWidget {
  const CapsulePreview({super.key});
  @override
  State<CapsulePreview> createState()=>_CapsulePreviewState();
}
class _CapsulePreviewState extends State<CapsulePreview> {
  bool expanded=false, smooth=true, previewEnabled=true;
  int event=0, chosenColor=0;
  double capsuleWidth=0.55;
  final colors=const [C.lilac,C.mint,C.peach,C.blue,C.yellow];
  IconData get currentIcon=>[Icons.music_note_rounded,
    Icons.battery_charging_full_rounded,Icons.timer_rounded][event];
  String get eventTitle=>['Now playing','Charging up','Focus timer'][event];
  String get eventDescription=>['No media connected','Demo · 82%',
    'Demo · 24:59'][event];

  @override
  Widget build(BuildContext context)=>Scaffold(
    body:SafeArea(child:Center(child:ConstrainedBox(
      constraints:const BoxConstraints(maxWidth:620),
      child:Column(children:[
        Expanded(child:ListView(
          padding:const EdgeInsets.fromLTRB(22,20,22,26),
          children:[
            Row(children:[
              framed(const Icon(Icons.graphic_eq_rounded,size:24),
                C.lilac,pad:8,radius:12),
              const SizedBox(width:10),
              const Text('pixelpulse.',style:TextStyle(
                fontSize:22,fontWeight:FontWeight.w900,letterSpacing:-1)),
              const Spacer(),
              tag('BETA ✦',C.yellow),
            ]),
            const SizedBox(height:26),
            const Text('Your phone,\nwith personality.',
              style:TextStyle(fontSize:34,fontWeight:FontWeight.w900,
                letterSpacing:-1.3,height:1.08)),
            const SizedBox(height:9),
            const Text('Make every little moment pop.',
              style:TextStyle(fontSize:14,color:Color(0xFF67636A))),
            const SizedBox(height:23),
            hero(),
            const SizedBox(height:14),
            Row(children:[
              const Icon(Icons.touch_app_outlined,size:16),
              const SizedBox(width:6),
              const Expanded(child:Text('Tap the island to see the magic.',
                style:TextStyle(fontSize:12,fontWeight:FontWeight.w700))),
              tag(previewEnabled?'LIVE PREVIEW':'PAUSED',
                previewEnabled?C.mint:C.peach),
            ]),
            const SizedBox(height:27),
            heading('Try an event','01'),
            const SizedBox(height:13),
            Row(children:[
              eventButton(0,'Music',Icons.music_note_rounded,C.lilac),
              const SizedBox(width:10),
              eventButton(1,'Charge',Icons.battery_charging_full_rounded,C.mint),
              const SizedBox(width:10),
              eventButton(2,'Timer',Icons.timer_rounded,C.yellow),
            ]),
            const SizedBox(height:28),
            heading('Make it yours','02'),
            const SizedBox(height:13),
            customize(),
            const SizedBox(height:14),
            settings(),
            const SizedBox(height:25),
            const Center(child:Text('DESIGNED TO FEEL DIFFERENT  ✳',
              style:TextStyle(fontSize:10,letterSpacing:1.5,
                color:Color(0xFF8B8591),fontWeight:FontWeight.w900))),
          ],
        )),
        Container(
          padding:const EdgeInsets.symmetric(horizontal:24,vertical:15),
          decoration:const BoxDecoration(color:Colors.white,
            border:Border(top:BorderSide(color:C.ink,width:1.5))),
          child:const Row(children:[
            Icon(Icons.dashboard_rounded,size:22),
            SizedBox(width:9),
            Text('STUDIO',style:TextStyle(fontWeight:FontWeight.w900)),
            Spacer(),
            Text('PIXELPULSE / 01',style:TextStyle(fontSize:10,
              fontWeight:FontWeight.w800,letterSpacing:1)),
            SizedBox(width:8),
            Icon(Icons.auto_awesome_rounded,size:19),
          ]),
        ),
      ]),
    ))),
  );

  Widget framed(Widget child,Color color,{double pad=12,double radius=20,
      bool shadow=false})=>Container(
    padding:EdgeInsets.all(pad),
    decoration:BoxDecoration(
      color:color,border:Border.all(color:C.ink,width:1.6),
      borderRadius:BorderRadius.circular(radius),
      boxShadow:shadow?const [BoxShadow(color:C.ink,offset:Offset(4,5))]:null),
    child:child,
  );

  Widget tag(String label,Color color)=>Container(
    padding:const EdgeInsets.symmetric(horizontal:10,vertical:7),
    decoration:BoxDecoration(color:color,
      border:Border.all(color:C.ink,width:1.3),
      borderRadius:BorderRadius.circular(30)),
    child:Text(label,style:const TextStyle(fontSize:9,
      fontWeight:FontWeight.w900,letterSpacing:.5)),
  );

  Widget heading(String title,String number)=>Row(children:[
    Text(title,style:const TextStyle(fontSize:20,
      fontWeight:FontWeight.w900,letterSpacing:-.5)),
    const Spacer(),
    Text(number,style:const TextStyle(fontSize:13,
      fontWeight:FontWeight.w900,color:Color(0xFF99929F))),
  ]);

  Widget hero()=>Container(
    height:276,
    decoration:BoxDecoration(color:colors[chosenColor],
      borderRadius:BorderRadius.circular(27),
      border:Border.all(color:C.ink,width:2),
      boxShadow:const [BoxShadow(color:C.ink,offset:Offset(5,6))]),
    child:Stack(children:[
      const Positioned(top:18,left:20,child:Text('THE ISLAND',
        style:TextStyle(fontSize:12,fontWeight:FontWeight.w900,
          letterSpacing:1.3))),
      const Positioned(top:18,right:20,
        child:Icon(Icons.auto_awesome_rounded,size:22)),
      Center(child:Container(
        height:218,width:223,
        clipBehavior:Clip.antiAlias,
        decoration:BoxDecoration(
          color:Colors.white,borderRadius:BorderRadius.circular(29),
          border:Border.all(color:C.ink,width:3),
          boxShadow:const [BoxShadow(color:C.ink,offset:Offset(5,5))]),
        child:Column(children:[
          const SizedBox(height:9),
          const Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
            Text('9:41',style:TextStyle(fontSize:9,fontWeight:FontWeight.w900)),
            SizedBox(width:60),
            Icon(Icons.signal_cellular_alt,size:12),
            Icon(Icons.battery_full_rounded,size:12),
          ]),
          const SizedBox(height:5),
          Semantics(
            button:true,
            label:expanded?'Collapse capsule':'Expand capsule',
            child:GestureDetector(
              onTap:previewEnabled?()=>setState(()=>expanded=!expanded):null,
              child:AnimatedContainer(
                duration:smooth&&!MediaQuery.disableAnimationsOf(context)
                  ?const Duration(milliseconds:320):Duration.zero,
                curve:Curves.easeOutCubic,
                width:expanded?194:78+capsuleWidth*75,
                height:expanded?91:30,
                padding:const EdgeInsets.all(9),
                decoration:BoxDecoration(color:C.ink,
                  borderRadius:BorderRadius.circular(expanded?23:30)),
                child:expanded?Row(children:[
                  Container(height:55,width:46,
                    decoration:BoxDecoration(color:colors[chosenColor],
                      borderRadius:BorderRadius.circular(13)),
                    child:Icon(currentIcon,size:25)),
                  const SizedBox(width:9),
                  Expanded(child:Column(
                    mainAxisAlignment:MainAxisAlignment.center,
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[
                      Text(eventTitle,maxLines:1,
                        style:const TextStyle(color:Colors.white,
                          fontWeight:FontWeight.w900,fontSize:11)),
                      const SizedBox(height:4),
                      Text(eventDescription,maxLines:2,
                        style:const TextStyle(color:Color(0xFFD4CED7),
                          fontSize:9)),
                      const SizedBox(height:8),
                      Container(height:4,decoration:BoxDecoration(
                        color:colors[chosenColor],
                        borderRadius:BorderRadius.circular(5))),
                    ],
                  )),
                ]):Row(mainAxisAlignment:MainAxisAlignment.center,children:[
                  Icon(currentIcon,size:16,color:colors[chosenColor]),
                  const SizedBox(width:10),
                  Container(height:7,width:7,decoration:
                    const BoxDecoration(color:Colors.white,
                      shape:BoxShape.circle)),
                ]),
              ),
            ),
          ),
          const Spacer(),
          const Icon(Icons.waves_rounded,size:38,
            color:Color(0xFFB5A4C9)),
          const SizedBox(height:4),
          const Text('Good vibes only.',style:TextStyle(
            fontSize:13,fontWeight:FontWeight.w900)),
          const SizedBox(height:3),
          const Text('Your moments, beautifully alive.',
            style:TextStyle(fontSize:8.5,color:Color(0xFF79747E))),
          const SizedBox(height:12),
          Container(height:3,width:62,decoration:BoxDecoration(
            color:C.ink,borderRadius:BorderRadius.circular(4))),
          const SizedBox(height:8),
        ]),
      )),
      const Positioned(left:16,bottom:16,
        child:Icon(Icons.star_rounded,size:27)),
      const Positioned(right:17,bottom:14,
        child:Text('✳',style:TextStyle(fontSize:30))),
    ]),
  );

  Widget eventButton(int index,String title,IconData icon,Color color)=>
    Expanded(child:GestureDetector(
      onTap:()=>setState((){event=index;expanded=true;}),
      child:AnimatedContainer(
        duration:const Duration(milliseconds:180),
        padding:const EdgeInsets.symmetric(vertical:16),
        decoration:BoxDecoration(
          color:event==index?color:Colors.white,
          border:Border.all(color:C.ink,width:event==index?2:1.4),
          borderRadius:BorderRadius.circular(19),
          boxShadow:event==index?const [BoxShadow(
            color:C.ink,offset:Offset(3,4))]:null),
        child:Column(children:[
          Icon(icon,size:24),
          const SizedBox(height:8),
          Text(title,style:const TextStyle(fontSize:12,
            fontWeight:FontWeight.w800)),
        ]),
      ),
    ));

  Widget customize()=>framed(Column(
    crossAxisAlignment:CrossAxisAlignment.start,
    children:[
      const Row(children:[
        Icon(Icons.palette_outlined,size:23),
        SizedBox(width:9),
        Text('Choose your vibe',style:TextStyle(
          fontSize:16,fontWeight:FontWeight.w900)),
      ]),
      const SizedBox(height:19),
      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
        children:List.generate(colors.length,(index)=>GestureDetector(
          onTap:()=>setState(()=>chosenColor=index),
          child:AnimatedContainer(
            duration:const Duration(milliseconds:170),
            height:chosenColor==index?47:42,
            width:chosenColor==index?47:42,
            decoration:BoxDecoration(
              color:colors[index],shape:BoxShape.circle,
              border:Border.all(color:C.ink,
                width:chosenColor==index?2.8:1.4)),
            child:chosenColor==index?const Icon(Icons.check_rounded,
              size:20):null,
          ),
        )),
      ),
      const SizedBox(height:24),
      Row(children:[
        const Text('Capsule size',style:TextStyle(fontSize:13,
          fontWeight:FontWeight.w800)),
        const Spacer(),
        Text((capsuleWidth*100).round().toString()+'%',
          style:const TextStyle(fontSize:12,fontWeight:FontWeight.w900)),
      ]),
      SliderTheme(data:SliderTheme.of(context).copyWith(
        activeTrackColor:C.ink,inactiveTrackColor:const Color(0xFFEAE7EC),
        thumbColor:C.ink),
        child:Slider(value:capsuleWidth,min:.2,max:1,
          onChanged:(value)=>setState(()=>capsuleWidth=value))),
    ],
  ),Colors.white,pad:20,radius:23,shadow:true);

  Widget settings()=>framed(Column(children:[
    SwitchListTile(
      contentPadding:EdgeInsets.zero,
      title:const Text('Smooth animations',
        style:TextStyle(fontSize:14,fontWeight:FontWeight.w800)),
      subtitle:const Text('Bouncy, happy little transitions',
        style:TextStyle(fontSize:11)),
      value:smooth,
      onChanged:(value)=>setState(()=>smooth=value),
    ),
    const Divider(height:1),
    SwitchListTile(
      contentPadding:EdgeInsets.zero,
      title:const Text('Interactive preview',
        style:TextStyle(fontSize:14,fontWeight:FontWeight.w800)),
      subtitle:const Text('Tap to expand the capsule',
        style:TextStyle(fontSize:11)),
      value:previewEnabled,
      onChanged:(value)=>setState(()=>previewEnabled=value),
    ),
  ]),C.blue,pad:16,radius:23);
}
