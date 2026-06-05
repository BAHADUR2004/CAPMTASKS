
using { my.bookshop as db } from '../libraryqs/db/schema';

service AdminService @(path: '/admin') {

    // Books
    entity Books as projection on db.Books;

    // Authors
    entity Authors as projection on db.Authors;

    // Reviews
    entity Reviews as projection on db.Reviews;

}
