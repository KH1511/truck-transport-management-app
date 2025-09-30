import '/flutter_flow/chat/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/pages/chat/chat_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'messagespage_model.dart';
export 'messagespage_model.dart';

class MessagespageWidget extends StatefulWidget {
  const MessagespageWidget({super.key});

  static String routeName = 'messagespage';
  static String routePath = '/messagespage';

  @override
  State<MessagespageWidget> createState() => _MessagespageWidgetState();
}

class _MessagespageWidgetState extends State<MessagespageWidget> {
  late MessagespageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MessagespageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'messagespage'});
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            logFirebaseEvent('MESSAGESPAGE_PAGE_Icon_m79msxbj_ON_TAP');
            logFirebaseEvent('Icon_navigate_back');
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_outlined,
            color: Colors.black,
            size: 24.0,
          ),
        ),
        title: Text(
          FFLocalizations.of(context).getText(
            'jrsyayur' /*  les messages */,
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                color: Colors.black,
                fontSize: 18.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
        ),
        actions: [],
        centerTitle: true,
        elevation: 4.0,
      ),
      body: SafeArea(
        top: true,
        child: StreamBuilder<List<ChatsRecord>>(
          stream: queryChatsRecord(
            queryBuilder: (chatsRecord) => chatsRecord
                .where(
                  'users',
                  arrayContains: currentUserReference,
                )
                .orderBy('last_message_time', descending: true),
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: SizedBox(
                  width: 50.0,
                  height: 50.0,
                  child: SpinKitPulse(
                    color: FlutterFlowTheme.of(context).primary,
                    size: 50.0,
                  ),
                ),
              );
            }
            List<ChatsRecord> listViewChatsRecordList = snapshot.data!;

            return ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.vertical,
              itemCount: listViewChatsRecordList.length,
              itemBuilder: (context, listViewIndex) {
                final listViewChatsRecord =
                    listViewChatsRecordList[listViewIndex];
                return StreamBuilder<FFChatInfo>(
                  stream: FFChatManager.instance
                      .getChatInfo(chatRecord: listViewChatsRecord),
                  builder: (context, snapshot) {
                    final chatInfo =
                        snapshot.data ?? FFChatInfo(listViewChatsRecord);
                    return FFChatPreview(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatWidget(
                            chatUser: chatInfo.otherUsers.length == 1
                                ? chatInfo.otherUsersList.first
                                : null,
                            chatRef: chatInfo.chatRecord.reference,
                          ),
                        ),
                      ),
                      lastChatText: chatInfo.chatPreviewMessage(),
                      lastChatTime: listViewChatsRecord.lastMessageTime,
                      seen: listViewChatsRecord.lastMessageSeenBy
                          .contains(currentUserReference),
                      title: chatInfo.chatPreviewTitle(),
                      userProfilePic: chatInfo.chatPreviewPic(),
                      color: Color(0xFFEEF0F5),
                      unreadColor: Colors.blue,
                      titleTextStyle: GoogleFonts.dmSans(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                      ),
                      dateTextStyle: GoogleFonts.dmSans(
                        color: Color(0x73000000),
                        fontWeight: FontWeight.normal,
                        fontSize: 14.0,
                      ),
                      previewTextStyle: GoogleFonts.dmSans(
                        color: Color(0x73000000),
                        fontWeight: FontWeight.normal,
                        fontSize: 14.0,
                      ),
                      contentPadding: EdgeInsets.all(3.0),
                      borderRadius: BorderRadius.circular(0.0),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
