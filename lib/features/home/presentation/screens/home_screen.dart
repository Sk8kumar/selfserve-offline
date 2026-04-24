import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum _SiteSection { dashboard, transactions, settlements, support }

class _HomeScreenState extends State<HomeScreen> {
  final List<_TransactionRecord> _allTransactions = <_TransactionRecord>[
    _TransactionRecord(
      id: 'TXN-12031',
      customer: 'Anita Sharma',
      method: 'UPI',
      status: 'Success',
      amount: 1250,
      createdAt: DateTime(2026, 4, 24, 9, 15),
      settlementDue: DateTime(2026, 4, 25, 10, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12030',
      customer: 'Rohan Mehta',
      method: 'Card',
      status: 'Pending',
      amount: 8499,
      createdAt: DateTime(2026, 4, 24, 8, 45),
      settlementDue: DateTime(2026, 4, 25, 10, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12029',
      customer: 'Neha Iyer',
      method: 'Netbanking',
      status: 'Failed',
      amount: 4200,
      createdAt: DateTime(2026, 4, 23, 18, 22),
      settlementDue: DateTime(2026, 4, 24, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12028',
      customer: 'Vikram Singh',
      method: 'UPI',
      status: 'Success',
      amount: 299,
      createdAt: DateTime(2026, 4, 23, 15, 8),
      settlementDue: DateTime(2026, 4, 24, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12027',
      customer: 'Priya Das',
      method: 'Wallet',
      status: 'Success',
      amount: 1999,
      createdAt: DateTime(2026, 4, 23, 11, 52),
      settlementDue: DateTime(2026, 4, 24, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12026',
      customer: 'Mohit Rao',
      method: 'Card',
      status: 'Refunded',
      amount: 1599,
      createdAt: DateTime(2026, 4, 22, 17, 40),
      settlementDue: DateTime(2026, 4, 23, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12025',
      customer: 'Aarav Gupta',
      method: 'UPI',
      status: 'Success',
      amount: 679,
      createdAt: DateTime(2026, 4, 22, 13, 30),
      settlementDue: DateTime(2026, 4, 23, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12024',
      customer: 'Sneha Kapoor',
      method: 'Card',
      status: 'Pending',
      amount: 9999,
      createdAt: DateTime(2026, 4, 22, 10, 15),
      settlementDue: DateTime(2026, 4, 23, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12023',
      customer: 'Karthik Nair',
      method: 'Netbanking',
      status: 'Success',
      amount: 5600,
      createdAt: DateTime(2026, 4, 21, 19, 5),
      settlementDue: DateTime(2026, 4, 22, 18, 0),
    ),
    _TransactionRecord(
      id: 'TXN-12022',
      customer: 'Maya Verma',
      method: 'Wallet',
      status: 'Success',
      amount: 750,
      createdAt: DateTime(2026, 4, 21, 16, 9),
      settlementDue: DateTime(2026, 4, 22, 18, 0),
    ),
  ];

  _SiteSection _activeSection = _SiteSection.dashboard;
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _methodFilter = 'All';
  int _sortColumnIndex = 1;
  bool _sortAscending = false;

  List<_TransactionRecord> get _filteredTransactions {
    final String normalizedQuery = _searchQuery.trim().toLowerCase();
    final Iterable<_TransactionRecord> filtered = _allTransactions.where(
      (_TransactionRecord record) {
        final bool matchesSearch = normalizedQuery.isEmpty ||
            record.id.toLowerCase().contains(normalizedQuery) ||
            record.customer.toLowerCase().contains(normalizedQuery) ||
            record.method.toLowerCase().contains(normalizedQuery);
        final bool matchesStatus =
            _statusFilter == 'All' || record.status == _statusFilter;
        final bool matchesMethod =
            _methodFilter == 'All' || record.method == _methodFilter;
        return matchesSearch && matchesStatus && matchesMethod;
      },
    );

    final List<_TransactionRecord> sorted = filtered.toList()
      ..sort((_TransactionRecord a, _TransactionRecord b) {
        int comparison;
        switch (_sortColumnIndex) {
          case 0:
            comparison = a.id.compareTo(b.id);
            break;
          case 1:
            comparison = a.createdAt.compareTo(b.createdAt);
            break;
          case 2:
            comparison = a.customer.compareTo(b.customer);
            break;
          case 3:
            comparison = a.method.compareTo(b.method);
            break;
          case 4:
            comparison = a.status.compareTo(b.status);
            break;
          case 5:
            comparison = a.amount.compareTo(b.amount);
            break;
          case 6:
            comparison = a.settlementDue.compareTo(b.settlementDue);
            break;
          default:
            comparison = 0;
        }

        return _sortAscending ? comparison : -comparison;
      });

    return sorted;
  }

  double get _totalTransactionValue {
    return _filteredTransactions.fold<double>(
      0,
      (double sum, _TransactionRecord record) => sum + record.amount,
    );
  }

  int get _successfulTransactions {
    return _filteredTransactions
        .where((_TransactionRecord record) => record.status == 'Success')
        .length;
  }

  int get _pendingTransactions {
    return _filteredTransactions
        .where((_TransactionRecord record) => record.status == 'Pending')
        .length;
  }

  DateTime get _nextSettlementDate {
    final List<_TransactionRecord> withFutureSettlement = _allTransactions
        .where(
          (_TransactionRecord record) =>
              record.settlementDue.isAfter(DateTime.now().subtract(const Duration(days: 1))),
        )
        .toList()
      ..sort(
        (_TransactionRecord a, _TransactionRecord b) =>
            a.settlementDue.compareTo(b.settlementDue),
      );

    return withFutureSettlement.isNotEmpty
        ? withFutureSettlement.first.settlementDue
        : DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    final bool useRail = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PineOne Merchant Console'),
      ),
      drawer: useRail
          ? null
          : Drawer(
              child: SafeArea(
                child: _NavigationList(
                  selected: _activeSection,
                  onSelect: (_SiteSection section) {
                    setState(() => _activeSection = section);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
      body: Row(
        children: <Widget>[
          if (useRail)
            NavigationRail(
              selectedIndex: _activeSection.index,
              onDestinationSelected: (int index) {
                setState(() => _activeSection = _SiteSection.values[index]);
              },
              labelType: NavigationRailLabelType.all,
              destinations: const <NavigationRailDestination>[
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard_rounded),
                  label: Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.receipt_long_outlined),
                  selectedIcon: Icon(Icons.receipt_long),
                  label: Text('Transactions'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                  label: Text('Settlements'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.support_agent_outlined),
                  selectedIcon: Icon(Icons.support_agent_rounded),
                  label: Text('Help & Support'),
                ),
              ],
            ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _buildSectionContent(context),
            ),
          ),
        ],
      ),
      bottomNavigationBar: useRail
          ? null
          : NavigationBar(
              selectedIndex: _activeSection.index,
              onDestinationSelected: (int index) {
                setState(() => _activeSection = _SiteSection.values[index]);
              },
              destinations: const <Widget>[
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard_rounded),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt_long_outlined),
                  selectedIcon: Icon(Icons.receipt_long),
                  label: 'Transactions',
                ),
                NavigationDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                  label: 'Settlements',
                ),
                NavigationDestination(
                  icon: Icon(Icons.support_agent_outlined),
                  selectedIcon: Icon(Icons.support_agent_rounded),
                  label: 'Support',
                ),
              ],
            ),
    );
  }

  Widget _buildSectionContent(BuildContext context) {
    switch (_activeSection) {
      case _SiteSection.dashboard:
        return _DashboardSection(
          totalValue: _totalTransactionValue,
          transactionCount: _filteredTransactions.length,
          pendingTransactions: _pendingTransactions,
          nextSettlementDate: _nextSettlementDate,
          nextSettlementAmount: _filteredTransactions
              .where((_TransactionRecord record) => record.status == 'Success')
              .fold<double>(0, (double sum, _TransactionRecord record) => sum + record.amount),
          filters: _buildFiltersCard(),
          table: _buildTransactionsTable(context, _filteredTransactions.take(6).toList()),
        );
      case _SiteSection.transactions:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Transactions', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            _buildStatsGrid(),
            const SizedBox(height: 16),
            _buildFiltersCard(),
            const SizedBox(height: 16),
            Expanded(child: _buildTransactionsTable(context, _filteredTransactions)),
          ],
        );
      case _SiteSection.settlements:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Settlements', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            _buildSettlementCard(),
            const SizedBox(height: 16),
            Expanded(child: _buildTransactionsTable(context, _filteredTransactions)),
          ],
        );
      case _SiteSection.support:
        return ListView(
          children: const <Widget>[
            Card(
              child: ListTile(
                leading: Icon(Icons.help_center_outlined),
                title: Text('Help Center'),
                subtitle: Text('Browse onboarding guides, payment troubleshooting, and FAQs.'),
              ),
            ),
            SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.chat_outlined),
                title: Text('Contact Support'),
                subtitle: Text('Raise a ticket or chat with support for urgent settlement issues.'),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildStatsGrid() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: <Widget>[
        _StatCard(
          title: 'Total Transactions',
          value: '${_filteredTransactions.length}',
          icon: Icons.receipt_long_rounded,
        ),
        _StatCard(
          title: 'Transaction Value',
          value: _formatCurrency(_totalTransactionValue),
          icon: Icons.currency_rupee_rounded,
        ),
        _StatCard(
          title: 'Successful',
          value: '$_successfulTransactions',
          icon: Icons.check_circle_outline_rounded,
        ),
        _StatCard(
          title: 'Pending',
          value: '$_pendingTransactions',
          icon: Icons.hourglass_top_rounded,
        ),
      ],
    );
  }

  Widget _buildSettlementCard() {
    final List<_TransactionRecord> dueSoon = _allTransactions
        .where((_TransactionRecord record) => record.status == 'Success')
        .toList()
      ..sort(
        (_TransactionRecord a, _TransactionRecord b) =>
            a.settlementDue.compareTo(b.settlementDue),
      );

    final double dueAmount = dueSoon.take(5).fold<double>(
          0,
          (double sum, _TransactionRecord record) => sum + record.amount,
        );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Next settlement due', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              _formatDateTime(_nextSettlementDate),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Expected amount: ${_formatCurrency(dueAmount)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            SizedBox(
              width: 280,
              child: TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: 'Search transactions',
                  hintText: 'Search by ID, customer, or method',
                ),
                onChanged: (String value) {
                  setState(() => _searchQuery = value);
                },
              ),
            ),
            SizedBox(
              width: 180,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Status'),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _statusFilter,
                    isExpanded: true,
                    items: const <String>[
                      'All',
                      'Success',
                      'Pending',
                      'Failed',
                      'Refunded',
                    ].map(
                      (String status) => DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      ),
                    ).toList(),
                    onChanged: (String? value) {
                      if (value != null) {
                        setState(() => _statusFilter = value);
                      }
                    },
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 180,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Method'),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _methodFilter,
                    isExpanded: true,
                    items: const <String>[
                      'All',
                      'UPI',
                      'Card',
                      'Netbanking',
                      'Wallet',
                    ].map(
                      (String method) => DropdownMenuItem<String>(
                        value: method,
                        child: Text(method),
                      ),
                    ).toList(),
                    onChanged: (String? value) {
                      if (value != null) {
                        setState(() => _methodFilter = value);
                      }
                    },
                  ),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _searchQuery = '';
                  _statusFilter = 'All';
                  _methodFilter = 'All';
                });
              },
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionsTable(BuildContext context, List<_TransactionRecord> rows) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: <Widget>[
          ListTile(
            title: const Text('Recent transactions'),
            subtitle: Text('${rows.length} records'),
            trailing: const Icon(Icons.tune_rounded),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(
                  sortColumnIndex: _sortColumnIndex,
                  sortAscending: _sortAscending,
                  columns: <DataColumn>[
                    _buildSortableColumn('Transaction ID', 0),
                    _buildSortableColumn('Date', 1),
                    _buildSortableColumn('Customer', 2),
                    _buildSortableColumn('Method', 3),
                    _buildSortableColumn('Status', 4),
                    _buildSortableColumn('Amount', 5, numeric: true),
                    _buildSortableColumn('Settlement Due', 6),
                  ],
                  rows: rows
                      .map(
                        (_TransactionRecord record) => DataRow(
                          cells: <DataCell>[
                            DataCell(Text(record.id)),
                            DataCell(Text(_formatDateTime(record.createdAt))),
                            DataCell(Text(record.customer)),
                            DataCell(Text(record.method)),
                            DataCell(_StatusChip(status: record.status)),
                            DataCell(Text(_formatCurrency(record.amount))),
                            DataCell(Text(_formatDateTime(record.settlementDue))),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  DataColumn _buildSortableColumn(String label, int columnIndex, {bool numeric = false}) {
    return DataColumn(
      label: Text(label),
      numeric: numeric,
      onSort: (int _, bool ascending) {
        setState(() {
          _sortColumnIndex = columnIndex;
          _sortAscending = ascending;
        });
      },
    );
  }

  String _formatDateTime(DateTime value) {
    final String day = value.day.toString().padLeft(2, '0');
    final String month = value.month.toString().padLeft(2, '0');
    final String hour = value.hour.toString().padLeft(2, '0');
    final String minute = value.minute.toString().padLeft(2, '0');
    return '$day/$month/${value.year} $hour:$minute';
  }

  String _formatCurrency(double amount) {
    return '₹${amount.toStringAsFixed(2)}';
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({
    required this.totalValue,
    required this.transactionCount,
    required this.pendingTransactions,
    required this.nextSettlementDate,
    required this.nextSettlementAmount,
    required this.filters,
    required this.table,
  });

  final double totalValue;
  final int transactionCount;
  final int pendingTransactions;
  final DateTime nextSettlementDate;
  final double nextSettlementAmount;
  final Widget filters;
  final Widget table;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool twoPane = constraints.maxWidth > 1180;
        final Widget rightPanel = Column(
          children: <Widget>[
            _StatCard(
              title: 'Total Transactions',
              value: '$transactionCount',
              icon: Icons.receipt_long_rounded,
            ),
            const SizedBox(height: 12),
            _StatCard(
              title: 'Total Value',
              value: '₹${totalValue.toStringAsFixed(2)}',
              icon: Icons.currency_rupee_rounded,
            ),
            const SizedBox(height: 12),
            _StatCard(
              title: 'Pending Settlements',
              value: '$pendingTransactions',
              icon: Icons.pending_actions_rounded,
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.account_balance_wallet_rounded),
                title: const Text('Next Settlement Due'),
                subtitle: Text(
                  '${nextSettlementDate.day.toString().padLeft(2, '0')}/${nextSettlementDate.month.toString().padLeft(2, '0')}/${nextSettlementDate.year} • ₹${nextSettlementAmount.toStringAsFixed(2)}',
                ),
              ),
            ),
          ],
        );

        if (twoPane) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Dashboard', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 12),
                    filters,
                    const SizedBox(height: 12),
                    Expanded(child: table),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(width: 320, child: rightPanel),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Dashboard', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            rightPanel,
            const SizedBox(height: 12),
            filters,
            const SizedBox(height: 12),
            Expanded(child: table),
          ],
        );
      },
    );
  }
}

class _NavigationList extends StatelessWidget {
  const _NavigationList({
    required this.selected,
    required this.onSelect,
  });

  final _SiteSection selected;
  final ValueChanged<_SiteSection> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        DrawerHeader(
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              'Site Navigation',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.dashboard_outlined),
          title: const Text('Dashboard'),
          selected: selected == _SiteSection.dashboard,
          onTap: () => onSelect(_SiteSection.dashboard),
        ),
        ListTile(
          leading: const Icon(Icons.receipt_long_outlined),
          title: const Text('Transactions'),
          selected: selected == _SiteSection.transactions,
          onTap: () => onSelect(_SiteSection.transactions),
        ),
        ListTile(
          leading: const Icon(Icons.account_balance_wallet_outlined),
          title: const Text('Settlements'),
          selected: selected == _SiteSection.settlements,
          onTap: () => onSelect(_SiteSection.settlements),
        ),
        ListTile(
          leading: const Icon(Icons.support_agent_outlined),
          title: const Text('Help & Support'),
          selected: selected == _SiteSection.support,
          onTap: () => onSelect(_SiteSection.support),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Icon(icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 4),
                    Text(value, style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    final Color tone;
    switch (status) {
      case 'Success':
        tone = colors.primaryContainer;
        break;
      case 'Pending':
        tone = colors.secondaryContainer;
        break;
      case 'Failed':
        tone = colors.errorContainer;
        break;
      default:
        tone = colors.surfaceContainerHighest;
    }

    return Chip(label: Text(status), backgroundColor: tone);
  }
}

class _TransactionRecord {
  const _TransactionRecord({
    required this.id,
    required this.customer,
    required this.method,
    required this.status,
    required this.amount,
    required this.createdAt,
    required this.settlementDue,
  });

  final String id;
  final String customer;
  final String method;
  final String status;
  final double amount;
  final DateTime createdAt;
  final DateTime settlementDue;
}
