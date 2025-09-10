<?php class Settings extends My_Controller {

public function __construct() 
{   
    parent::__construct();
    $this->load->model('admin/Productmodel');
    $this->load->model('admin/Commonmodel');
    $this->load->model('admin/Storemodel');
    $this->load->model('Homemodel');
    $this->load->model('Cartmodel');

}

public function index()
{
  $this->render_admin_header('admin/settings');
}

//MARK: Banner view page
public function banner()
{
    $data['banners']=$this->Commonmodel->listbanner();
    $this->render_admin_header('admin/catalog/banner',$data);
}

//MARK: Slider view page

public function slider()
{

    $data['slider']=$this->Productmodel->listslider();
     $this->render_admin_header('admin/catalog/slider',$data);
}

//MARK: Retailer view page
public function dealer()
{
     $data['dealer']=$this->Productmodel->listdealer();
     $this->render_admin_header('admin/catalog/dealer',$data);
}


//MARK: View Orders

public function vieworders()
{
$order_id=$this->input->post('hidden_order_id');
$token= $this->input->cookie('guest_token');
// print_r($order_id);
$orderdetails=$this->Productmodel->vieworder($order_id);
//  $customerdetails= $this->db->where('user_token', $token)->get('customers')->row_array();
//  print_r($customerdetails);
// print_r($orderdetails);
$html = '';
$total_price = 0;
foreach ($orderdetails as $item) 
{
    $html .= '<tr>';
     $html .= '<td><img src="' . base_url('uploads/product/' . $item['image']) . '" alt="Product Image" width="80" height="80"></td>';
    $html .= '<td>' . htmlspecialchars($item['product_name']) . '</td>';
    $html .= '<td>' . htmlspecialchars($item['quantity']) . '</td>';
    $html .= '<td>'.htmlspecialchars($item['amount']) . '</td>';
    $html .= '<td>' . htmlspecialchars($item['price']) . '</td>';
    $html .= '</tr>';
    $total_price = $item['total_price'];
    $shipping_charge = $item['shipping_charge'] ?? '';
    $coupon_code = $item['coupon_code'] ?? '';   
}
echo json_encode(['success' => 'success',  'html' => $html, 'total_price'=> $total_price, 'shipping_charge'=> $shipping_charge, 'coupon_code'=> $coupon_code]);

}

//MARK: Add Slider
public function addslider()
{
    $this->load->library('form_validation');
    $this->form_validation->set_error_delimiters('', '');  
if (empty($_FILES['slider_photo']['name'])) 
    {
     $this->form_validation->set_rules('slider_photo', 'Image', 'required');
           
    }
    $this->form_validation->set_rules('slider_title', 'Title', 'required');
    $this->form_validation->set_rules('slider_subtitle', 'SubTItle', 'required');
    if($this->form_validation->run() == FALSE) 
{

    $response = [
	 'success' => false,
	 'errors' => 
    [
	 'slider_title' => form_error('slider_title'),
     'slider_subtitle' => form_error('slider_subtitle'),
     'slider_photo' => form_error('slider_photo'),
	]
	];		
	echo json_encode($response);
}
else
{
    $this->load->library('upload');
    $this->load->library('image_lib');               
    $upload_images = [];            
if (!empty($_FILES['slider_photo']['name'])) 
{
    $config['upload_path']   = './uploads/slider/';
    $config['allowed_types'] = 'jpg|jpeg|png|webp';
    $config['file_name']     =  $_FILES['slider_photo']['name'];        
    $this->upload->initialize($config);          
    if ($this->upload->do_upload('slider_photo')) 
{
    $upload_data = $this->upload->data();
     // Resize image
    $resize['image_library']  = 'gd2';
    $resize['source_image']   = $upload_data['full_path'];
    $resize['maintain_ratio'] = TRUE;
    $resize['width']          = 500;
    $resize['height']         = 500;
    $this->image_lib->initialize($resize);
    $this->image_lib->resize();
     $this->image_lib->clear();     
    // After upload loop...
    $category_img = isset($upload_images[1]) ? $upload_images[1] : null;
    $category_img = $upload_data['file_name']; // from upload result
}
} 
else 
{
$upload_images[1] = $this->input->post('imagehidden1'); // fallback if needed
}
                

    $data = array
    (
        'title' => $this->input->post('slider_title'),
        'description' => $this->input->post('slider_subtitle'),
        'image' => $category_img,
    );
    $this->Productmodel->insert_slider_translation($data);
    echo json_encode(['success' => 'success']);
              
}

}

//MARK: Edit Slider
public function editslider()
{
        $slider_id=$this->input->post('id');
        $edit_slider=$this->Productmodel->get_slider_by_id($slider_id);   
        if (!$edit_slider || !is_array($edit_slider)) 
        {
            echo json_encode([
                'success' => false,
                'message' => 'Invalid enquiry_details data.'
            ]);
            return;
        }
        $result = [
            'title' => $edit_slider['title'],
            'description' => $edit_slider['description'], //If admin store id default 0 
            'image' => $edit_slider['image'],
        ];

        // print_r($result); exit;
        echo json_encode([
            'success' => 'success',
            'data' => $result
        ]);
}

//MARK: Update Slider
public function updateslider()
{
    $id=$this->input->post('hidden_slider_id'); 
        // echo $id;exit;
    $this->load->library('form_validation'); 
    $this->form_validation->set_error_delimiters('', '');    
    $this->form_validation->set_rules('slider_title', 'title', 'required');
    $this->form_validation->set_rules('slider_subtitle', 'Subtitle', 'required');
if ($this->form_validation->run() == FALSE) 
{
    $response = [
        'success' => false,
        'errors' => [
        'slider_title' => form_error('slider_title'),
        'slider_subtitle' => form_error('slider_subtitle'),
            // 'userfile' => form_error('userfile'),
        ]
    ];
    echo json_encode($response);
}
else
{
    $this->load->library('upload');
    $this->load->library('image_lib');
    
    $upload_images = [];
    
    if (!empty($_FILES['slider_photo']['name'])) 
    {
        $config['upload_path']   = './uploads/slider/';
        $config['allowed_types'] = 'jpg|jpeg|png|webp';
        $config['file_name']     = $_FILES['slider_photo']['name'];
    
        $this->upload->initialize($config);
    
        if ($this->upload->do_upload('slider_photo')) 
        {
            $upload_data = $this->upload->data();

            $old_image = $this->input->post('existing_slider_photo');

            if($old_image) 
            {
                unlink(FCPATH . 'uploads/slider/' . $old_image);
            }
    
            // Resize image
            $resize['image_library']  = 'gd2';
            $resize['source_image']   = $upload_data['full_path'];
            $resize['maintain_ratio'] = TRUE;
            $resize['width']          = 500;
            $resize['height']         = 500;
            $this->image_lib->initialize($resize);
            $this->image_lib->resize();
            $this->image_lib->clear();
    
          // After upload loop...
          $slider_image = $upload_data['file_name']; // ✅ Correct string
        }
    } 
    else 
    {
        $slider_image = $this->input->post('existing_slider_photo'); // ✅ Also a string now
    }
    
    $data = array(
        'title' => $this->input->post('slider_title'),
        'description' => $this->input->post('slider_subtitle'),
        'image' => $slider_image,
    );
    $this->Productmodel->update_slider($id, $data);
    echo json_encode(['success' => 'success','data'=>$data]);
}

}

//MARK: Delete Slider

public function deleteslider()
{
$id=$this->input->post('id');
$slider_details = $this->Commonmodel->get_slider_details_by_id($id);
unlink('./uploads/slider/'.$slider_details->image);
$this->Commonmodel->delete_record('slider', ['id' => $id]);
echo json_encode(['success' => 'success']);
}





//MARK:Add Dealer
public function adddealer()
{
            $this->load->library('form_validation');
            $this->form_validation->set_rules('dealer_name', 'name', 'required');
            $this->form_validation->set_rules('dealer_address', 'address', 'required');
            $this->form_validation->set_rules('dealer_phone', 'phone', 'required|regex_match[/^\d{10}$/]');
            $this->form_validation->set_rules('dealer_email', 'email', 'required|valid_email');
            $this->form_validation->set_rules('dealer_username', 'username', 'required');
             $this->form_validation->set_rules('dealer_password', 'password', 'required');

		if($this->form_validation->run() == FALSE) 
			{

                $response = [
					'success' => false,
					'errors' => [
					'dealer_name' => form_error('dealer_name'),
                    'dealer_address' => form_error('dealer_address'),
                    'dealer_phone' => form_error('dealer_phone'),
                    'dealer_email' => form_error('dealer_email'),
                    'dealer_username' => form_error('dealer_username'),
                    'dealer_password' => form_error('dealer_password'),
					]
				];
			
				echo json_encode($response);
			}
			else
			{
			    
			    
                $data = array(
                    'name' => $this->input->post('dealer_name'),
                    'address' => $this->input->post('dealer_address'),
                    'phone_number'=> $this->input->post('dealer_phone'),
                    'email' => $this->input->post('dealer_email'),
                    'username' =>$this->input->post('dealer_username'),
                    'password' => md5($this->input->post('dealer_password')),
                );
                // print_r($data);exit;
                $this->Productmodel->insert_dealer($data);
                echo json_encode(['success' => 'success']);
        } 
}



public function deletedealer()
{
$id=$this->input->post('id');
$dealer_details = $this->Commonmodel->get_dealer_details_by_id($id);
$this->Commonmodel->delete_record('dealer', ['id' => $id]);
echo json_encode(['success' => 'success']);
}



//MARK: Edit Banner Images
public function editbanner()
{
        $banner_id=$this->input->post('id');
        $edit_banner=$this->Productmodel->get_banner_by_id($banner_id);   
        if (!$edit_banner || !is_array($edit_banner)) 
        {
            echo json_encode([
                'success' => false,
                'message' => 'Invalid enquiry_details data.'
            ]);
            return;
        }
        $result = [
            'id' => $edit_banner['id'],
            'slider_banner_image' => $edit_banner['slider_banner_image'], //If admin store id default 0 
            'offer_image_1' => $edit_banner['offer_image_1'],
            'offer_image_2' => $edit_banner['offer_image_2'],
        ];

        // print_r($result); exit;
        echo json_encode([
            'success' => 'success',
            'data' => $result
        ]);
}

//MARK: Update Banner Images
public function updatebanner()
{
$id = $this->input->post('id');
$datatype = $this->input->post('datatype'); 
if (!empty($_FILES['file']['name'])) {
    // Upload Config
    $config['upload_path']   = './uploads/banner/';
    $config['allowed_types'] = 'jpg|jpeg|png|gif';
    $config['max_size']      = 20480; // 20 MB
    $config['file_name']     = $_FILES['file']['name'];
    $this->load->library('upload');
    $this->upload->initialize($config);

    if ($this->upload->do_upload('file')) {
        $uploadData = $this->upload->data();
        $filename   = $uploadData['file_name'];
        // Resize image
        $this->load->library('image_lib');
        $resize['image_library']  = 'gd2';
        $resize['source_image']   = $uploadData['full_path'];
        $resize['maintain_ratio'] = TRUE;
        $resize['width']          = 500;
        $resize['height']         = 500;
        $this->image_lib->initialize($resize);
        $this->image_lib->clear();

        // Update database
        $this->db->where('id', $id);
        $this->db->update('bannerimages', [$datatype => $filename]);
        echo json_encode(['success' => 'success','file' => $filename]);
    } else {
        echo json_encode([
            'success' => false,
            'error'   => strip_tags($this->upload->display_errors())
        ]);
    }
} else {
    echo json_encode(['success' => false, 'error' => 'No file selected']);
}

}







public function contactus(){
$controller = $this->router->fetch_class(); // Gets the current controller name
    $method = $this->router->fetch_method();   // Gets the current method name
    $data['controller'] = $controller;
    $logged_in_store_id = $this->session->userdata('logged_in_store_id'); //echo $logged_in_store_id;exit;
    $role_id = $this->session->userdata('roleid'); // Role id of logged in user
    $user_id = $this->session->userdata('loginid'); // Loged in user id
    $store_details = $this->Commonmodel->get_admin_details_by_store_id($user_id);
    //  print_r($store_details);exit;
    $data['Name'] = $store_details->Name;
    // print_r($data['Name']);exit;
    // $data['userAddress'] = $store_details->userAddress;
    $data['support_no'] = $store_details->UserPhoneNumber;
    $data['support_email'] = $store_details->userEmail;  
    $data['contactus']=$this->Productmodel->listcontactus();
    // print_r($data['contactus']);
     $this->load->view('admin/includes/header',$data);
    $this->load->view('admin/catalog/contactus',$data);
    $this->load->view('admin/includes/footer',$data);  
}

//MARK: Delete contact

public function deletecontact()
{
$id=$this->input->post('id');
$this->Commonmodel->delete_record('contact', ['id' => $id]);
echo json_encode(['success' => 'success']);
}


}