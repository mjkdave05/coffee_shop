Core App Screens

Home Screen

Top AppBar with logo and cart icon

Featured coffee banner carousel

Categories section (e.g., Espresso, Latte, Cappuccino, Pastries)

Popular coffees list (card layout with image, name, rating, price, and "Add to Cart" button)

Menu Screen

Filterable list/grid of available coffees and snacks

Search bar at the top

Coffee item cards with images, short descriptions, and price

Product Details Screen

Large image of the selected coffee

Name, description, rating, and size options (Small/Medium/Large)

Add to Cart button (gold or cream gradient)

Smooth hero animation from list → details view

Cart Screen

List of selected items with quantity stepper and total price

Checkout button with subtle coffee-brown gradient

“Empty Cart” illustration if no items

Checkout / Payment Screen

Form for delivery details

Payment method selection

Order summary and confirmation

Order Success Screen

Animated coffee cup icon

Text: “Your coffee is on the way!”

Button to return to Home

Profile Screen

User info (name, email, avatar)

Order history list

Settings, Logout

💾 Models

CoffeeModel: id, name, description, image, price, category, rating

CartItemModel: coffee, quantity

UserModel: id, name, email, avatar

⚙️ ViewModels

HomeViewModel: Fetch featured and popular coffees

MenuViewModel: Handle category filtering and search

CartViewModel: Manage cart operations and totals

CheckoutViewModel: Handle order submission

SplashViewModel: Manage progress animation and navigation timing

🎨 UI Design Notes

Use RoundedRectangleBorder with soft corners (borderRadius: 20)

Buttons with coffee-brown gradient (#4B2E05 → #6F4E37)

Use elegant typography (Poppins, Montserrat, or Raleway)

Subtle drop shadows and elevation for cards

Consistent padding (EdgeInsets.symmetric(horizontal: 16, vertical: 8))

🔊 Animations & Effects

Splash screen: smooth fade-in/fade-out + progress bar animation

Coffee list: fade and slide animations on load

Button presses: slight scale effect

Page transitions: smooth fade or slide

🔧 Additional Features (Optional Enhancements)

Dark mode with slightly darker coffee tones

Favorites feature (heart icon on product cards)

Persistent cart (using shared_preferences or Hive)

Order tracking screen with map visualization