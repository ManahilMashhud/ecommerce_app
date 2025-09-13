import 'package:ecommerce_app/models/cart.dart';
import 'package:ecommerce_app/models/food.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem extends StatefulWidget {
  food foo;
 CartItem
      ({super.key , required this.foo});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {

  //rempve item from cart
  void  removeItemfromcart(){
    Provider.of<Cart>(context , listen : false).removeitemfromcart(widget.foo);
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
      borderRadius: BorderRadius.circular(8)),
    margin: const EdgeInsets.only(bottom:  10 ),
    child:   ListTile(
       leading:  Image.asset(widget.foo.imagePath),
       title: Text(widget.foo.name),
      subtitle: Text(widget.foo.price),
      trailing: IconButton(
          icon: Icon(Icons.delete),
      onPressed: removeItemfromcart),
      ),
    );
  }
}
