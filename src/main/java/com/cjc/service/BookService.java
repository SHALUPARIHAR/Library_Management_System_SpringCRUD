package com.cjc.service;

import java.util.List;

import com.cjc.model.Book;

public interface BookService {
     public void addBook(String BookName);
     
     List<Book> getAllBook();

	public void saveBook(Book book);

	public Book getBookById(int id);

	public Book updateBook(Book book);
    
	public void deleteBook(int id);
}
