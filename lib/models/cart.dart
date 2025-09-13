import 'package:ecommerce_app/models/food.dart';
import 'package:flutter/cupertino.dart';

class Cart   extends  ChangeNotifier {

  //list of food for sale

  List<food> foodshop = [
    food(
        name: 'chips',
        price: '100',
        imagePath: 'lib/images/chips.png',
        ingredients: 'Potatoes, salt, and oil. 🥔✨',
    ),
    food(
      name: 'dumplings',
      price: '450',
      imagePath: 'lib/images/dumplings.png',
      ingredients: 'Flour, meat, and spices. 🥟',
    ),
    food(
      name: 'pizza',
      price: '950',
      imagePath: 'lib/images/pizza.png',
      ingredients: 'Dough, cheese, and sauce. 🍕',
    ),
    food(
      name: 'burger',
      price: '250',
      imagePath: 'lib/images/burger.png',
      ingredients: 'Bun, patty, and lettuce. 🍔',
    ),
  ];

  //list of item in user cart
  List<food> userCart = [];
  //get list of food for sale

   List<food> getfoodList(){
     return foodshop;
   }

  //get cart

   List<food>  getuserCart(){
     return userCart;
   }

  //add item to cart
void additemtoCart(food foo){
     userCart.add(foo);
     notifyListeners();
}

  // remove item  from cart

void removeitemfromcart(food foo){
     userCart.remove(foo);
     notifyListeners();
}


}