import 'dart:isolate';

/**Manage Books and Members.
Display book/member details.
Track book availability using getters/setters.
Use abstract classes for LibraryItem (Book/Magazine).
Use Builder class for creating books/members.
Use Callable class to search books by title.
Use Interface Borrowable to implement borrow/return actions.
Use Method overloading to display book info (title only, title+author, full info) */

//part of Abstract





//  Abstract Class for LibraryItem (this is the parent class)
abstract class LibraryItem {
  String title;
  bool _isAvailable = true;

  LibraryItem(this.title);

  //  Getters & Setters for availability
  bool get isAvailable => _isAvailable;//we use it ... to control on the state of this book
  set isAvailable(bool value) => _isAvailable = value;

  void displayDetails();
}

// Interface for Borrowable.. to show the points of the (borrow and return the book)
abstract class Borrowable {
  void borrowItem();
  void returnItem();
}

//  Book Class extending LibraryItem and implementing Borrowable
class Book extends LibraryItem implements Borrowable {
  String author;
//we use required to say that object cannot run without save this parameters
  Book({required String title, required this.author}) : super(title);//we use super when refers to the parent class

  @override
  //this is the method
  void displayDetails() {
    print("Book: $title, Author: $author , Available: $isAvailable");
  }

  //  Method Overloading (Simulated in Dart using optional parameters)
  void showInfo({bool showAuthor = false, bool showFull = false}) {
    if (showFull) {
      print("Full Info: [Title: $title, Author: $author, Status: ${isAvailable ? 'Available' : 'Borrowed'}]");
    } else if (showAuthor) {
      print("Title: $title, Author: $author");
    } else {
      print("Title: $title");
    }
  }


  //the part of overriding
  @override
  void borrowItem() {
    if (isAvailable) {
      isAvailable = false;
      print("Success: You borrowed '$title'.");
    } else {
      print("Error: '$title' is already borrowed.");
    }
  }

  @override
  void returnItem() {
    isAvailable = true;
    print("Success: You returned '$title'.");
  }
}

//  Builder Class for creating Books
// we use the builder for make the procession of making the book by simply and clean way
class BookBuilder {
  String? _title;//this is private variables
  String? _author;//and this too


  //this is method inside class name
  BookBuilder setTitle(String title) {//we use title as a parameters
    _title = title;
    return this;
  }

  BookBuilder setAuthor(String author) {//this another method for the same class name
    _author = author;
    return this;
  }

  Book build() {
    return Book(title: _title ?? "Unknown", author: _author ?? "Unknown");//we make the it nullable
  }
}

//  Callable Class to search books by title
class BookSearch {
  List<Book> books;//we make list called(books)
  BookSearch(this.books);//we need to acces the list name.
    Book? call(String title) {//we link the two method ... that  call() and build()
    return books.firstWhere(
      (b) => b.title.toLowerCase() == title.toLowerCase(),
      orElse: () => throw Exception("Book not found"),
    );
  }
}


//this is part of make the objects
void main() {
  // Using Builder to create books...
  //make two objects that contains on more than on method
  var book1 = BookBuilder().setTitle("Dart OOP").setAuthor("Manus").build();
  var book2 = BookBuilder().setTitle("Flutter Guide").setAuthor("Google").build();
  
  List<Book> myLibrary = [book1, book2];

  // Using Callable class to search
  var search = BookSearch(myLibrary);
  
  print("--- Library System Demo ---");

  /**The (BookSearch) made when you cannot fint the book it run out (wrong) 
   * -for this reason we use try and catch to make sure that when user search about book in not found show for her(Book not found)
   * instead of the program turn off automatically
  */


  //I use this way to tell user if happened any problem tell me, after that i return this about catch
  try {
    var foundBook = search("Dart OOP");
    
    // Method Overloading Demo
    print("\n1. Displaying Info (Overloading Demo):");
    foundBook?.showInfo(); // Title only
    foundBook?.showInfo(showAuthor: true); // Title + Author
    foundBook?.showInfo(showFull: true); // Full info

    // Borrowing Demo (Interface & Getters/Setters)
    print("\n2. Borrowing Process:");
    foundBook?.borrowItem();
    print("Current Availability: ${foundBook?.isAvailable}");
    foundBook?.returnItem();

    //I try to use modern ways about searching on more than source to improve my skill and my code ... that's why i use the try and catch methods>>
    //from chat gpt & Manus.mi after i make the task and improve from her about this sources... 
    

    
    //This way used when making the problem and say for her print this parameters and don't turn off the application
  } catch (e) {
    print(e);
  }
}
