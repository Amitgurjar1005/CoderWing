package com.example.demo;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class MyController {

   
    @Autowired
    private ProductRepository repo1;
   

 
    //main method for project start
    @GetMapping("/addProduct")
    public String showAddProductForm() {
        return "Product";
    }


    @GetMapping("/saveProduct")
    public String Product(@ModelAttribute("p") Product data, Model model) {
    	  repo1.save(data);
          model.addAttribute("productid",data.getProductId());
        return "savereponse"; // resolves to /WEB-INF/views/DataSubmit.jsp
    }
    
    
    @GetMapping("/viewProducts")
    public String viewProducts(Model model) {
        // Fetch all products from database
        List<Product> products = repo1.findAll();

        // Add to model
        model.addAttribute("products", products);

        // JSP page to display products
        return "viewproduct"; // maps to /WEB-INF/jsp/viewProducts.jsp
    }
    
    @GetMapping("/deleteProduct")
    public String deleteProduct(@RequestParam("id") Long id) {
        repo1.deleteById(id);
        return "redirect:/viewProducts"; // refresh table after delete
    }
    
  
    

    @GetMapping("/updateProduct")
    public String showUpdateProductForm(@RequestParam("id") Long id, Model model) {
        Product product = repo1.findById(id).orElse(null); // safer than getById
        model.addAttribute("p", product);
        return "updateProduct"; // JSP page
    }
    @PostMapping("/updateProduct")
    public String updateProduct(@ModelAttribute("p") Product data) {
        repo1.save(data); // save updated product
        return "redirect:/viewProducts"; // redirect to table
    }

 
    
 // Show update form
  
}
