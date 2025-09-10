<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class MY_Controller extends CI_Controller {

    public function __construct() {
        parent::__construct();
    }

    /* Common render function */
    public function render_admin_header($view, $data = []) {
		$controller = $this->router->fetch_class(); /* Gets the current controller name */
		$method = $this->router->fetch_method();    /* Gets the current method name */
		$data['controller'] = $controller;
		$data['Clientscount']=$this->Commonmodel->Clientscount();
		$logged_in_store_id = $this->session->userdata('logged_in_store_id');   
		$role_id = $this->session->userdata('roleid');  /* Role id of logged in user */
		$user_id = $this->session->userdata('loginid');  /* Loged in user id */
        $store_details = $this->Commonmodel->get_admin_details_by_store_id($user_id);
        $data['Name'] = $store_details->Name;
        $data['support_no'] = $store_details->UserPhoneNumber;
        $data['support_email'] = $store_details->userEmail;
		$this->load->view('admin/includes/header',$data);
         $this->load->view('admin/includes/owner-dashboard',$data);
		$this->load->view($view, $data);
	    $this->load->view('admin/includes/footer',$data);
    }


    public function render_website_header($view, $data = []) {
        $data['categories']=$this->Homemodel->listcategories();
        $data['subcategories']=$this->Homemodel->getsubcategories();
        $data['slider']=$this->Homemodel->getslider();
        $data['bannerimages']=$this->Homemodel->getbannerimage();
        // print_r($data['bannerimages']);
        $data['store']=$this->Homemodel->getstore();
        $this->load->view('website/header', $data);
        $this->load->view('website/slider', $data);
        $this->load->view($view, $data); 
        $this->load->view('website/footer', $data);
}

    public function render_website_category($view, $data = []) {
        $data['categories']=$this->Homemodel->listcategories();
        $data['subcategories']=$this->Homemodel->getsubcategories();
        $data['slider']=$this->Homemodel->getslider();
        $data['bannerimages']=$this->Homemodel->getbannerimage();
        $data['store']=$this->Homemodel->getstore();
        $this->load->view('website/header', $data);
        $this->load->view($view, $data); 
        $this->load->view('website/footer', $data);
}
    }