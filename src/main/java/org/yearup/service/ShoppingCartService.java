package org.yearup.service;

import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import org.yearup.models.CartItem;
import org.yearup.models.Product;
import org.yearup.models.ShoppingCart;
import org.yearup.models.ShoppingCartItem;
import org.yearup.repository.ShoppingCartRepository;

import java.util.List;

@Service
public class ShoppingCartService
{
    // a shopping cart is built from cart rows plus a product lookup for each row
    private final ShoppingCartRepository shoppingCartRepository;
    private final ProductService productService;

    public ShoppingCartService(ShoppingCartRepository shoppingCartRepository, ProductService productService)
    {
        this.shoppingCartRepository = shoppingCartRepository;
        this.productService = productService;
    }

    public ShoppingCart getByUserId(int userId)
    {
        //create a shopping cart that we are going to build out with the products
        ShoppingCart shoppingCart = new ShoppingCart();

        //load users cart rows using repository
        List<CartItem> userCart = shoppingCartRepository.findByUserId(userId);

        //go through each CartItem in ShoppingCart
        for(CartItem item : userCart){
            //userId is used to find the list of cartitems for that id
            //each CartItem has that userId and a productId, use that productId
            Product cartProduct = productService.getById(item.getProductId());

            //now add ShoppingCartItems to shoppingCart
            //ShoppingCartItem has three fields, product, quantity, and discountPercentage
            ShoppingCartItem shoppingCartItem = new ShoppingCartItem();
            shoppingCartItem.setProduct(cartProduct);
            shoppingCartItem.setQuantity(item.getQuantity());
            //there is not setDiscountPercent method

            //add to the shoppingCart already created to build with the list we got using the userId
            shoppingCart.add(shoppingCartItem);
        }

        return shoppingCart;
    }

    // add additional methods here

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

    @Transactional
    public void clearCart(int userId){
        shoppingCartRepository.deleteByUserId(userId);
    }


}
