class Message
{
  static const String collectionName = 'message';
String? message;
Message({ this.message});

Message.fromFirestore (Map <String ,dynamic>? data):this(
  message :data ?['message'] as String,
);
Map<String ,dynamic> toFirestore (){
return {
  'message' : message
};
}



}