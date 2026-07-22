const express = require('express');
const app = express();
app.use(express.json());

// ================================
// 1. IN-MEMORY DATABASE
// ================================
const products = [
  { id: 1, name: 'Wireless Headphones', price: 99.99, stock: 10 },
  { id: 2, name: 'Mechanical Keyboard', price: 129.50, stock: 5 },
  { id: 3, name: 'Ergonomic Mouse', price: 49.99, stock: 15 },
];

let cart = []; // Stores { productId, quantity }
const TAX_RATE = 0.08; // 8% Tax

// ================================
// 2. API ENDPOINTS
// ================================

// Get all products
app.get('/api/products', (req, res) => {
  res.json(products);
});

// Get current cart details with totals
app.get('/api/cart', (req, res) => {
  const cartItems = cart.map(item => {
    const product = products.find(p => p.id === item.productId);
    return {
      id: item.productId,
      name: product.name,
      price: product.price,
      quantity: item.quantity,
      itemTotal: product.price * item.quantity
    };
  });

  const subtotal = cartItems.reduce((sum, item) => sum + item.itemTotal, 0);
  const tax = subtotal * TAX_RATE;
  const grandTotal = subtotal + tax;

  res.json({
    items: cartItems,
    subtotal: subtotal.toFixed(2),
    tax: tax.toFixed(2),
    grandTotal: grandTotal.toFixed(2)
  });
});

// Add item to cart
app.post('/api/cart', (req, res) => {
  const { productId, quantity } = req.body;
  const product = products.find(p => p.id === productId);

  if (!product) {
    return res.status(404).json({ error: 'Product not found' });
  }

  if (product.stock < quantity) {
    return res.status(400).json({ error: 'Not enough stock available' });
  }

  const existingItem = cart.find(item => item.productId === productId);
  if (existingItem) {
    existingItem.quantity += quantity;
  } else {
    cart.push({ productId, quantity });
  }

  res.json({ message: 'Item added to cart successfully' });
});

// Checkout
app.post('/api/checkout', (req, res) => {
  if (cart.length === 0) {
    return res.status(400).json({ error: 'Cart is empty' });
  }

  // Deduct inventory
  cart.forEach(item => {
    const product = products.find(p => p.id === item.productId);
    if (product) product.stock -= item.quantity;
  });

  // Reset cart
  cart = [];

  res.json({ message: 'Order placed successfully! Thank you for your purchase.' });
});

// ================================
// 3. MINIMAL FRONTEND UI
// ================================
app.get('/', (req, res) => {
  res.send(`
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <title>Simple E-Commerce Store</title>
      <style>
        body { font-family: Arial, sans-serif; margin: 30px; background: #f9f9f9; }
        .container { display: flex; gap: 40px; }
        .card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); width: 300px; }
        button { background: #0070f3; color: white; border: none; padding: 8px 12px; border-radius: 4px; cursor: pointer; }
        button:hover { background: #0051a2; }
      </style>
    </head>
    <body>
      <h1>Simple E-Commerce Store</h1>
      <div class="container">
        <div>
          <h2>Products</h2>
          <div id="products-list"></div>
        </div>
        <div class="card">
          <h2>Your Cart</h2>
          <div id="cart-list"></div>
          <hr/>
          <p><strong>Subtotal:</strong> $<span id="subtotal">0.00</span></p>
          <p><strong>Tax:</strong> $<span id="tax">0.00</span></p>
          <h3><strong>Total:</strong> $<span id="total">0.00</span></h3>
          <button onclick="checkout()">Checkout</button>
        </div>
      </div>

      <script>
        async function loadProducts() {
          const res = await fetch('/api/products');
          const data = await res.json();
          const list = document.getElementById('products-list');
          list.innerHTML = data.map(p => \`
            <div style="margin-bottom: 15px;">
              <strong>\${p.name}</strong> - $\${p.price.toFixed(2)} (Stock: \${p.stock})<br/>
              <button onclick="addToCart(\${p.id})">Add to Cart</button>
            </div>
          \`).join('');
        }

        async function loadCart() {
          const res = await fetch('/api/cart');
          const data = await res.json();
          
          document.getElementById('cart-list').innerHTML = data.items.map(i => \`
            <div>\${i.name} x \${i.quantity} = $\${i.itemTotal.toFixed(2)}</div>
          \`).join('') || '<p>Cart is empty</p>';
          
          document.getElementById('subtotal').innerText = data.subtotal;
          document.getElementById('tax').innerText = data.tax;
          document.getElementById('total').innerText = data.grandTotal;
        }

        async function addToCart(id) {
          await fetch('/api/cart', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ productId: id, quantity: 1 })
          });
          loadCart();
        }

        async function checkout() {
          const res = await fetch('/api/checkout', { method: 'POST' });
          const data = await res.json();
          alert(data.message || data.error);
          loadProducts();
          loadCart();
        }

        loadProducts();
        loadCart();
      </script>
    </body>
    </html>
  `);
});

// Start Server
const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
