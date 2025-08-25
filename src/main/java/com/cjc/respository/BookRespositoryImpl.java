package com.cjc.respository;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.cjc.model.Book;


@Repository
public class BookRespositoryImpl implements BookRespository{
	
	
	private SessionFactory sf;
	
	@Autowired
	public BookRespositoryImpl(SessionFactory sf) {
		super();
		this.sf = sf;
	}
	public void addBook(Book book) {
		Session session=sf.openSession();
		Transaction tx = session.beginTransaction();
		session.save(book);
		tx.commit();
	}
	public List<Book> getAllBook() {
		Session session=sf.openSession();
		String hql="from Book";
		Query query = session.createQuery(hql);
		List<Book> books=query.getResultList();
		return books;
	}
	
	public void saveBook(Book book) {
		Session session=sf.openSession();
		Transaction tx=session.beginTransaction();
		session.save(book);
		tx.commit();
	
	}
	public Book getBookbyId(int id) {
		Session session=sf.openSession();
		Book book=session.get(Book.class, id);
		return book;
		
	}
	 public Book updateBook(Book book) {
		 Session session = sf.openSession();
		    Transaction tx = session.beginTransaction();
		    session.update(book);
		    tx.commit();
			return book;
	}
	 public void deleteBook(int id) {
		Session session = sf.openSession();
		Transaction tx=session.beginTransaction();
		Book book=session.get(Book.class, id);
		if(book !=null) {
			session.delete(book);
		}
		tx.commit();
		session.close();
	}

}
