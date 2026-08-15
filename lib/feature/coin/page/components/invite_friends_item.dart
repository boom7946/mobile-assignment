import 'package:flutter/material.dart';
import 'package:mobile_assignment/core/components/card_list.dart';
import 'package:share_plus/share_plus.dart';

class InviteFriendsItem extends StatelessWidget {
  const InviteFriendsItem({super.key});

  static const String _shareUrl = 'https://www.7solutions.co.th/jobs';

  Future<void> _share() async {
    await SharePlus.instance.share(ShareParams(text: _shareUrl));
  }

  @override
  Widget build(BuildContext context) {
    return CardList(
      onTap: _share,
      bgColor: const Color(0xFFEEE8F6),
      icon: SizedBox(
        width: 48,
        child: Icon(Icons.group_add, color: Color(0xFF5E17EB)),
      ),
      title: const Text(
        'Invite Friends',
        style: TextStyle(
          fontSize: 16,
          color: Color(0xFF5E17EB),
          fontWeight: FontWeight.w600,
        ),
      ),
      description: const Text(
        'Get bonus coins for each friend!',
        style: TextStyle(fontSize: 12, color: Color(0xFF7E57C2)),
      ),
    );
  }
}
