# 🛍️ Khan Store - Complete E-commerce Platform

A full-featured e-commerce website built with Node.js, Express, and vanilla JavaScript. Designed specifically for the Pakistani market with local payment methods and PKR currency support.

## ✨ Features

### 🏪 Store Features
- **Complete Product Catalog** - 20+ products across 5 categories
- **Advanced Search & Filtering** - Find products quickly
- **Shopping Cart System** - Full cart management with local storage
- **User Authentication** - Login/Register with JWT
- **Pakistani Payment Methods** - EasyPaisa, JazzCash, Bank Transfer, COD
- **PKR Currency** - All prices in Pakistani Rupees
- **Responsive Design** - Works on all devices
- **Smooth Animations** - Enhanced user experience

### 🎨 Technical Features
- **Node.js Backend** - Express.js server with REST APIs
- **No Database Required** - Demo mode with sample data
- **Bootstrap 5** - Modern responsive UI
- **Vanilla JavaScript** - No framework dependencies
- **Cross-Platform** - Works on Windows, Ubuntu, macOS

## 🚀 Quick Start

### Windows
```bash
npm install
npm run dev
```

### Ubuntu/Linux
```bash
chmod +x install.sh
./install.sh
./run-ubuntu.sh
```

### Manual Setup
```bash
npm install
node backend/server-simple.js
```

Visit: `http://localhost:5000`

## 🐧 Ubuntu Installation Guide

### Prerequisites
- Ubuntu 18.04 or later
- Node.js 16+ and npm

### Quick Ubuntu Setup
1. **Download the project**
   ```bash
   # Copy project files to Ubuntu
   cd khan-store
   ```

2. **Run installation**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Start the store**
   ```bash
   ./run-ubuntu.sh
   ```

### Ubuntu-Specific Features
- ✅ Full Ubuntu compatibility
- ✅ Service integration ready
- ✅ Proper file permissions
- ✅ Firewall configuration
- ✅ External network access

### Payment Methods
- **EasyPaisa** - Mobile wallet payments
- **JazzCash** - Mobile wallet payments  
- **Bank Transfer** - Direct bank account transfers
- **Cash on Delivery (COD)** - Pay when you receive

## Technology Stack

### Backend
- Node.js
- Express.js
- MongoDB with Mongoose
- JWT for authentication
- Multer for file uploads
- bcryptjs for password hashing
- dotenv for environment variables

### Frontend
- HTML5, CSS3, JavaScript (ES6+)
- Bootstrap 5 for responsive design
- Font Awesome for icons
- Fetch API for HTTP requests

## Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- Git

### 1. Clone the Repository
```bash
git clone <repository-url>
cd khan
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Environment Configuration
Create a `.env` file in the root directory:
```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/khan_ecommerce
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
```

### 4. Database Setup
Make sure MongoDB is running on your system. The application will automatically create the database and collections.

### 5. Create Admin User (Optional)
You can create an admin user by registering normally and then updating the user role in the database:
```javascript
// In MongoDB shell or GUI tool
db.users.updateOne(
  { email: "admin@khanstore.pk" },
  { $set: { role: "admin" } }
)
```

### 6. Start the Application

#### Development Mode (with nodemon)
```bash
npm run dev
```

#### Production Mode
```bash
npm start
```

The application will be available at `http://localhost:5000`

## Project Structure

```
khan/
├── backend/
│   ├── middleware/
│   │   ├── authMiddleware.js
│   │   └── errorHandler.js
│   ├── models/
│   │   ├── User.js
│   │   ├── Product.js
│   │   └── Order.js
│   ├── routes/
│   │   ├── userRoutes.js
│   │   ├── productRoutes.js
│   │   ├── orderRoutes.js
│   │   └── paymentRoutes.js
│   └── server.js
├── frontend/
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   ├── config.js
│   │   ├── utils.js
│   │   ├── auth.js
│   │   ├── api.js
│   │   └── main.js
│   ├── images/
│   │   └── products/
│   ├── index.html
│   ├── login.html
│   └── register.html
├── package.json
├── .env
└── README.md
```

## API Endpoints

### Authentication
- `POST /api/users/register` - Register new user
- `POST /api/users/login` - User login
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile

### Products
- `GET /api/products` - Get all products (with filters)
- `GET /api/products/:id` - Get single product
- `GET /api/products/featured` - Get featured products
- `GET /api/products/categories` - Get product categories
- `POST /api/products` - Create product (Admin only)
- `PUT /api/products/:id` - Update product (Admin only)
- `DELETE /api/products/:id` - Delete product (Admin only)

### Orders
- `POST /api/orders` - Create new order
- `GET /api/orders/my-orders` - Get user orders
- `GET /api/orders/:id` - Get single order
- `PUT /api/orders/:id/cancel` - Cancel order

### Payments
- `GET /api/payments/methods` - Get payment methods
- `POST /api/payments/easypaisa` - Process EasyPaisa payment
- `POST /api/payments/jazzcash` - Process JazzCash payment
- `POST /api/payments/bank-transfer` - Process bank transfer
- `POST /api/payments/cod` - Process COD order

### Cart & Wishlist
- `GET /api/users/cart` - Get user cart
- `POST /api/users/cart` - Add to cart
- `PUT /api/users/cart/:productId` - Update cart item
- `DELETE /api/users/cart/:productId` - Remove from cart
- `GET /api/users/wishlist` - Get wishlist
- `POST /api/users/wishlist/:productId` - Add to wishlist
- `DELETE /api/users/wishlist/:productId` - Remove from wishlist

## Configuration

### Payment Methods
The application includes demo implementations for Pakistani payment methods:

1. **EasyPaisa**: Mock implementation for mobile wallet payments
2. **JazzCash**: Mock implementation for mobile wallet payments
3. **Bank Transfer**: Manual verification system
4. **Cash on Delivery**: Direct order confirmation

For production, integrate with actual payment gateway APIs.

### File Uploads
Product images are stored in `frontend/images/products/` directory. Configure the upload path in the environment variables.

### Email Configuration (Optional)
Set up email configuration in `.env` for order confirmations and notifications:
```env
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_app_password
```

## Security Features

- JWT-based authentication
- Password hashing with bcrypt
- Input validation and sanitization
- CORS protection
- Environment variable protection
- Admin role-based access control

## Deployment

### Heroku Deployment
1. Create a Heroku app
2. Set environment variables in Heroku
3. Connect MongoDB Atlas
4. Deploy using Git

### VPS Deployment
1. Set up Node.js and MongoDB on VPS
2. Clone repository
3. Install dependencies
4. Configure environment variables
5. Use PM2 for process management
6. Set up Nginx as reverse proxy

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the ISC License.

## Support

For support and questions:
- Email: info@khanstore.pk
- Phone: +92 300 1234567

## Roadmap

### Upcoming Features
- [ ] Mobile app (React Native)
- [ ] Advanced analytics dashboard
- [ ] Multi-vendor marketplace
- [ ] Real-time chat support
- [ ] Push notifications
- [ ] Advanced search with filters
- [ ] Product recommendations
- [ ] Inventory management
- [ ] Discount and coupon system
- [ ] Affiliate program

### Payment Gateway Integration
- [ ] Integrate real EasyPaisa API
- [ ] Integrate real JazzCash API
- [ ] Add credit/debit card support
- [ ] Add cryptocurrency payments
- [ ] Bank account verification system

---

**Khan Store** - Your trusted online shopping destination in Pakistan! 🇵🇰
