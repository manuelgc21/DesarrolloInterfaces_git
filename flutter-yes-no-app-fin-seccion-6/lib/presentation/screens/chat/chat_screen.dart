import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';

import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
                'https://image.europafm.com/clipping/cmsimages02/2024/06/28/AD6F0F35-6379-4BE2-A2DC-165C9E14CD84/santiago-segura_104.jpg?crop=1080,1080,x428,y0&width=1200&height=1200&optimize=low&format=webply'),
          ),
        ),
        title: const Text('Mi amor ♥️'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}


class _ChatView extends StatelessWidget {                             
  @override                                                           
  Widget build(BuildContext context) {                                
    final chatProvider = context.watch<ChatProvider>();               
                                                                      
                                                                      
    return SafeArea(                                                  
        child: Padding(                                                 
          padding: const EdgeInsets.symmetric(horizontal: 10),          
          child: Column(    
            //crossAxisAlignment: CrossAxisAlignment.stretch,                                            
            children: [                                                 
              Expanded(                                                 
                  child: ListView.builder(                              
                    controller: chatProvider.chatScrollController,      
                      itemCount: chatProvider.messageList.length,       
                      itemBuilder: (context, index) {                   
                        final message = chatProvider.messageList[index];
                                                                        
                        return (message.fromWho == FromWho.hers)        
                            ? HerMessageBubble( message: message )      
                            : MyMessageBubble( message: message );      
                      })),                                              
                                                                        
                                                                        
              /// Caja de texto de mensajes                             
              MessageFieldBox(                                          
                // onValue: (value) => chatProvider.sendMessage(value), 
                onValue: chatProvider.sendMessage,                      
              ),                                                        
            ],                                                          
          ),                                                            
        ),                                                              
    );                                                                
  }
}