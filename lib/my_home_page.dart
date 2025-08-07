import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shimmer_loading_animation/Model/product_model.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isLoading = false;

  @override
  void initState() {
    Timer(
      Duration(seconds: 5),
      () {
        setState(() {
          isLoading = true;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: AlignmentDirectional(20.0, 50.0),
                  colors: [
                Colors.pinkAccent.shade100,
                Colors.grey.shade200,
              ])),
          child: isLoading
              ? ListView.builder(
                  itemBuilder: (BuildContext context, int index) {
                    var productItem = listProduct[index];
                    return Container(
                      height: 100,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: ListTile(
                        leading: Image.network('${productItem.userImage}'),
                        title: Text("Name :- ${productItem.name}"),
                        subtitle: Text("${productItem.address}"),
                      ),
                    );
                  },
                  itemCount: listProduct.length,
                )
              : shimmerLayout()),
    );
  }
}

Widget shimmerLayout() {
  return Shimmer.fromColors(
    child: ListView.builder(
      itemCount: listProduct.length,
         itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.0),
                color: Colors.grey,
              ),
            ),
            title: Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Container(
                width: 200,
                height: 25,
                color: Colors.grey,
              ),
            ),
            subtitle: Container(
              width: 100,
              height: 25,
              color: Colors.grey,
            ),
          );
    },),
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
  );
}
