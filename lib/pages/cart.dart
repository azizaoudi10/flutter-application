import 'package:day34/animation/FadeAnimation.dart';
import 'package:day34/models/cart.dart';
import 'package:day34/models/product.dart';
import 'package:day34/pages/payment.dart';
import 'package:day34/pages/product_view.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class CartPage extends StatefulWidget {
  const CartPage({ Key? key }) : super(key: key);

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: cart, builder: (context, _) => Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text('My Cart', style: TextStyle(color: Colors.black)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            height: MediaQuery.of(context).size.height * 0.53,
            child: cart.isEmpty ? Center(child: Text('Your cart is empty')) : FadeAnimation(1.4,
              ListView(
                children: cart.products.map((product) => Slidable(
                  key: ValueKey(product.name),
                  actionPane: SlidableDrawerActionPane(),
                  secondaryActions: [
                    MaterialButton(
                      color: Colors.red.withOpacity(0.15),
                      elevation: 0,
                      height: 60,
                      minWidth: 60,
                      shape: CircleBorder(),
                      child: Icon(Icons.delete, color: Colors.red, size: 30,),
                      onPressed: () => cart.remove(product),
                    ),
                  ],
                  child: cartItem(product),
                )).toList(),
              ),
            ),
          ),
          SizedBox(height: 30),
          FadeAnimation(1.2, 
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text('Shipping', style: TextStyle(fontSize: 20)),
                  Text('\$${cart.shipping.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ],
              ),
            ),
          ),
          FadeAnimation(1.3, Padding(
            padding: EdgeInsets.all(20.0),
            child: DottedBorder(
              color: Colors.grey.shade400,
              dashPattern: [10, 10],
              padding: EdgeInsets.all(0),
              child: Container()
            ),
          )),
          FadeAnimation(1.3, Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text('Total', style: TextStyle(fontSize: 20)),
                Text('\$${cart.total.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
              ],
            ),
          )),
          SizedBox(height: 10),
          FadeAnimation(1.4, Padding(
            padding: EdgeInsets.all(20.0),
            child: MaterialButton(
              onPressed: cart.isEmpty ? null : () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentPage()));
              },
              height: 50,
              elevation: 0,
              splashColor: Colors.yellow[700],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              ),
              color: Colors.yellow[800],
              child: Center(
                child: Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 18),),
              ),
            ),
          ))
        ]
      )
    ));
  }

  Widget cartItem(Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProductViewPage(product: product)));
      },
      child: Container(
          margin: EdgeInsets.only(bottom: 20),
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                offset: Offset(0, 2),
                blurRadius: 6,
              ),
            ],
          ),
          child: Row(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(right: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    product.imageURL,
                    fit: BoxFit.cover,
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(product.brand, style: TextStyle(color: Colors.orange.shade400, fontSize: 14,),),
                    SizedBox(height: 5,),
                    Text(product.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      '\$${product.price}',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 10),
                  ]
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MaterialButton(
                    minWidth: 10,
                    padding: EdgeInsets.all(0),
                    onPressed: () => cart.removeOne(product),
                    shape: CircleBorder(),
                    child: Icon(Icons.remove_circle_outline, color: Colors.grey.shade400, size: 30,),
                  ),
                  Container(child: Center(child: Text(cart.countOf(product).toString(), style: TextStyle(fontSize: 20, color: Colors.grey.shade800),),),),
                  MaterialButton(
                    padding: EdgeInsets.all(0),
                    minWidth: 10,
                    splashColor: Colors.yellow[700],
                    onPressed: () => cart.add(product),
                    shape: CircleBorder(),
                    child: Icon(Icons.add_circle, size: 30,),
                  ),
                ],
              ),
            ]
          ),
        ),
    );
  }
}
