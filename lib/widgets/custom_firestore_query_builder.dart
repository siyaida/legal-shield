import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/error_widgets/server_error_widget.dart';
import 'package:legal_shield/widgets/custom_loading_indicator.dart';
import 'package:legal_shield/widgets/material_cover.dart';

class CustomFirestoreQueryBuilder<T> extends StatelessWidget {
  final Query<T> query;
  final Function(BuildContext context, FirestoreQueryBuilderSnapshot<T> snapshot) onComplete;
  final Function()? onLoading;
  final bool withBackgroundColor;
  final bool isSliver;

  const CustomFirestoreQueryBuilder({
    Key? key,
    required this.query,
    required this.onComplete,
    this.onLoading,
    this.withBackgroundColor = false,
    this.isSliver = false,
  }) : super(key: key);

  Widget _buildLoading() {
    return onLoading == null ? CustomLoadingIndicator(withBackgroundColor: withBackgroundColor) : onLoading!();
  }

  Widget _buildError() {
    return MaterialCover(
      withBackgroundColor: withBackgroundColor,
      child: const ServerErrorWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FirestoreQueryBuilder<T>(
      query: query,
      pageSize: 10,
      builder: (context, snapshot, _) {
        if (snapshot.hasData) {
          return onComplete(context, snapshot);
        } else if (snapshot.isFetching) {
          return isSliver ? SliverToBoxAdapter(child: _buildLoading()) : _buildLoading();
        } else {
          debugPrint("snapshotError::: ${snapshot.error}");
          return isSliver ? SliverToBoxAdapter(child: _buildError()) : _buildError();
        }
      },
    );
  }
}
