import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_assignment/core/networks/api_clients.dart';
import 'package:mobile_assignment/core/services/api_services.dart';
import 'package:mobile_assignment/feature/coin/cubit/coin_list_state.dart';
import 'package:mobile_assignment/feature/coin/page/components/coin_list_view.dart';
import 'package:mobile_assignment/feature/coin/services/coin_services.dart';

import '../cubit/coin_list_cubit.dart';

class CoinListPage extends StatefulWidget {
  const CoinListPage({super.key});

  @override
  State<CoinListPage> createState() => _CoinListPageState();
}

class _CoinListPageState extends State<CoinListPage> {
  late final CoinListCubit _cubit;
  late final ScrollController _scrollController;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();

    _cubit = CoinListCubit(CoinService(ApiService(ApiClient())))..loadCoins();

    _scrollController = ScrollController()..addListener(_onScroll);

    _searchController = TextEditingController();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_cubit.state.isLoadingMore) return;

    final position = _scrollController.position;

    if (position.extentAfter < 300) {
      _cubit.loadMore();
    }
  }

  void _checkLoadMore() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!_scrollController.hasClients) return;
      if (_cubit.state.isLoadingMore) return;

      final position = _scrollController.position;

      if (position.extentAfter < 300) {
        _cubit.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    _searchController.dispose();
    _cubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        // appBar: AppBar(title: const Text('Coins')),
        body: SafeArea(
          child: BlocListener<CoinListCubit, CoinListState>(
            listener: (context, state) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!_scrollController.hasClients) return;
                if (state.isLoadingMore) return;

                final position = _scrollController.position;

                // ถ้า content ยังไม่เต็มจอ หรือใกล้ถึงด้านล่าง
                if (position.extentAfter < 300) {
                  _cubit.loadMore();
                }
              });
            },
            child: CoinListView(
              searchController: _searchController,
              scrollController: _scrollController,
            ),
          ),
        ),
      ),
    );
  }
}
