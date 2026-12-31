# Capstone 3 - Battleworld Blackmarket

This is an e-commerce application for Firdavs's Battleworld Blackmarket. While I was in Battleworld I used the Spring Boot skills my mentor Dave taught me to get rich by creating a backend server with a MySQL database for data storage. Doom created Battleworld with free-WiFi and everyone has a device to access my blackmarket to shop around. 



Features include:

- Browse all products or view one by ID
- Filter by category, price range and subcategory
- Admins can create, update and delete products
- View all categories, one category, or the products in a category
- Admins can create, update and delete categories
- View your cart with product details, line totals and a cart total
- Add products, with the quantity increasing if the item is already there
- Clear the cart
- Cart contents are saved in the database between logins

## Instructions to run code
- **1. Prerequisites:** running on JDK ms-17
- **2. Clone the repository:** Easiest way is to click the green Code button,open with github desktop, and open using IntelliJ, open src/main/java/org/yearup/ECommerceApplication.java
- **3. Project is now open in IntelliJ** 
- **4. Running the application:** take the create_database_clothingstore.sql sql file from the database folder, run that in mysqlworkbench, run the ecommerceapplication backend, and then from the frontend folder open the website to see everything
- **5. Starting page 



![img.png](img.png)
I was also taking a couple of college classes while doing Year Up and a week before the Capstone started I finished up my finals. After that I was so mentally checked out, my brain had almost gone into the rhythm of shutting down near the end of December. 

![img_1.png](img_1.png)

![img_2.png](img_2.png)


```java 
@PostMapping("products/{id}")
//we need the productId for the method and the comment already in here said each method requires Principal object
public ResponseEntity<ShoppingCart> addProductToCart(@PathVariable int id, Principal principal){
    // get the currently logged in username
    String userName = principal.getName();
    // find database user by username
    User user = userService.getByUserName(userName);
    int userId = user.getId();

    //method parameters will be the productId and userId, there is a method that uses these two parameters
    ShoppingCart shoppingCart = shoppingCartService.addProductToCart(id, userId);

    return ResponseEntity.status(HttpStatus.CREATED).body(shoppingCart);

}
```



```java
public ShoppingCart addProductToCart(int productId, int userId){

    //check if that product/productId does or doesnt already exist in the users shoppingcart
    //so if we try to find that product in the cart using the repository and its not already there, it will return null
    if(shoppingCartRepository.findByUserIdAndProductId(userId, productId) == null){
        //create a new CartItem set the userId, productId and since its new quantity will be 1
        //instructions say "add (insert) the userId and productId to the shopping cart table"
        //so we are going to use CartItems
        CartItem newProduct = new CartItem();
        newProduct.setUserId(userId);
        newProduct.setProductId(productId);
        newProduct.setQuantity(1);

        //product and categories use save here for the final creation/update
        shoppingCartRepository.save(newProduct);

    }else{
        //if its existing in the cart, store the products info really quickly so we can update the quantity and save it back
        CartItem existingProduct = shoppingCartRepository.findByUserIdAndProductId(userId, productId);
        existingProduct.setQuantity(existingProduct.getQuantity()+1);
        shoppingCartRepository.save(existingProduct);
    }


    //this method is in this class by the way so no class.method call needed
    return getByUserId(userId);
}
```





> 


