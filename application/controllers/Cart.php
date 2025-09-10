<?php
defined('BASEPATH') OR exit('No direct script access allowed');
class Cart extends CI_Controller {
        public function __construct() {
        parent::__construct();

        $this->load->model('admin/Productmodel');
        $this->load->model('Cartmodel');
         $this->load->model('Homemodel');
        $this->load->library('session');
        $this->load->helper('url');
        $this->load->helper('cookie');
    }

//MARK: ADD TO CART FUNCTION

public function addtocart()
{

    $token = $this->input->cookie('guest_token');
    $sumofprice= $this->Cartmodel->getsumofprice($token);
    $product_id      = trim($this->input->post('id'));
    $product_name    = $this->input->post('name');
    $product_price   = $this->input->post('price');
    $product_image   = $this->input->post('image');
    $product_quantity= $this->input->post('quantity');
    $total_price = $this->input->post('totalprice');

// Check if product already exists in cart 
$this->db->where('product_id', $product_id);
$this->db->where('user_id', 0);
$query = $this->db->get('cart');
if ($query->num_rows() > 0) 
{
    $row = $query->row();
    // ✅ Add new quantity to existing
    // $new_quantity = $row->quantity + $product_quantity;
    // $new_price = $row->product_price + $total_price;
    // ✅ Product exists: update
    $this->db->where('product_id', $product_id);
    $this->db->where('user_id', 0); 
    $this->db->update('cart', [
        'quantity'      =>$product_quantity,
        'product_price' => $total_price,
        
    ]);
    echo json_encode(['success' => 'success', 'message'=>'Product updated to cart successfully','sumofprice'=>$sumofprice,'productprice '=>$total_price]);
}

else
{
    
$data = [
        'product_id' => $product_id,
        'user_id' => 0,
        'guest_token' => $token,
        'name' => $product_name,
        'quantity' => $product_quantity,
        'price' => $product_price,
        'product_price' => $total_price,
        'image' => $product_image,
];

     $this->Cartmodel->insert_cart_items($data); 
      echo json_encode(['success' => 'success', 'message'=>'Product added to cart successfully','sumofprice'=>$sumofprice,'productprice '=>$total_price]);
   
       
}

}

//     public function cart(){
//         // echo "here"; exit;
//         $cookie= $this->input->cookie('guest_token');
//         // print_r($cookie);
//         $cart_product_id= $this->input->post('cart_product_id');
//         $quantity = $this->input->post('quantity');
//         $price = $this->input->post('price');
//         // print_r($price);
//         $product_price= $this->input->post('product_price');
//         $calculate_weight = $this->input->post('calculateweight');
//         // echo $calculate_weight;
//         $product_weight= $this->input->post('product_weight');
//         $product_kg_g= $this->input->post('product_kg_g');
//         // echo $calculate_weight; exit;

//     $product= $this->Cartmodel->getcartitems($cart_product_id);
//         // print_r($product);
//         if ($product) {
//     $product_id = $product[0]['product_id'];
//     $product_name = $product[0]['product_name'];
//     $product_image = $product[0]['image'];
//     $currentprice = $product[0]['price'];
//     // $quan = $product[0]['quantity'];
//     $full_weight = $product_weight . $product_kg_g;

//         if (strtolower($product_kg_g) === 'kg') {
//         $weightInGrams = $product_weight * 1000;
//     } elseif (strtolower($product_kg_g) === 'g') {
//         $weightInGrams = $product_weight;
//     } else {
//         $weightInGrams = 0; // fallback if unit invalid
//     }

//     // Multiply by quantity
//     $totalGrams = $weightInGrams * $quantity;

//     // Format result to kg or g
//     if ($totalGrams >= 1000) {
//         $calculatedweight = number_format($totalGrams / 1000, 2) . 'kg';
//     } else {
//         $calculatedweight = $totalGrams . 'g';
//     }
    
//     // Check if product already exists in cart (for same guest)
//     $this->db->where('product_id', $product_id);
//     $this->db->where('guest_token', $cookie);
//     $query = $this->db->get('cart');
//     if ($query->num_rows() > 0) {
//     // ✅ Product exists: update quantity directly
//     $this->db->where('product_id', $product_id);
//     $this->db->where('guest_token', $cookie);
//    $this->db->update('cart', [
//     'quantity' => $quantity,
//     'product_price' => $product_price,
//     'price'    => $price,
//     'full_weight' => $calculate_weight
// ]);; // set, not add
// } else {
//     $data = [
//         'product_id' => $product_id,
//         'user_id' => 0,
//         'guest_token' => $cookie,
//         'name' => $product_name,
//         'quantity' => $quantity,
//         'price' => $price,
//         'product_price' => $product_price,
//         'image' => $product_image,
//         'full_weight' =>$calculatedweight,
//         'default_weight' => $full_weight
//     ];
//     $this->Cartmodel->insert_cart($data);

// }
//     echo json_encode(['success' => 'success']);
// } else {
//     echo json_encode(['error' => 'Product not found']);
// }
 
//     }


public function loadcart(){
    $token= $this->input->cookie('guest_token');
    $cartitems=$this->Cartmodel->cartitems($token);
    $sumofprice=$this->Cartmodel->getsumofprice($token);
    $customerdetails= $this->db->where('user_token', $token)->get('customers')->row_array();
     $total_amout = $sumofprice;

// if (!empty($customerdetails) && is_array($customerdetails)) {

//     if (!empty($customerdetails['coupon_code']) && $customerdetails['coupon_code'] != 0) {
//         $total_amout -= $customerdetails['coupon_code'];
//     }

//     if (!empty($customerdetails['shipping_charge']) && $customerdetails['shipping_charge'] != 0) 
//     {
//         $total_amout += $customerdetails['shipping_charge'];
//     }

//     $shippingcharge = 0;

// if (is_array($customerdetails) && isset($customerdetails['shipping_charge'])) {
//     $shippingcharge = $customerdetails['shipping_charge'];
// }

// }

    if (!empty($customerdetails['coupon_code'] != 0)) {
        $total_amout -= $customerdetails['coupon_code'];
    }

    if (!empty($customerdetails['shipping_charge'] != 0)) {
        $total_amout += $customerdetails['shipping_charge'];
    }

    $weight=$this->Productmodel->getweightcalc($token);
    
//    $shippingcharge = isset($shippingcharge) ? $shippingcharge : 0;

    if (preg_match('/([\d.]+)\s*(kg|g)/i', $weight, $matches)) {
    $weightValue = (float)$matches[1];        
    $unit = strtolower($matches[2]);  
    $shippingcharge= $customerdetails['shipping_charge'];        

    // Convert to kg
    if ($unit === 'g') {
        $weightInKg = $weightValue / 1000;
    } 
    else {
        $weightInKg = $weightValue;
    }

    // Minimum 1kg charge rule
    if ($weightInKg <= 1) {
        $shipping = $shippingcharge;
    } else {
        $shipping = $weightInKg * $shippingcharge;
    }

} else {
    $shipping = 0; // fallback
}

    echo json_encode(['success' => 'success', 'data' => $cartitems, 'message'=>'Product added to cart successfully','totalprice'=>$sumofprice,'total_amount'=>$total_amout,'weightcalculation'=>$this->Productmodel->getweightcalc($token),'shippingcharge'=>$shipping, 'ordertype'=>$this->session->userdata('order-type')]);
    // print_r($cartitems); exit;
}

public function loadcartitems(){
     $token= $this->input->cookie('guest_token');
     $ordertype = $this->session->userdata('order-type');
     $cartcount=$this->Cartmodel->getcartcount($token);
echo json_encode([
'success' => 'success',
'cartcount' => $cartcount
]);

}

//MARK: delete cart
public function deletecart(){
$id= $this->input->post('id');
$this->Commonmodel->delete_record('cart', ['product_id' => $id]);
echo json_encode(['success' => 'success']);
}

public function deletewishlist(){
$deleteitemwish= $this->input->post('deletewish');
// echo $deleteitemcart; exit;
$this->Cartmodel->deletewishlist($deleteitemwish);
echo json_encode(['success' => 'success']);
}

public function addwishlist(){
$product_id = $this->input->post('product_id');
$product_weight = $this->input->post('product_weight');
$product_kg = $this->input->post('product_kg');
$quantity = $this->input->post('quantity');
$price= $this->input->post('price');
$product_price= $this->input->post('product_price');
$cookie = $this->input->cookie('guest_token');
$full_weight = $product_weight . $product_kg;
if (strtolower($product_kg) === 'kg') {
$weightInGrams = $product_weight * 1000;
} elseif (strtolower($product_kg) === 'g') {
$weightInGrams = $product_weight;
} else {
$weightInGrams = 0; // fallback if unit invalid
}

// Multiply by quantity
$totalGrams = $weightInGrams * $quantity;

// Format result to kg or g
if ($totalGrams >= 1000) {
$calculatedweight = number_format($totalGrams / 1000, 2) . 'kg';
} else {
$calculatedweight = $totalGrams . 'g';
}

// echo $full_weight;
// echo $product_id;
// echo $price;
$product= $this->Cartmodel->getcartitems($product_id);

if($product){
$product_name = $product[0]['product_name'];
$product_image = $product[0]['image'];
$this->db->where('product_id', $product_id);
$this->db->where('guest_token', $cookie);
$query = $this->db->get('wishlist');
if ($query->num_rows() > 0) {
// ✅ Product exists: update quantity directly
$this->db->where('product_id', $product_id);
$this->db->where('guest_token', $cookie);
$this->db->update('wishlist', [
'price' => $price
]); // set, not add
}

else
{
$data = [
'product_id' => $product_id,
'guest_token' => $cookie,
'name' => $product_name,
'price' => $price,
'image' => $product_image,
'quantity' => $quantity,
'product_price'=>$product_price,
'full_weight' => $calculatedweight,
'default_weight' => $full_weight
];
$this->Cartmodel->addwishlist($data);
$count = $this->Cartmodel->getwishlistcount($cookie);
header('Content-Type: application/json');
echo json_encode(['success' => true ,'message'=>'Product added to wishlist successfully' ,'wishlistcount' => $count]);
}

}


}


public function wishtocart(){
$product_id = $this->input->post('product_id');
// $product_name=$this->input->post('product_name');
// $product_price=$this->input->post('product_price');
// $quantity=$this->input->post('quantity');
// $product_image=$this->input->post('product_image');
// $cookie = $this->input->cookie('guest_token');
$product= $this->Cartmodel->getwishitems($product_id);

if($product){
$cookie = $this->input->cookie('guest_token');
$price = $product[0]['price'];
$product_price = $product[0]['product_price'];
$quantity = $product[0]['quantity'];
$product_name = $product[0]['name'];
$product_image = $product[0]['image'];
$full_weight = $product[0]['full_weight'];
$default_weight = $product[0]['default_weight'];


// Extract weight number and unit using regex
if (preg_match('/([\d.]+)\s*(kg|g)/i',$default_weight, $matches)) {
$weight = (float)$matches[1]; // e.g., 4.25
$unit = strtolower($matches[2]); // 'kg' or 'g'

// Convert to grams
if ($unit === 'kg') {
$weightInGrams = $weight * 1000;
} else {
$weightInGrams = $weight;
}

// Calculate total weight based on quantity
$totalGrams = $weightInGrams * $quantity;

// Format it back to 'g' or 'kg'
if ($totalGrams >= 1000) {
$calculatedWeight = number_format($totalGrams / 1000, 2) . 'kg';
} else {
$calculatedWeight = $totalGrams . 'g';
}

}

// ✅ Now you can use $calculatedWeight
// echo "Total Weight: " . $calculatedWeight;







// $default_weight = $product[0]['default_weight'];
// $product_name = $product[0]['product_name'];
// $product_image = $product[0]['image'];

$this->db->where('product_id', $product_id);
$this->db->where('guest_token', $cookie);
$query = $this->db->get('cart');
if ($query->num_rows() > 0) {
$existing = $query->row();
$new_quantity = $existing->quantity + $quantity;
$updated_price = $existing->price + $price;
if (preg_match('/([\d.]+)\s*(kg|g)/i',$default_weight, $matches)) {
$weight = (float)$matches[1]; // e.g., 4.25
$unit = strtolower($matches[2]); // 'kg' or 'g'

// Convert to grams
if ($unit === 'kg') {
$weightInGrams = $weight * 1000;
} else {
$weightInGrams = $weight;
}

// Calculate total weight based on quantity
$totalGrams = $weightInGrams * $new_quantity;

// Format it back to 'g' or 'kg'
if ($totalGrams >= 1000) {
$calculatedWeights = number_format($totalGrams / 1000, 2) . 'kg';
} else {
$calculatedWeights = $totalGrams . 'g';
}

}
// ✅ Product exists: update quantity directly
$this->db->where('product_id', $product_id);
$this->db->where('guest_token', $cookie);
$this->db->update('cart', [
'price' => $updated_price,
'quantity' => $new_quantity,
'full_weight' => $calculatedWeights

]); // set, not add
}

else
{
$data = [
'product_id' => $product_id,
'user_id' => 0,
'guest_token' => $cookie,
'name' => $product_name,
'quantity' => $quantity,
'price' => $price,
'product_price' => $product_price,
'image' => $product_image,
'full_weight' => $full_weight,
'default_weight' => $default_weight

];
$this->Cartmodel->insert_cart($data);


// print_r($data);
}

echo json_encode(['success' => 'success']);

}

// $wishlist=$this->Cartmodel->getwishlist($token);
// if($product_id==$wishlist[0]['product_id']){
// $weight=$wishlist[0]['full_weight'];
// }




// $data = [
// 'product_id' => $product_id,
// 'user_id' => 0,
// 'guest_token' => $cookie,
// 'name' => $product_name,
// 'product_price' => 0,
// 'price' => $product_price,
// 'image' => $product_image,
// 'quantity' => $quantity,
// 'full_weight' => $weight
// ];

// $this->Cartmodel->wishtocart($data);
// header('Content-Type: application/json');
// echo json_encode(['success' => true,'message'=>'Product added to cart successfully']);
}

public function wishlistcount() {
$cookie = $this->input->cookie('guest_token');
$count = $this->Cartmodel->getwishlistcount($cookie);
header('Content-Type: application/json');
echo json_encode(['success' => 'success', 'wishlistcount' => $count]);
}

public function update_shipping_charge() {
$this->load->helper('cookie');
$token = $this->input->cookie('guest_token');
if (!$token && isset($_COOKIE['guest_token'])) {
$token = $_COOKIE['guest_token'];
}


// if (!$token) {
// $token = bin2hex(random_bytes(8));

// // HTTPS-compatible cookie setting
// $cookie = array(
// 'name' => 'guest_token',
// 'value' => $token,
// 'expire' => 3600 * 24, // 1 day
// 'path' => '/woodsberg/', // Your subdirectory
// 'secure' => TRUE, // Required for HTTPS
// 'httponly' => TRUE // Security enhancement
// );

// $this->input->set_cookie($cookie);
// // setcookie('guest_token', $token, time() + (3600 * 24), '/', '', true, true);

// // DEBUG: Log cookie setting (remove after testing)
// // error_log("Setting new token: " . $token);
// }

// if (!$token) {
// $token = bin2hex(random_bytes(8));
// set_cookie('guest_token', $token, 3600 * 24);
// }

$shipping_charge = $this->input->post('shipping_charge');
$state = $this->input->post('selected_state');
$weightcalculation=$this->Productmodel->getweightcalc($token);
$sumofprice=$this->Cartmodel->getsumofprice($token);
$customerdetails= $this->db->where('user_token', $token)->get('customers')->row_array();
if ($token) {
$data = [
'shipping_charge' => $shipping_charge,
'state' => $state
];
$this->db->where('user_token', $token)->update('customers', $data);
$total_amout = $sumofprice;
$coupon_code = $customerdetails['coupon_code'];
if ( !empty($coupon_code)) {
$total_amout -=$coupon_code;
}
if (!empty($shipping_charge)) {
$total_amout += $shipping_charge;
}


echo json_encode([
'success' => 'success',
'message' => $shipping_charge,
'state' => $state,
'weight' => $weightcalculation,
'total_amout' => $total_amout,
// 'coupon_code' => $coupon_code
]);
}



// $stateselect = $this->db->insert('state', $state);
$shipping = $this->db->where('user_token', $token)->get('customers')->row_array();

if ($shipping) {
// ✅ Only update if value has changed
if (!isset($shipping['shipping_charge']) || $shipping['shipping_charge'] != $shipping_charge) {
$this->db->where('user_token', $token);
$this->db->update('customers', ['shipping_charge' => $shipping_charge]);

echo json_encode([
'success' => 'success',
'message' => 'Shipping charge updated to ' . $shipping_charge,
'state' => $state
]);
}

} else {
echo json_encode(['success' => false, 'message' => 'Customer not found']);
}
}


}
?>