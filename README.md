# flutter_task

A new Flutter project.

## Getting Started


### 1- prompt:
Create this screen for me and the elements are read from a model containing (name, price, image, quantity and a variable to determine what is in the favorites or not) and use Cubit as state management. I want the exact same design?

### Response Ai:
To implement the requested screen with the exact design and functionality, I will:
Define a model class Product with fields: name, price, image, quantity, and isFavorite.
Create a Cubit to manage the state of the product list, including quantity changes and favorites.
Build the UI with:
An AppBar with Arabic title and search icon.
A horizontal list of filter chips (categories).
A grid of product cards showing image, name, price, quantity controls, and favorite toggle.
A bottom bar showing total price and a button to view the cart.
Ensure the UI supports right-to-left layout for Arabic.
Use the provided images and text styling to match the screenshot.
Here is the complete implementation:

and send met to code

Note:
You need to add the product images and the Burger King logo to your project under assets/images/ and declare them in pubspec.yaml.
The UI uses right-to-left directionality for Arabic text and layout.
The Cubit manages product quantities, favorites, and category selection.
The bottom bar shows the total price and a button labeled "عرض السلة" with a back arrow icon on the right side, matching the screenshot.
If you want, I can also provide the pubspec.yaml snippet for assets and dependencies.


### 2- prompt:
What are the requirements for databases using a local database using SQLite? How can I add the supporters? They are added at the beginning when creating the DB, which is the data present in the model.

### Response Ai:
To use a local SQLite database in your Flutter app for storing and managing your Product data, here are the key requirements and steps:
Requirements for using SQLite in Flutter:
Add dependencies: Use the sqflite package for SQLite database operations and path_provider to get the database file path.
Define database schema: Create tables matching your model fields.
Initialize the database: Open/create the database and create tables if they don't exist.
Insert initial data: Insert your initial products into the database when the DB is created.
CRUD operations: Implement create, read, update, and delete operations to manage products.
Integrate with Cubit: Load data from the database into Cubit's state and update DB on state changes.

How to add initial data (supporters) when creating the database:
In the onCreate callback of the database initialization, insert your initial products into the products table.
This ensures the data is present from the start.

Example implementation outline:
Add dependencies in pubspec.yaml:
Create a DatabaseHelper class to manage DB operations:
Modify your ProductCubit to load products from the database on initialization and update DB on changes:
Provide the DatabaseHelper instance when creating the Cubit:

Summary:
Use sqflite and path_provider packages.
Create a database and products table with fields matching your model.
Insert initial products in the onCreate callback.
Load products from DB into Cubit state on startup.
Update the DB whenever product quantity or favorite status changes.
This approach ensures your app data persists locally and initializes with your model's initial data. Let me know if you want me to generate the full updated code with DB integration!


## 📸 Screenshot to App

<p align="center">
  <img src="assets/images/screen1.jpg" width="200"/>
  <img src="assets/images/screen2.jpg" width="200"/>
  <img src="assets/images/screen3.jpg" width="200"/>
  <img src="assets/images/screen4.jpg" width="200"/>

</p>