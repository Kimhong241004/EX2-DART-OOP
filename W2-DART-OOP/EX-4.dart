enum DeliveryType { delivery, pickup }

class Product {
  String name;
  double price;

  Product({required this.name, required this.price});
}

class Customer {
  String name;
  String email;

  Customer({required this.name, required this.email});
}

class Order {
  List<Product> products;
  Customer customer;
  DeliveryType deliveryType;
  String? address;

  Order({
    required this.products,
    required this.customer,
    required this.deliveryType,
    this.address,
  });

  Order.pickup({required List<Product> products, required Customer customer})
      : this.products = products,
        this.customer = customer,
        this.deliveryType = DeliveryType.pickup,
        this.address = null;

  Order.delivery({
    required List<Product> products,
    required Customer customer,
    required String address,
  })  : this.products = products,
        this.customer = customer,
        this.deliveryType = DeliveryType.delivery,
        this.address = address;

  double getTotalAmount() =>
      products.fold(0, (sum, product) => sum + product.price);

  void printOrder() {
    print("Customer: ${customer.name}");
    print("Delivery Type: ${deliveryType.name}");
    if (deliveryType == DeliveryType.delivery) {
      print("Address: $address");
    }
    print("Products:");
    products.forEach((p) => print("- ${p.name}: \$${p.price}"));
    print("Total Amount: \$${getTotalAmount()}");
    print("----------------------------");
  }
}

void main() {
  Product laptop = Product(name: "Laptop", price: 1000);
  Product mouse = Product(name: "Mouse", price: 50);
  Product keyboard = Product(name: "Keyboard", price: 80);

  Customer alice = Customer(name: "Alice", email: "alice@example.com");

  Order order1 = Order.delivery(
    products: [laptop, mouse],
    customer: alice,
    address: "123 Main Street",
  );

  Order order2 = Order.pickup(
    products: [keyboard],
    customer: alice,
  );

  order1.printOrder();
  order2.printOrder();
}
