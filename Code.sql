-- Library System schema

CREATE TABLE publishers (
  publisher_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  address TEXT,
  phone VARCHAR(20),
  email VARCHAR(255)
);

CREATE TABLE authors (
  author_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  birth_date DATE,
  bio TEXT
);

CREATE TABLE books (
  book_id SERIAL PRIMARY KEY,
  isbn VARCHAR(13) UNIQUE,
  title VARCHAR(255) NOT NULL,
  publisher_id INT REFERENCES publishers(publisher_id) ON DELETE SET NULL,
  publication_year INT,
  language VARCHAR(50),
  pages INT,
  summary TEXT
);

CREATE TABLE book_copies (
  copy_id SERIAL PRIMARY KEY,
  book_id INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
  barcode VARCHAR(50) UNIQUE,
  acquisition_date DATE,
  status VARCHAR(20) NOT NULL DEFAULT 'available',
  location VARCHAR(100)
);

CREATE TABLE members (
  member_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE,
  phone VARCHAR(20),
  address TEXT,
  join_date DATE DEFAULT CURRENT_DATE,
  membership_type VARCHAR(50)
);

CREATE TABLE staff (
  staff_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  email VARCHAR(255) UNIQUE,
  role VARCHAR(50)
);

CREATE TABLE loans (
  loan_id SERIAL PRIMARY KEY,
  copy_id INT NOT NULL REFERENCES book_copies(copy_id),
  member_id INT NOT NULL REFERENCES members(member_id),
  staff_id INT REFERENCES staff(staff_id),
  loan_date DATE NOT NULL DEFAULT CURRENT_DATE,
  due_date DATE NOT NULL,
  return_date DATE,
  fine_amount NUMERIC(10,2) DEFAULT 0,
  CHECK (due_date >= loan_date)
);

CREATE TABLE reservations (
  reservation_id SERIAL PRIMARY KEY,
  book_id INT NOT NULL REFERENCES books(book_id),
  member_id INT NOT NULL REFERENCES members(member_id),
  reserved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

CREATE TABLE book_authors (
  book_id INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
  author_id INT NOT NULL REFERENCES authors(author_id) ON DELETE CASCADE,
  author_order INT,
  PRIMARY KEY (book_id, author_id)
);

CREATE TABLE book_categories (
  book_id INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
  category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
  PRIMARY KEY (book_id, category_id)
);

-- indexes
CREATE INDEX idx_books_title ON books (title);
CREATE INDEX idx_members_email ON members (email);
CREATE INDEX idx_loans_member ON loans (member_id);
CREATE INDEX idx_bookcopies_barcode ON book_copies (barcode);
