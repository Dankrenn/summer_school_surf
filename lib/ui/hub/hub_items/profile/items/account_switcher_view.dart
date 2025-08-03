import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/items/widgets/account_item.dart';
import 'account_switcher_vm.dart';

class AccountSwitcherView extends StatelessWidget {
  const AccountSwitcherView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => AccountSwitcherViewModel(storageService: storageService),
      child: const _AccountSwitcherContent(),
    );
  }
}

class _AccountSwitcherContent extends StatelessWidget {
  const _AccountSwitcherContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.watch<AccountSwitcherViewModel>();

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDragHandle(theme),
          const SizedBox(height: 16),
          _buildHeader(theme),
          const SizedBox(height: 24),
          _buildAccountsList(model, theme),
          const SizedBox(height: 16),
          _buildAddAccountButton(context, model, theme),
        ],
      ),
    );
  }

  Widget _buildDragHandle(ThemeData theme) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: theme.dividerColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Text(
      'Выберите аккаунт',
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildAccountsList(AccountSwitcherViewModel model, ThemeData theme) {
    return Flexible(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: model.users.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          thickness: 1,
          color: theme.dividerColor.withOpacity(0.1),
        ),
        itemBuilder: (context, index) {
          final user = model.users[index];
          return AccountItem(
            user: user,
            isCurrent: model.currentUser?.id == user.id,
          );
        },
      ),
    );
  }

  Widget _buildAddAccountButton(
      BuildContext context,
      AccountSwitcherViewModel model,
      ThemeData theme,
      ) {
    return OutlinedButton(
      onPressed: () => model.navigateToRegistration(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: theme.colorScheme.primary,
        side: BorderSide(color: theme.colorScheme.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: const Text('Добавить новый аккаунт'),
    );
  }
}