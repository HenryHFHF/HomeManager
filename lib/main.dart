import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const HomeManagerApp()); }

const blue = Color(0xFF527A68);
const ink = Color(0xFF24352D);
const canvas = Color(0xFFF5F6F1);
const line = Color(0xFFE7EAE2);
const modules = <Module>[
  Module('home','🏠','Haushalt & Räume','Räume, Aufgaben, Wiederholungen und Erinnerungen',['Raum','Aufgabe','Wiederholung','Nächste Erinnerung','Zuständig','Notizen']),
  Module('supplies','🥫','Vorräte','Schränke, Kühlschrank, Gefrierfach, Mengen und MHD',['Produkt','Lagerort','Menge','Einheit','Mindestbestand','Haltbar bis']),
  Module('shopping','🛒','Einkauf','Einkaufslisten, Mengen, Geschäfte und Preise',['Produkt','Menge','Geschäft','Preis','Liste','Notizen']),
  Module('recipes','🍝','Rezepte','Eigene Rezepte, Zutaten und Zubereitung',['Rezeptname','Zutaten und Mengen','Zubereitung','Portionen','Foto-Link','Notizen']),
  Module('mealplan','🍽️','Menüplan','Wochenplan für Frühstück, Mittag- und Abendessen',['Gericht','Datum','Mahlzeit','Rezept','Portionen','Notizen']),
  Module('calendar','📆','Kalender','Gemeinsame und persönliche Termine',['Termin','Datum','Uhrzeit','Ort','Person','Notizen']),
  Module('health','🩺','Arzt & Vorsorge','Arzttermine, Zahnarzt, Impfungen und Vorsorge',['Termin / Untersuchung','Datum','Uhrzeit','Praxis / Arzt','Person','Notizen']),
  Module('birthdays','🎂','Geburtstage','Geburtstage, Kontakte und Erinnerungen',['Name','Geburtstag','Kontakt','Geschenkidee','Foto-Link','Notizen']),
  Module('garden','🏡','Haus & Garten','Gartenarbeiten, Pflege und Wartung',['Arbeit','Bereich','Fällig am','Wiederholung','Zuständig','Notizen']),
  Module('repairs','🔧','Handwerker & Reparaturen','Firmen, Termine, Reparaturen und Kosten',['Auftrag / Reparatur','Firma','Telefon','Termin','Kosten','Status / Notizen']),
  Module('waste','🗑️','Müllabfuhr','Restmüll, Bio, Papier, Gelbe Tonne und Sperrmüll',['Abfallart','Abholtermin','Erinnerung','Notizen']),
  Module('finance','💶','Finanzen & Rechnungen','Kosten, Rechnungen, Fälligkeiten und Zahlstatus',['Rechnung / Kostenart','Betrag','Fällig am','Bezahlt am','Zahlungsstatus','Notizen']),
  Module('inventory','📦','Inventar & Geräte','Geräte, Kaufdaten, Garantien und Wartungen',['Gerät','Hersteller / Modell','Kaufdatum','Garantie bis','Seriennummer','Wartung / Notizen']),
  Module('documents','📄','Dokumente','Rechnungen, Verträge, Versicherungen und Anleitungen',['Dokumentname','Kategorie','Ablageort / Link','Datum','Gültig bis','Notizen']),
  Module('vehicles','🚗','Fuhrpark','Fahrzeuge, Kennzeichen, HU und Inspektionen',['Fahrzeug','Kennzeichen','Kilometerstand','HU / TÜV bis','Versicherung','Notizen']),
  Module('bikes','🚲','Fahrräder','Fahrräder und E-Bikes mit Wartungsübersicht',['Fahrrad','Modell','Rahmennummer','Kaufdatum','Wartung bis','Notizen']),
  Module('pets','🐶','Tiere','Tierprofile, Tierarzt, Futter und Vorsorge',['Tier / Name','Tierart','Geburtsdatum','Tierarzt','Futter / Vorrat','Notizen']),
  Module('family','👨‍👩‍👧','Personen & Familie','Personen, Zuständigkeiten und gemeinsame Planung',['Name','Rolle','Kontakt','Zuständigkeiten','Geburtstag','Notizen']),
  Module('reminders','🔔','Erinnerungen','Zentrale Übersicht für persönliche Erinnerungen',['Erinnerung','Datum','Uhrzeit','Wiederholung','Person','Notizen']),
  Module('assistant','🤖','Haushaltsassistent','Übersicht über Aufgaben, Fälligkeiten und Bestände',['Vorschlag','Bereich','Fällig am','Status','Notizen']),
  Module('laundry','🧺','Wäsche & Kleidung','Waschen, Trocknen, Bügeln und Kleidungspflege',['Wäsche / Aufgabe','Programm / Pflegehinweis','Fällig am','Wiederholung','Zuständig','Notizen']),
  Module('cleaning','🧽','Reinigungsmittel & Haushaltsbedarf','Putzmittel und Verbrauchsartikel verwalten',['Produkt','Menge','Mindestbestand','Lagerort','Nachkaufen?','Notizen']),
  Module('food','🧊','Lebensmittel & Haltbarkeit','MHD, Reste, eingefrorene Lebensmittel',['Lebensmittel','Menge','Lagerort','Eingelagert am','Haltbar bis','Notizen']),
  Module('plants','🪴','Pflanzen & Balkon','Pflanzenverzeichnis, Gießen, Düngen und Umtopfen',['Pflanze','Standort','Gießrhythmus','Zuletzt gepflegt','Nächste Pflege','Hinweise']),
  Module('seasonal','🛠️','Saisonale Hausarbeiten','Frühjahrsputz und saisonale Vorbereitungen',['Aufgabe','Saison','Fällig am','Wiederholung','Zuständig','Notizen']),
  Module('safety','🔐','Sicherheit & Notfall','Notfallkontakte, wichtige Orte und Prüftermine',['Eintrag','Kategorie','Telefon / Kontakt','Prüfdatum','Ablageort','Notizen']),
  Module('events','🎉','Gäste & Feiern','Gästelisten, Einladungen, Menü und Vorbereitung',['Anlass','Datum','Gäste','Menü / Einkauf','Aufgaben','Notizen']),
  Module('contracts','📑','Verträge & Abonnements','Laufzeiten, Kosten und Kündigungsfristen',['Vertrag / Abo','Anbieter','Monatskosten','Laufzeit bis','Kündigungsfrist','Notizen']),
  Module('energy','⚡','Energie & Verbrauch','Zählerstände und Verbrauch von Strom, Wasser und Heizung',['Zähler / Energieart','Zählerstand','Einheit','Ablesedatum','Kosten','Notizen']),
];

class Module {
  final String id, emoji, title, description;
  final List<String> fields;
  const Module(this.id,this.emoji,this.title,this.description,this.fields);
}

class HomeManagerApp extends StatelessWidget {
  const HomeManagerApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title:'HomeManager', debugShowCheckedModeBanner:false,
    theme:ThemeData(useMaterial3:true,fontFamily:'Roboto',colorScheme:ColorScheme.fromSeed(seedColor:blue,brightness:Brightness.light),
      scaffoldBackgroundColor:canvas, appBarTheme:const AppBarTheme(backgroundColor:canvas,foregroundColor:ink,elevation:0,centerTitle:false),
      cardTheme:CardThemeData(color:Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20),side:const BorderSide(color:line))),
      inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:const Color(0xFFF8F9F5),border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:const BorderSide(color:blue,width:1.5))),
      navigationBarTheme:const NavigationBarThemeData(backgroundColor:Colors.white,indicatorColor:Color(0xFFE7F0E9),labelTextStyle:WidgetStatePropertyAll(TextStyle(fontWeight:FontWeight.w600,fontSize:12))),),
    home:const HomeShell());
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override State<HomeShell> createState()=>_HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  final Map<String,List<Map<String,dynamic>>> data={};
  bool loading=true; int tab=0;
  @override void initState(){super.initState();_load();}
  Future<void> _load() async {
    final prefs=await SharedPreferences.getInstance();
    final raw=prefs.getString('homemanager_data_v1');
    if(raw!=null){try{
      final decoded=jsonDecode(raw) as Map<String,dynamic>;
      for(final entry in decoded.entries){
        data[entry.key]=(entry.value as List).map((e)=>Map<String,dynamic>.from(e as Map)).toList();
      }
    }catch(_){}}
    if(mounted)setState(()=>loading=false);
  }
  Future<void> _save() async {
    final prefs=await SharedPreferences.getInstance();
    await prefs.setString('homemanager_data_v1',jsonEncode(data));
  }
  int get total=>data.values.fold(0,(n,list)=>n+list.length);
  int get open=>data.values.fold(0,(n,list)=>n+list.where((e)=>e['done']!=true).length);
  void _changed(){setState((){});_save();}
  void _open(Module module){
    Navigator.push(context,MaterialPageRoute(builder:(_)=>ModulePage(
      module:module,entries:data[module.id]??const [],
      onSave:(entry){
        final list=data.putIfAbsent(module.id,()=>[]);
        final index=list.indexWhere((e)=>e['id']==entry['id']);
        if(index<0){list.add(entry);}else{list[index]=entry;}
        _changed();
      },
      onDelete:(id){data[module.id]?.removeWhere((e)=>e['id']==id);_changed();},
    )));
  }
  @override Widget build(BuildContext context){
    if(loading)return const Scaffold(body:Center(child:CircularProgressIndicator()));
    final pages=[
      Dashboard(data:data,total:total,open:open,onOpen:_open),
      ModulesPage(data:data,onOpen:_open),
      AssistantPage(data:data,onOpen:_open),
    ];
    return Scaffold(body:SafeArea(child:pages[tab]),bottomNavigationBar:NavigationBar(height:72,elevation:8,shadowColor:Colors.black12,
      selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),
      destinations:const[
        NavigationDestination(icon:Icon(Icons.home_outlined),label:'Start'),
        NavigationDestination(icon:Icon(Icons.grid_view_outlined),label:'Bereiche'),
        NavigationDestination(icon:Icon(Icons.auto_awesome_outlined),label:'Assistent'),
      ]));
  }
}

class Dashboard extends StatelessWidget {
  final Map<String,List<Map<String,dynamic>>> data;
  final int total,open; final void Function(Module) onOpen;
  const Dashboard({super.key,required this.data,required this.total,required this.open,required this.onOpen});
  @override Widget build(BuildContext context){
    final date=DateTime.now().toString().substring(0,10);
    return CustomScrollView(slivers:[
      SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.fromLTRB(20,18,20,8),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Row(children:[Container(width:44,height:44,decoration:BoxDecoration(color:blue,borderRadius:BorderRadius.circular(14)),child:const Icon(Icons.home_rounded,color:Colors.white,size:26)),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('HomeManager',style:TextStyle(fontSize:25,fontWeight:FontWeight.w800,color:ink,letterSpacing:-.6)),Text('FAMILIEN- & HAUSHALTSPLANER',style:TextStyle(fontSize:9,fontWeight:FontWeight.w700,letterSpacing:1.2,color:Colors.blueGrey))])),IconButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Einstellungen kommen als eigener Bereich.'))),icon:const Icon(Icons.settings_outlined,color:ink))]),
          const SizedBox(height:8),Text('Dein Zuhause auf einen Blick · $date',style:TextStyle(color:Colors.blueGrey.shade600)),
          const SizedBox(height:16),
          Container(padding:const EdgeInsets.all(20),
            decoration:BoxDecoration(gradient:const LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[Color(0xFF426957),Color(0xFF779A7D)]),borderRadius:BorderRadius.circular(24)),
            child:const Row(children:[
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text('Schön, dass du da bist!',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),
                SizedBox(height:5),Text('Alles für dein Zuhause. An einem Ort.',style:TextStyle(color:Colors.white)),
              ])),Text('🏡',style:TextStyle(fontSize:42)),
            ])),
          const SizedBox(height:12),
          Row(children:[
            Expanded(child:_StatCard(label:'Einträge',value:'$total',icon:Icons.checklist,color:blue)),
            const SizedBox(width:10),
            Expanded(child:_StatCard(label:'Offen',value:'$open',icon:Icons.pending_actions,color:const Color(0xFFE49B46))),
          ]),
          const SizedBox(height:22),
          const Text('Meine Bereiche',style:TextStyle(fontSize:21,fontWeight:FontWeight.w800,color:ink,letterSpacing:-.3)),
          Text('Tippe auf einen Bereich, um Einträge zu verwalten.',style:TextStyle(color:Colors.blueGrey.shade600)),
        ]))),
      SliverPadding(padding:const EdgeInsets.fromLTRB(15,8,15,22),
        sliver:SliverGrid(delegate:SliverChildBuilderDelegate((context,index){
          final module=modules[index];final count=data[module.id]?.length??0;
          return InkWell(borderRadius:BorderRadius.circular(17),onTap:()=>onOpen(module),
            child:Ink(decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),
              border:Border.all(color:line)),
              child:Padding(padding:const EdgeInsets.all(12),child:Column(
                crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children:[Text(module.emoji,style:const TextStyle(fontSize:27)),
                  Text(module.title,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.bold,color:ink)),
                  Text('$count Einträge',style:TextStyle(fontSize:12,color:Colors.blueGrey.shade500))]))));
        },childCount:modules.length),
        gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,mainAxisSpacing:9,crossAxisSpacing:9,childAspectRatio:1.32))),
    ]);
  }
}
class _StatCard extends StatelessWidget {
  final String label,value;final IconData icon;final Color color;
  const _StatCard({required this.label,required this.value,required this.icon,required this.color});
  @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(13),
    decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:line)),
    child:Row(children:[CircleAvatar(backgroundColor:color.withOpacity(.12),child:Icon(icon,color:color)),
      const SizedBox(width:9),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(value,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:20,color:ink)),
        Text(label,style:TextStyle(fontSize:12,color:Colors.blueGrey.shade600)),
      ])]));
}

class ModulesPage extends StatefulWidget {
  final Map<String,List<Map<String,dynamic>>> data;final void Function(Module) onOpen;
  const ModulesPage({super.key,required this.data,required this.onOpen});
  @override State<ModulesPage> createState()=>_ModulesPageState();
}
class _ModulesPageState extends State<ModulesPage>{
  String query='';
  @override Widget build(BuildContext context){
    final list=modules.where((m)=>m.title.toLowerCase().contains(query.toLowerCase())).toList();
    return Column(children:[
      Padding(padding:const EdgeInsets.fromLTRB(18,18,18,10),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('Alle Bereiche',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:ink)),
        const SizedBox(height:12),TextField(decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Bereich suchen...'),onChanged:(v)=>setState(()=>query=v)),
      ])),
      Expanded(child:ListView.separated(padding:const EdgeInsets.all(15),itemCount:list.length,
        separatorBuilder:(_,__)=>const SizedBox(height:7),itemBuilder:(context,index){
          final m=list[index];final count=widget.data[m.id]?.length??0;
          return Card(color:Colors.white,elevation:0,child:ListTile(
            leading:Text(m.emoji,style:const TextStyle(fontSize:27)),
            title:Text(m.title,style:const TextStyle(fontWeight:FontWeight.bold)),
            subtitle:Text(m.description+' · '+count.toString()+' Einträge',maxLines:2,overflow:TextOverflow.ellipsis),
            trailing:const Icon(Icons.chevron_right),onTap:()=>widget.onOpen(m)));
        })),
    ]);
  }
}

class ModulePage extends StatefulWidget {
  final Module module;final List<Map<String,dynamic>> entries;
  final void Function(Map<String,dynamic>) onSave;final void Function(String) onDelete;
  const ModulePage({super.key,required this.module,required this.entries,required this.onSave,required this.onDelete});
  @override State<ModulePage> createState()=>_ModulePageState();
}
class _ModulePageState extends State<ModulePage>{
  String query='';
  @override Widget build(BuildContext context){
    final list=widget.entries.where((e)=>jsonEncode(e).toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(appBar:AppBar(title:Text(widget.module.emoji+' '+widget.module.title)),
      floatingActionButton:FloatingActionButton.extended(onPressed:()=>_edit(),icon:const Icon(Icons.add),label:const Text('Hinzufügen')),
      body:Column(children:[
        Padding(padding:const EdgeInsets.fromLTRB(16,8,16,10),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text(widget.module.description,style:TextStyle(color:Colors.blueGrey.shade700)),
          const SizedBox(height:10),TextField(decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Einträge durchsuchen...'),onChanged:(v)=>setState(()=>query=v)),
        ])),
        Expanded(child:list.isEmpty
          ?Center(child:Padding(padding:const EdgeInsets.all(25),child:Column(mainAxisSize:MainAxisSize.min,children:[
            Text(widget.module.emoji,style:const TextStyle(fontSize:42)),const SizedBox(height:10),
            const Text('Noch keine Einträge',style:TextStyle(fontWeight:FontWeight.bold,fontSize:18)),
            const Text('Über „Hinzufügen“ kannst du den ersten Eintrag anlegen.',textAlign:TextAlign.center),
          ])))
          :ListView.separated(padding:const EdgeInsets.fromLTRB(15,3,15,90),itemCount:list.length,
            separatorBuilder:(_,__)=>const SizedBox(height:7),itemBuilder:(context,index){
              final item=list[index];final values=Map<String,dynamic>.from(item['values']??{});final done=item['done']==true;
              final detail=values.entries.where((e)=>e.value.toString().trim().isNotEmpty).map((e)=>e.key+': '+e.value.toString()).join(' · ');
              return Card(color:Colors.white,elevation:0,child:ListTile(
                leading:Checkbox(value:done,onChanged:(v){final copy=Map<String,dynamic>.from(item);copy['done']=v==true;widget.onSave(copy);setState((){});}),
                title:Text(item['title']?.toString()??'Ohne Titel',style:TextStyle(fontWeight:FontWeight.bold,decoration:done?TextDecoration.lineThrough:null)),
                subtitle:Text(detail,maxLines:3,overflow:TextOverflow.ellipsis),isThreeLine:true,onTap:()=>_edit(existing:item),
                trailing:PopupMenuButton<String>(onSelected:(v){if(v=='edit')_edit(existing:item);if(v=='delete')_delete(item['id'].toString());},
                  itemBuilder:(_)=>const[PopupMenuItem(value:'edit',child:Text('Bearbeiten')),PopupMenuItem(value:'delete',child:Text('Löschen'))])));
            })),
      ]));
  }
  Future<void> _edit({Map<String,dynamic>? existing})async{
    final result=await showDialog<Map<String,dynamic>>(context:context,builder:(_)=>EntryDialog(module:widget.module,existing:existing));
    if(result!=null){widget.onSave(result);setState((){});}
  }
  Future<void> _delete(String id)async{
    final yes=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:const Text('Eintrag löschen?'),
      content:const Text('Dieser Eintrag wird dauerhaft entfernt.'),actions:[
        TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('Abbrechen')),
        FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('Löschen')),
      ]));
    if(yes==true){widget.onDelete(id);setState((){});}
  }
}

class EntryDialog extends StatefulWidget {
  final Module module;final Map<String,dynamic>? existing;
  const EntryDialog({super.key,required this.module,this.existing});
  @override State<EntryDialog> createState()=>_EntryDialogState();
}
class _EntryDialogState extends State<EntryDialog>{
  final Map<String,TextEditingController> controllers={};bool done=false;
  @override void initState(){
    super.initState();done=widget.existing?['done']==true;
    final values=Map<String,dynamic>.from(widget.existing?['values']??{});
    for(final field in widget.module.fields){controllers[field]=TextEditingController(text:values[field]?.toString()??'');}
    if(widget.module.id=='home'&&controllers['Raum']!.text.isEmpty)controllers['Raum']!.text='Wohnzimmer';
  }
  @override void dispose(){for(final c in controllers.values){c.dispose();}super.dispose();}
  @override Widget build(BuildContext context){
    final first=widget.module.fields.first;
    return AlertDialog(title:Text(widget.existing==null?'Eintrag hinzufügen':'Eintrag bearbeiten'),
      content:SizedBox(width:460,child:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
        ...widget.module.fields.map((field)=>Padding(padding:const EdgeInsets.only(bottom:10),
          child:TextField(controller:controllers[field],minLines:_multi(field)?2:1,maxLines:_multi(field)?4:1,
            decoration:InputDecoration(labelText:field,hintText:_hint(field))))),
        CheckboxListTile(contentPadding:EdgeInsets.zero,value:done,onChanged:(v)=>setState(()=>done=v==true),
          title:const Text('Erledigt / abgeschlossen'),controlAffinity:ListTileControlAffinity.leading),
      ]))),
      actions:[
        TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Abbrechen')),
        FilledButton.icon(onPressed:(){
          final title=controllers[first]!.text.trim();
          if(title.isEmpty){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(first+' bitte ausfüllen.')));return;}
          final id=widget.existing?['id']??DateTime.now().microsecondsSinceEpoch.toString();
          Navigator.pop(context,{'id':id,'title':title,'values':{for(final e in controllers.entries)e.key:e.value.text.trim()},
            'done':done,'updatedAt':DateTime.now().toIso8601String()});
        },icon:const Icon(Icons.save_outlined),label:const Text('Speichern')),
      ]);
  }
  bool _multi(String f){final s=f.toLowerCase();return s.contains('notiz')||s.contains('zubereitung')||s.contains('zutaten')||s.contains('hinweis')||s.contains('aufgaben');}
  String? _hint(String f){final s=f.toLowerCase();if(s.contains('datum')||s.contains('bis')||s.contains('fällig')||s.contains('termin'))return 'z. B. 31.12.2026';if(s.contains('preis')||s.contains('kosten')||s.contains('betrag'))return 'z. B. 24,90 €';if(s.contains('wiederholung')||s.contains('rhythmus'))return 'z. B. wöchentlich';return null;}
}

class AssistantPage extends StatelessWidget {
  final Map<String,List<Map<String,dynamic>>> data;final void Function(Module) onOpen;
  const AssistantPage({super.key,required this.data,required this.onOpen});
  @override Widget build(BuildContext context){
    final rows=<Widget>[];
    for(final m in modules){final list=data[m.id]??[];if(list.isNotEmpty){
      final count=list.where((e)=>e['done']!=true).length;
      rows.add(ListTile(leading:Text(m.emoji,style:const TextStyle(fontSize:24)),title:Text(m.title),
        subtitle:Text(count.toString()+' offene von '+list.length.toString()+' Einträgen'),
        trailing:const Icon(Icons.chevron_right),onTap:()=>onOpen(m)));
    }}
    return CustomScrollView(slivers:[
      const SliverToBoxAdapter(child:Padding(padding:EdgeInsets.fromLTRB(20,22,20,12),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text('Haushaltsassistent',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold,color:ink)),
          SizedBox(height:6),Text('Lokale Übersicht deiner gespeicherten Bereiche. Keine externen KI-Dienste.'),
        ]))),
      const SliverToBoxAdapter(child:Padding(padding:EdgeInsets.symmetric(horizontal:16),
        child:Card(color:Color(0xFFEAF4FC),elevation:0,child:Padding(padding:EdgeInsets.all(16),
          child:Row(children:[Icon(Icons.lightbulb_outline,color:blue,size:30),SizedBox(width:12),
            Expanded(child:Text('Trage Aufgaben und Fälligkeiten in den passenden Bereichen ein. So entsteht hier deine zentrale Übersicht.'))]))))),
      if(rows.isEmpty)const SliverFillRemaining(child:Center(child:Text('Noch keine Einträge vorhanden.')))
      else SliverPadding(padding:const EdgeInsets.all(12),sliver:SliverList(delegate:SliverChildListDelegate(rows))),
    ]);
  }
}
