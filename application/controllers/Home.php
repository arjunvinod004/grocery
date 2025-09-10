<?php
defined('BASEPATH') OR exit('No direct script access allowed');
class Home extends My_Controller {

    public function __construct() {
        parent::__construct();
        $this->load->model('Homemodel');
        $this->load->model('Cartmodel');
        $this->load->model('admin/Productmodel');
        $this->load->library('session');
        $this->load->helper('url');
        $this->load->library('email'); // ✅ Load the email library
        // print_r($this->session->userdata());
 
    }

//MARK: Home Page (Website)
public function index() 
{ 
$this->load->helper('cookie');
$this->session->set_userdata('order-type', 'rt');
$order_type = $this->session->userdata('order-type');
$user_id    = $this->session->userdata('user_id');


// Try to get token from cookie
$token = $this->input->cookie('guest_token');

// If no token, generate one and set cookie (valid 1 day)
if (!$token) {
    $token = bin2hex(random_bytes(8));
    set_cookie('guest_token', $token, 3600 * 24);
    $this->session->set_userdata('guest_token', $token);
}

$data['checkoutdetails'] = $this->Homemodel->getcustomerdetails($token, $user_id);
// print_r($data['checkoutdetails']);

$datas = [
    'user_token'   => $token,
    'name'         => $data['checkoutdetails']['name'] ?? null,
    'email'        => $data['checkoutdetails']['email'] ?? null,
    'password'     => null,
    'phone'        => $data['checkoutdetails']['phone'] ?? null,
    'address'      => $data['checkoutdetails']['address'] ?? null,
    'city'         => null,
    'state'        => null,
    'postal_code'  => null,
    'country'      => null,
    'order_type'   => $order_type,
    'is_active'    => 0,
    'updated_at'   => date('Y-m-d H:i:s')
];

// 🔎 Check if token already exists
$this->db->where('user_token', $token);
$query = $this->db->get('customers');

if ($query->num_rows() > 0) {
    // ✅ Update existing record
    $this->db->where('user_token', $token);
    $this->db->update('customers',$datas);
} else {
    // ✅ Insert new record
    $datas['created_at'] = date('Y-m-d H:i:s');
    $this->Homemodel->inserttoken($datas);
}

    $data['title'] = "website view"; 
    $this->render_website_header('website/home',$data);  
}



//MARK:Category page

public function category()
{
    // Check if the request is a POST
    if ($this->input->server('REQUEST_METHOD') === 'POST') 
    {
        $category_id = $this->input->post('category_id');
        redirect('home/categories/' . $category_id);
    }
}


public function categories($category_id)
{
   
    $token = $this->input->cookie('guest_token');
    $data['cart'] = $this->Cartmodel->cartproducts($token);
    $data['subcategory'] = $this->Homemodel->getsubcategorybycatid($category_id);
    $data['products'] = $this->Homemodel->getcategoryproducts($category_id);
    $this->render_website_category('website/categorypage',$data);
}


// public function category()
// {
// $category_id = $this->input->post('category_id');
// $token = $this->input->cookie('guest_token');
//  $data['cart']= $this->Cartmodel->cartproducts($token);
// $data['subcategory'] = $this->Homemodel->getsubcategorybycatid($category_id);
// $data['products'] = $this->Homemodel->getcategoryproducts($category_id);
// $this->render_website_category('website/categorypage',$data);
// }


//MARK:SubCategory page


public function subcategory()
{
    $token = $this->input->cookie('guest_token');
    $subcategory_id = $this->input->post('subcategory_id');
    $data['category_id'] = $this->input->post('category_id');
    // print_r($data['category_id']);
    $data['cart']= $this->Cartmodel->cartproducts($token);
    $data['products'] = $this->Homemodel->getsubcategoryproducts($subcategory_id);
    $this->render_website_category('website/subcategorypage',$data);
}

//MARK:Cart page
public function cart()
{
$token = $this->input->cookie('guest_token');
$data['sumofprice']= $this->Cartmodel->getsumofprice($token);
// print_r($token);
$data['cart']= $this->Cartmodel->cartitems($token);
 $this->render_website_category('website/cart',$data);
}

//MARK: website login
public function login() 
{
     $this->render_website_category('website/loginweb'); 
}

//MARK: website logout
public function logout(){
$token = $this->input->cookie('guest_token');
$this->load->helper('cookie'); 
$this->session->unset_userdata('order-type');
$this->session->unset_userdata('user_id');
delete_cookie('guest_token');
$this->db->where('guest_token', $token)->delete('cart');
$this->db->where('user_token', $token)->delete('customers');
$this->session->sess_destroy();
redirect('/');    
}

public function websitecheck()
{
    $token = $this->input->cookie('guest_token');
    $username = $this->input->post('username');
    $password = $this->input->post('password');
    $data['cart']= $this->Cartmodel->cartitems($token);
    $data['sumofprice']= $this->Cartmodel->getsumofprice($token);
    $data['checkoutdetails']=$this->Homemodel->getcheckoutdetails($token);

//MARK:Checkout page
}
public function checkout()
{
     if (!$this->session->userdata('user_id')) {
        // Not logged in → redirect to login page
        redirect(site_url('home/login'));
        return; // stop further execution
    }
    $token = $this->input->cookie('guest_token');
    $data['cart']= $this->Cartmodel->cartitems($token);
    $data['sumofprice']= $this->Cartmodel->getsumofprice($token);
    $user_id = $this->session->userdata('user_id');
    $data['checkoutdetails']=$this->Homemodel->getcheckoutdetails($token,$user_id);
    $this->render_website_category('website/checkout',$data);
}



//MARK:Website Login check
public function websitelogin()
{
    $token = $this->input->cookie('guest_token');
    $username = $this->input->post('username');
    $password = $this->input->post('password');
    $user = $this->Homemodel->websitelogincheck($username, $password);
    if ($user) {
        
        $this->session->set_userdata([
            'user_id'   => $user->id,      // make sure your DB column is `id` or change accordingly
        ]);
        
         $updateData = [
            'name'    => $user->name,
            'email'   => $user->email,
            'address' => $user->address,
            'phone'   => $user->phone_number,
            'user_id' => $user->id,
            'updated_at' => date('Y-m-d H:i:s')
        ];

        $this->db->update('customers', $updateData);

        echo json_encode(['success' => 'success', 'message' => 'Login successful','redirect_url' => base_url('checkout')]);
    } else {
        echo json_encode(['success' => 'false', 'message' => 'Invalid email or password']);
    }
    
}



    
    public function wholesale()
{
    $this->load->helper('cookie');
    $this->session->set_userdata('order-type', 'ws');
    $order_type = $this->session->userdata('order-type');
    $data['ordertype'] = $order_type;
    // ✅ Step 2: Get guest token from cookie or fallback to session
    $token = $this->input->cookie('guest_token');
    // print_r($token);
    if (!$token && $this->session->userdata('guest_token')) {
        $token = $this->session->userdata('guest_token');
    }

    // ✅ Step 3: If still no token, generate and insert
    if (!$token) {
        $token = bin2hex(random_bytes(8));
        set_cookie('guest_token', $token, 3600 * 24);
        $this->session->set_userdata('guest_token', $token); // Save as fallback
        // Insert into DB
        $datas = [
            'user_token'   => $token,
            'name'         => null,
            'email'        => null,
            'password'     => null,
            'phone'        => null,
            'address'      => null,
            'city'         => null,
            'state'        => null,
            'postal_code'  => null,
            'country'      => null,
            'order_type'   => $order_type,
            'is_active'    => 0,
            'created_at'   => date('Y-m-d H:i:s'),
            'updated_at'   => date('Y-m-d H:i:s')
        ];
        $this->Homemodel->inserttoken($datas);
    } else {
        // ✅ Step 4: If token exists, ensure no duplicate DB insert
        $exists = $this->db->where('user_token', $token)->get('customers')->num_rows();
        if ($exists === 0) {
            $datas = [
                'user_token'   => $token,
                'name'         => null,
                'email'        => null,
                'password'     => null,
                'phone'        => null,
                'address'      => null,
                'city'         => null,
                'state'        => null,
                'postal_code'  => null,
                'country'      => null,
                'order_type'   => $order_type,
                'is_active'    => 0,
                'created_at'   => date('Y-m-d H:i:s'),
                'updated_at'   => date('Y-m-d H:i:s')
            ];
            $this->Homemodel->inserttoken($datas);
        }
    }

    // ✅ Step 5: Load page data
    $data['categories']      = $this->Homemodel->listcategories();
    $data['home']            = $this->Homemodel->gethome();
    $data['subcategories']   = $this->Homemodel->getsubcategories();
    $data['headercategory']  = $this->Homemodel->listheadercategories();
    $data['footercategory']  = $this->Homemodel->listfootercategories();
    $data['cart']            = $this->Cartmodel->cartproducts($token);
    $data['store']           = $this->Homemodel->getstore();

    // ✅ Step 6: Render wholesale view
    $this->load->view('website/header', $data);
    $this->load->view('website/wholesale', $data);
    $this->load->view('website/footer', $data);
}


    public function B2B()
    {   
        $this->load->helper('cookie'); // ✅ Load cookie helper
        $token = $this->input->cookie('guest_token');
        //  echo $token;
        // echo "B2B"; exit;
        // $this->session->set_userdata('order-type', 'bb');
 
    echo "Order Type: " . $this->session->userdata('order-type');
    //  echo "Order Type: " . $this->session->userdata('order-type');

     $data['ordertype'] = $this->session->userdata('order-type');
     //print_r($data['ordertype']); // will print 'bb'
      
    if (!$token) 
    {
        $token = bin2hex(random_bytes(8)); // 16-char token (not 32, unless you use 16 bytes)
        set_cookie('guest_token', $token, 3600 * 24 ); // 1 days
    };
        $data['categories']=$this->Homemodel->listcategories();
        $data['home']=$this->Homemodel->gethome();
        $data['cart']= $this->Cartmodel->cartproducts($token);
        $data['subcategories']=$this->Homemodel->getsubcategories();
        $data['headercategory']=$this->Homemodel->listheadercategories();
        $data['footercategory']=$this->Homemodel->listfootercategories();
        $data['store']=$this->Homemodel->getstore();
        $this->load->view('website/header', $data);
        $this->load->view('website/b2b',$data);
        $this->load->view('website/footer',$data);
        $this->db->where('user_token', $token);
        $query = $this->db->get('customers');
       //echo $token; $query->num_rows();exit;
         if ($query->num_rows() === 0) 
           {
            // Insert only if not exists
            $datas = [
                'user_token'   => $token,
                'name'         => null,
                'email'        => null,
                'password'     => null,
                'phone'        => null,
                'address'      => null,
                'city'         => null,
                'state'        => null,
                'postal_code'  => null,
                'country'      => null,
                'is_active'    => 0,
                'order_type'   => $data['ordertype'],
                'created_at'   => date('Y-m-d H:i:s'),
                'updated_at'   => date('Y-m-d H:i:s')
            ];
            $this->Homemodel->inserttoken($datas);
            }   
    }


// export website
public function Export() {
        $this->load->helper('cookie'); // ✅ Load cookie helper
        $token = $this->input->cookie('guest_token');
        $this->session->set_userdata('order-type', 'exp');
    // echo "Order Type: " . $this->session->userdata('order-type');

     $data['ordertype'] = $this->session->userdata('order-type');
      
    if (!$token) 
    {
        $token = bin2hex(random_bytes(8)); // 16-char token (not 32, unless you use 16 bytes)
        set_cookie('guest_token', $token, 3600 * 24 ); // 1 days
    };
    // Cart and other data
    $data['cartitems']     = $this->Cartmodel->cartitems($token);
    $data['sumofprice']    = $this->Cartmodel->getsumofprice($token);
    $data['cart']          = $this->Cartmodel->cartproducts($token);
    $data['categories']    = $this->Homemodel->listcategories();
    $data['subcategories'] = $this->Homemodel->getsubcategories();
    $data['seasonaloffer'] = $this->Homemodel->getseasonaloffer();
    $data['bestseller']    = $this->Homemodel->getbestseller();
    $data['home']          = $this->Homemodel->getexport();
    $data['testimonial']   = $this->Homemodel->gettestimonial();
    $data['brands']        = $this->Homemodel->listbrand();
    $data['headercategory']= $this->Homemodel->listheadercategories();
    $data['footercategory']= $this->Homemodel->listfootercategories();
    $data['store']         = $this->Homemodel->getstore();
    $data['slider']        = $this->Homemodel->getslider();
// get the export categories from product table
    $categories = $this->Homemodel->listcategories();
    
     $category_ids_with_export = [];
     foreach ($categories as $category) {
        $category_id = $category['category_id'];
          $category_name = $category['category_name'];
          $category_image = $category['category_img'];
        $has_export = $this->Homemodel->has_export_products($category_id);

        // If the category has export products, add its ID to the array
        if ($has_export) {
            $category_ids_with_export[] =[
            'id' => $category_id,
            'name' => $category_name,
            'image' => $category_image
        ];
        }

        $data['category_ids_with_export'] = $category_ids_with_export;
    }

    // Check if token exists in DB
    $this->db->where('user_token', $token);
    $query = $this->db->get('customers');
    if ($query->num_rows() === 0) {
        $datas = [
            'user_token'   => $token,
            'name'         => null,
            'email'        => null,
            'password'     => null,
            'phone'        => null,
            'address'      => null,
            'city'         => null,
            'state'        => null,
            'postal_code'  => null,
            'country'      => null,
            'is_active'    => 0,
            'order_type'   => $data['ordertype'],
            'created_at'   => date('Y-m-d H:i:s'),
            'updated_at'   => date('Y-m-d H:i:s')
        ];
        $this->Homemodel->inserttoken($datas);
    }

    // Finally render views
    $this->load->view('website/header', $data);
    $this->load->view('website/export', $data);
    $this->load->view('website/footer', $data);
}

// public function logout() {
// $this->load->helper('cookie');
// $token = $this->input->cookie('guest_token');
// $ordertype = $this->session->userdata('order-type');
// //  echo $ordertype; exit;
// if($ordertype == 'ws')
//     {
// $this->session->unset_userdata('order-type'); delete_cookie('guest_token');
//  $this->db->where('guest_token', $token)->delete('cart');
// $this->db->where('guest_token', $token)->delete('wishlist');
// $this->db->where('user_token', $token)->delete('customers');

//  $this->session->sess_destroy();
//     redirect('wholesale');
// }
// else if($ordertype == 'rt')
// {
// $this->session->unset_userdata('order-type');
// delete_cookie('guest_token');
// $this->db->where('guest_token', $token)->delete('cart');
// $this->db->where('guest_token', $token)->delete('wishlist');
// $this->db->where('user_token', $token)->delete('customers');
// $this->session->sess_destroy();
// redirect('home');
// }

// else if($ordertype == 'bb')
// {
// $this->session->unset_userdata('order-type');
// delete_cookie('guest_token');
// $this->db->where('guest_token', $token)->delete('cart');
// $this->db->where('guest_token', $token)->delete('wishlist');
// $this->db->where('user_token', $token)->delete('customers');

// $this->session->sess_destroy();
// redirect('b2b');
// }

// else if($ordertype == 'exp')
// {
// $this->session->unset_userdata('order-type');
// delete_cookie('guest_token');
// $this->db->where('guest_token', $token)->delete('cart');
// $this->db->where('guest_token', $token)->delete('wishlist');
// $this->db->where('user_token', $token)->delete('customers');

// $this->session->sess_destroy();
// redirect('export');
// }

// }

    public function productpage($id){
    $token = $this->input->cookie('guest_token');
    $data['headercategory']=$this->Homemodel->listheadercategories();
    $data['footercategory']=$this->Homemodel->listfootercategories();
    $data['store']=$this->Homemodel->getstore();
    $data['subcategories']=$this->Homemodel->getsubcategories();
    $data['productdetails']=$this->Homemodel->getproductdetails($id);
    $data['ordertype'] = $this->session->userdata('order-type');

    $data['cart']= $this->Cartmodel->cartproducts($token);
    // print_r($data['productdetails']);
    $this->load->view('website/header', $data);
    $this->load->view('website/productdetails',$data);
    $this->load->view('website/footer',$data);

    }
    

public function getCategoriesproducts(){
    $category_id = $this->input->post('category_id');
    //  print_r($category_id);
    $subcategory_id = $this->input->post('subcategory_id');
    // print_r($subcategory_id);
    $products = $this->Homemodel->getCategoriesproducts($category_id, $subcategory_id);
    $this->session->userdata('order-type'); 
    $data['ordertype'] = $this->session->userdata('order-type');
    // print_r($products);
     $token = $this->input->cookie('guest_token');
     $cart= $this->Cartmodel->cartproducts($token);
    $html = '';
    
    if (count($products) > 0) {
   foreach ($products as $product) {
    $price= '';
    if ($data['ordertype'] == 'ws') {
            $price = $product['wholesale_price'];
        } elseif ($data['ordertype'] == 'rt') {
            $price = $product['retail_price'];
        } elseif ($data['ordertype'] == 'bb') {
            $price = $product['franchise_price'];
        }
        //  else {
        //     $price = 0;
        // }

    // Determine quantity from cart
    $quantity = 1;
    foreach ($cart as $item) {
        if ($item['product_id'] == $product['product_id']) {
            $quantity = $item['quantity'];
            break;
        }
    }

    $html .= '<div class="col-6 col-sm-6 col-md-6 col-lg-3 mt-4 product-item">';
    $html .= '<div class="service-box">';
    $html .= '<div class="project-grid-style2">';
    $html .= '<div class="project-details">';
    $html .= '<img src="' . base_url() . 'uploads/product/' . $product['image'] . '" alt="product" class="product__image-img" width="190" height="150">';
    $html .= '<div class="portfolio-post-border"></div>';
    $html .= '</div>'; // .project-details

    $html .= '<div class="portfolio-title text-center">';
    $html .= '<div class="portfolio-link">';
    $html .= '<a href="' . base_url('details/' . $product['product_id']) . '" class="product__details-name text-decoration-none">' . $product['product_name'] . '</a>';
    $html .= '</div>';

    $html .= '<p class="price-cart" data-price="' .  $price . '">₹' .  $price . '</p>';

    // Quantity section
    $html .= '<div class="d-flex align-items-center px-2 qty-area justify-content-center">';
    $html .= '<button class="btn btn-sm p-1 decrement-btn" data-product-id="' . $product['product_id'] . '">−</button>';
    $html .= '<span data-qty>' . $quantity . '</span>';
    $html .= '<button class="btn btn-sm p-1 increment-btn" data-product-id="' . $product['product_id'] . '">+</button>';
    $html .= '</div>'; // .qty-area

    // Add to Cart form
    $html .= '<form method="post" id="add_cart_form" enctype="multipart/form-data">';
    $html .= '<input type="hidden" id="cart_product_id"  name="cart_product_id" value="' . $product['product_id'] . '">';
    $html .= '<input type="hidden" id="quantity" name="quantity" value="' . $quantity . '" class="qty-input">';
   
    $html .= '<input type="hidden" id="price" name="price" value="' .  $price . '" class="qty-price">';
    $html .= '  <input type="hidden" id="product_weight" value="' . $product['weight'] . '" >';
    $html .= '  <input type="hidden" id="product_kg_g" value="' . $product['kg_g'] . '" >';
    //  $html .= '<input type="hidden" id="product_price" value="' . (isset($final_price) ? $final_price : $price) . '">';

    $html .= '<input type="hidden" id="product_price"  name="product_price" value="' .  $price . '" >';

    $html .= '<div class="d-flex justify-content-center gap-2 mt-3 product">';
    if ($product['out_of_stock'] == 1) {
        $html .= '<button type="button" class="btn btn-sm out-of-stock  d-flex align-items-center gap-1" disabled>';
        $html .= 'Out of Stock';
        $html .= '</button>';
    } else {
        $html .= '<button type="submit" class="btn btn-sm d-flex align-items-center gap-1" title="Add to Cart">';
        $html .= '<i class="fas fa-shopping-cart"></i> Add to Cart';
        $html .= '</button>';
    }

    $html .= '<button type="button" class="btn btn-sm d-flex align-items-center gap-1" id="wishlist_button">';
    $html .= '<i class="fas fa-heart"></i> Wishlist';
    $html .= '</button>';
    $html .= '</div>'; // .product
    $html .= '</form>';

    $html .= '</div>'; // .portfolio-title
    $html .= '</div>'; // .project-grid-style2
    $html .= '</div>'; // .service-box
    $html .= '</div>'; // .col
}

    } else {
        $html .= '<div class="col-md-12 col-sm-12 col-xs-12"><h4>No products found</h4></div>';
    }

    // Always return JSON only
    echo json_encode([
        'success' => true,
        'html' => $html
    ]);
}



public function categorys(){
$category_id = $this->input->post('category_id');
$data['selected_category_id'] = $category_id;
$data['headercategory']=$this->Homemodel->listheadercategories();
$data['footercategory']=$this->Homemodel->listfootercategories();
$data['subcategories']=$this->Homemodel->getsubcategories();
$data['store']=$this->Homemodel->getstore();
$category = $this->Homemodel->getCategoryById($category_id); // Create this method if not present
$data['selected_category_name'] = $category ? $category['category_name'] : 'Products';
//  echo $category_id; echo "here"; exit;
$data['categories']=$this->Homemodel->listcategories();
$data['subcategories']=$this->Homemodel->getsubcategories();
$data['products'] = $this->Homemodel->getcategoryproducts($category_id);
$token= $this->input->cookie('guest_token');
$data['cart']= $this->Homemodel->cartproducts($token);
$data['ordertype'] = $this->session->userdata('order-type');
// print_r($data['ordertype']);
//  print_r($data['products']); exit;
$this->load->view('website/header',$data);
$this->load->view('website/productspage',$data);
$this->load->view('website/footer',$data);
}



//MARK: Contact us page
public function contact()
{
$this->render_website_category('website/contact');
}

//mark: Product details page
public function product()
{
$product_id = $this->input->post('product_id');
$token = $this->input->cookie('guest_token');
$data['cart']= $this->Cartmodel->cartproducts($token);
$data['productdetails']=$this->Homemodel->getproductdetails($product_id);
$this->render_website_category('website/productdetails',$data);
}

// MARK: get all product
public function getproducts()
{
$token = $this->input->cookie('guest_token');
$data['cart']= $this->Cartmodel->cartproducts($token);
$data['product']=$this->Homemodel->getproduct();
$this->render_website_category('website/product',$data);
}



//MARK:  Add Contact us page
public function addcontact(){
            $this->load->library('form_validation');
            $this->form_validation->set_error_delimiters('', '');  
            $this->form_validation->set_rules('contact_name', 'name', 'required');
            $this->form_validation->set_rules('contact_email', 'email', 'required');
            $this->form_validation->set_rules('contact_desc', 'description', 'required');
            $this->form_validation->set_rules('contact_phone', 'phone', 'required|regex_match[/^\d{10}$/]');



			if($this->form_validation->run() == FALSE) 
			{

                $response = [
					'success' => false,
					'errors' => [
					'contact_name' => form_error('contact_name'),
                    'contact_email' => form_error('contact_email'),
                    'contact_desc' => form_error('contact_desc'),
                    'contact_phone' => form_error('contact_phone'),
					]
				];
			
				echo json_encode($response);
			}
			else
			{
                $data = array(
                    'name' => $this->input->post('contact_name'),
                    'email' => $this->input->post('contact_email'),
                    'description' => $this->input->post('contact_desc'),
                    'phone_no' => $this->input->post('contact_phone'),
                );
                // print_r($data);exit;
                $this->Homemodel->insert_contact_details($data);
                echo json_encode(['success' => 'success']);
        } 
}



public function addusercheckout()
{        
        $total_amount = $this->input->post('total_amount');
        $order_type = $this->session->userdata('order-type');
        $user_id = $this->session->userdata('user_id');
        $name= $this->input->post('name');
        $phone= $this->input->post('phone');
        $address= $this->input->post('address');
        $email= $this->input->post('email');
        $total_amount = $this->input->post('total_amount');
        // print_r($order_type);

        $this->load->helper('cookie'); // ✅ Load cookie helper
        $token = $this->input->cookie('guest_token');
        if (!$token)
        {
        $token = bin2hex(random_bytes(8)); // 16-char token (not 32, unless you use 16 bytes)
        set_cookie('guest_token', $token, 3600 * 24 * 24); // 30 days
        }

        else
        {   
            
        // Determine name field based on order type
    
           

             //$this->db->insert('customers', $data);           
                $orderno = 'ORD' . date('dm') .strtoupper(substr($token, -2));   
              // $order_type = $this->Productmodel->getordertype($token);         
                $this->db->insert('orders', 
                [
                        'order_no'=> $orderno,
                        'customer_id'    => $user_id,
                        'total_amount'   => $total_amount,
                        'status'         => 0,
                        'order_date'     => date('Y-m-d H:i:s'),
                        'delivery_date'  => 0,
                        'payment_status' => 0,
                        'order_type'     =>$order_type,
                        'name'=>$name,
                        'store_id'=> 1,
                        'phone'=>$phone,
                        'shipping_charge'=>0,
                        'coupon_code'=>0,
                        'date'=>date('Y-m-d H:i:s')
                ]);
                     $order_id = $this->db->insert_id();
 
            $cart_items = $this->Cartmodel->cartitems($token);

            foreach ($cart_items as $item) 
            {
               $product_id = $item['product_id'];
               $quantity   = $item['quantity'];
               $price      = $item['product_price'];
               $amount     = $item['price'];

            $this->db->insert('order_items',
            [
             'order_id'     => $orderno,
             'product_id'   => $product_id,
             'quantity'     => $quantity,
             'price'   => $price,
             'amount'    => $amount,
             'total_price'  => $total_amount,
             'order_type'   => $order_type,
              'shipping_charge'=>0,
              'coupon_code'=>0,
              ]);


            $this->db->insert('store_stock',
            [
                'product_id' => $product_id,
                'tr_date' => date('Y-m-d '),
                'order_id' => $orderno,
                'ttype'=> 'SL',
                'pu_qty' => 0,
                'sl_qty'   => $quantity,
                 'created_by' => 0,
                 'created_date' => date('Y-m-d H:i:s'),
                 'modified_by' => 0,
                'modified_date' => date('Y-m-d H:i:s')
                
            ]);

            }

$cartitems = $this->Cartmodel->cartitems($token);


$this->session->unset_userdata('order-type');
$this->session->unset_userdata('user_id');
$this->db->where('guest_token', $token)->delete('cart');
delete_cookie('guest_token');
// ✅ 2. Create new guest token
$new_token = bin2hex(random_bytes(8));
$cookie = [
    'name'     => 'guest_token',
    'value'    => $new_token,
    'expire'   => 3600 * 24 * 30,
    'path'     => '/',
    'secure'   => TRUE,
    'httponly' => TRUE
];
$this->input->set_cookie($cookie); 
echo json_encode([
        'success' => 'success',
        'ordertype' => $order_type,
        'new_token' => $new_token,
        'message' => ' order placed successfully .',
    ]);

    
  
    

            


             
            

}

}




 public function handlePaymentResponse()
{
$order_type = $this->session->userdata('order-type');
$this->load->helper('cookie'); // ✅ Load cookie helper
$token = $this->input->cookie('guest_token');
//✅ Update status
$order_id = $this->input->post('order_id');
$status = $this->input->post('status');
    // Split the response using '|'
    $parts = explode('|', $status);
    $txn_status = strtolower(trim($parts[1] ?? ''));  // e.g., 'success', 'user aborted'
    if ($txn_status === 'success' && $order_id) 
    {
    $this->Homemodel->updatePaymentStatus($order_id);
    require 'PHPMailer/PHPMailer.php';
    require 'PHPMailer/SMTP.php';
    require 'PHPMailer/Exception.php';
    $mail = new PHPMailer\PHPMailer\PHPMailer(true);
    $totalQty = 0;
    $grandTotal = 0;
    $rows = '';
    $i = 1;

foreach ($cartitems as $item) 
{
    $lineTotal = $item['quantity'] * $item['price'];
    $totalQty  += $item['quantity'];
    $grandTotal += $lineTotal;

    $rows .= "
        <tr>
            <td>{$i}</td>
            <td>{$item['name']}</td>
            <td>{$item['quantity']}</td>
            <td>₹{$item['price']}</td>
            <td>₹{$lineTotal}</td>
        </tr>
    ";
    $i++;
}

    try 
{
    //  echo 'Sending mail...'; exit; 
        $mail->isSMTP();
        $mail->Host       = 'sg2plzcpnl505572.prod.sin2.secureserver.net';
        $mail->SMTPAuth   = true;
        $mail->Username   = 'info@woodsberg.com';
        $mail->Password   = 'opX3(57,a0Mm'; 
        $mail->SMTPSecure = 'ssl';
        $mail->Port       = 465;

        $mail->setFrom('info@woodsberg.com', 'Woodsberg');
        $mail->addAddress($customer_email); // ✅ Send to customer or admin
        $mail->isHTML(true);
        $mail->Subject = 'Order Confirmation - Woodsberg';

        $mail->Body = '
        <!DOCTYPE html>
        <html>
        <head>
        <style>
            body { font-family: Arial, sans-serif; }
            table { width:100%; border-collapse: collapse; margin-top:20px; }
            th, td { border:1px solid #ccc; padding:8px; text-align:center; }
            th { background:#f0f0f0; }
            .total { text-align:right; font-weight:bold; margin-top:15px; }
        </style>
        </head>
        <body>
        <h3>Thank you for your order!</h3>
        <p>Your order has been placed successfully. Order No: <b>'.$orderno.'</b></p>

        <table>
            <thead>
            <tr>
                <th>No.</th>
                <th>Product</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Total</th>
            </tr>
            </thead>
            <tbody>
            '.$rows.'
            </tbody>
        </table>

        <p class="total"> Grand Total: <b>₹'.number_format($grandTotal,2).'</b></p>
        </body>
        </html>';
        // <p>Your order has been placed successfully. Order No: <b>'.$orderno.'</b></p>';
        $mail->send();
        $mail_status = 'Mail sent successfully.';
} 
catch (Exception $e) 
{
  $mail_status = 'Mail Error: '.$mail->ErrorInfo;
}
   

    } 
}  



public function clearPaymentSession(){
$order_type = $this->session->userdata('order-type');
$this->load->helper('cookie'); // ✅ Load cookie helper
$token = $this->input->cookie('guest_token');
$this->session->unset_userdata('order-type');
$this->db->where('guest_token', $token)->delete('cart');
$this->db->where('guest_token', $token)->delete('wishlist');
delete_cookie('guest_token');
// ✅ 2. Create new guest token
$new_token = bin2hex(random_bytes(8));
$cookie = [
    'name'     => 'guest_token',
    'value'    => $new_token,
    'expire'   => 3600 * 24 * 30,
    'path'     => '/',
    'secure'   => TRUE,
    'httponly' => TRUE
];
$this->input->set_cookie($cookie);

echo json_encode([
    'success'   => 'success',
    'message'   => 'Payment session cleared successfully',
    'ordertype' => $order_type,
    'new_token' => $new_token
]);

// print_r($order_type);
}

}
?>