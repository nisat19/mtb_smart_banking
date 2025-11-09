import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

/*
 * Created on Mon March 17 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

class InboxMessageList extends ConsumerStatefulWidget {
  InboxMessageList({super.key});

  @override
  ConsumerState<InboxMessageList> createState() => _InboxMessageList();
}

class _InboxMessageList extends ConsumerState<InboxMessageList>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tabController = TabController(length: 2, vsync: this);
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        appBar: AppBar(
          title: Text(S.of(context).inbox),
          actions: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () {
                // Edit action
              },
            ),
            IconButton(
              icon: Icon(Icons.settings),
              onPressed: () {
                // Settings action
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildDropdownFilter("Show All")),
                Expanded(child: _buildDropdownFilter("Show All Days")),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildDetailsTab(),
                  _buildTransactionTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownFilter(String title) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        // Handle filter change
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: "all",
          child: Text("All Alerts"),
        ),
        PopupMenuItem(
          value: "banking",
          child: Text("Banking Alerts Only"),
        ),
        PopupMenuItem(
          value: "marketing",
          child: Text("Marketing Alerts Only"),
        ),
        PopupMenuItem(
          value: "unread",
          child: Row(
            children: [
              Checkbox(value: false, onChanged: (bool? value) {}),
              Text("Show Unread"),
            ],
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: ElevatedButton(
          onPressed: null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsTab() {
    return Column(
      children: [
        _buildFilterButton("Filter Details"),
        Expanded(child: Container()),
      ],
    );
  }

  Widget _buildTransactionTab() {
    return Column(
      children: [
        _buildFilterButton("Filter Transactions"),
        Expanded(child: Container()),
      ],
    );
  }

  Widget _buildFilterButton(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: ElevatedButton(
        onPressed: () {
          // Add filter logic
        },
        child: Text(title),
      ),
    );
  }
}
