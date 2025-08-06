import 'package:flutter/material.dart';

import 'loader_helper.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: Colors.black,
      ),
    );
  }
}

class LoaderWidget extends StatefulWidget {
  final bool isLoading;
  final Widget child;

  const LoaderWidget(this.isLoading, {required this.child, Key? key})
      : super(key: key);

  @override
  State<LoaderWidget> createState() => _LoaderWidgetState();
}

class _LoaderWidgetState extends State<LoaderWidget> {
  @override
  Widget build(BuildContext context) {
    return widget.isLoading
        ? Center(child: LoadingHelper.buildLoadingWidget()) // 👈 Centered here
        : widget.child;
  }
}
