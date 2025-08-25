package com.cjc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.cjc.model.Book;
import com.cjc.service.BookService;
@Controller
public class BookController {

	public BookService service;

	public BookController(BookService service) {
		super();
		this.service = service;
	}
	
	@RequestMapping(value="/")
	public String landingPage() {
		return "index";
	}
	
	@RequestMapping(value="/AddBook")
	public String AddBooks(Model model) {
		model.addAttribute("book", new Book());
		return "addBook";
	}
	
	@RequestMapping(value="/viewBook")
	public String viewBooks(Model model) {
		List<Book> list=service.getAllBook();
		model.addAttribute("books", list);
		return "viewBooks";
	}
	@RequestMapping(value="/saveBook")
	public String saveBook(@ModelAttribute("book") Book book,Model model) {
		service.saveBook(book);
		model.addAttribute("msg", "Book Saved Successfully");
		return "index";
	}
	@RequestMapping(value="/editBook")
	public String editBooks(@RequestParam("id") int id,Model model) {
		Book book=service.getBookById(id);
		model.addAttribute("book", book);
		return "editBook";
	}
	
	@PostMapping(value="/updateBook")
	public String updateBook(@ModelAttribute("book") Book book) {
	    service.updateBook(book);
	    return "redirect:/viewBook";
	}
	
	
	@RequestMapping(value="/deleteBook")
	public String deleteBook(@RequestParam("id") int id,Model model) {
		service.deleteBook(id);
		
		return "redirect:/viewBook";
	}

	
	
	
	
    
}
