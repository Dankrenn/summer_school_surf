import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/domain/user/user.dart';
import '../account_switcher_vm.dart';

class AccountItem extends StatelessWidget {
  final User user;
  final bool isCurrent;

  const AccountItem({
    super.key,
    required this.user,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.read<AccountSwitcherViewModel>();

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
        child: Icon(Icons.person, color: theme.colorScheme.primary),
      ),
      title: Text(user.name, style: theme.textTheme.bodyLarge),
      trailing: isCurrent
          ? Icon(Icons.check, color: theme.colorScheme.primary)
          : null,
      onTap: () => model.switchAccount(context, user),
    );
  }
}