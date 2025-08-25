package com.cjc.service;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cjc.model.Book;
import com.cjc.respository.BookRespository;

@Service
public class BookServiceImpl implements BookService{
	
	private BookRespository respository;
	
	@Autowired
    public BookServiceImpl(BookRespository respository) {
		super();
		this.respository = respository;
	}

	public void addBook(String BookName) {
         System.out.println("Book Added:"+BookName);
    }
    
    public List<Book> getAllBook() {
    	
    	return respository.getAllBook();
    }
    public void saveBook(Book book) {
    	respository.saveBook(book);
    	
    }
    public Book getBookById(int id) {
    	
    	return respository.getBookbyId(id);
    }
    
   public Book updateBook(Book book) {
	return respository.updateBook(book);
}
   public void deleteBook(int id) {
	  respository.deleteBook(id);
	
}
    
}
