// Cart functionality
let cart = [];

function addToCart(productId, name, price) {
  const item = {
    id: productId,
    name: name,
    price: price,
    quantity: 1,
  };

  const existingItem = cart.find((item) => item.id === productId);
  if (existingItem) {
    existingItem.quantity += 1;
  } else {
    cart.push(item);
  }

  updateCartCount();
  showNotification("Item added to cart!");
}

function updateCartCount() {
  const cartCount = cart.reduce((total, item) => total + item.quantity, 0);
  const cartButton = document.querySelector(".btn-primary");
  if (cartButton) {
    cartButton.textContent = `Cart (${cartCount})`;
  }
}

function showNotification(message) {
  const notification = document.createElement("div");
  notification.className = "alert alert-success notification";
  notification.textContent = message;
  notification.style.position = "fixed";
  notification.style.top = "20px";
  notification.style.right = "20px";
  notification.style.zIndex = "1000";

  document.body.appendChild(notification);

  setTimeout(() => {
    notification.remove();
  }, 3000);
}

// Product search functionality
function searchProducts(query) {
  const products = document.querySelectorAll(".card");
  products.forEach((product) => {
    const title = product
      .querySelector(".card-title")
      .textContent.toLowerCase();
    const description = product
      .querySelector(".card-text")
      .textContent.toLowerCase();
    const searchQuery = query.toLowerCase();

    if (title.includes(searchQuery) || description.includes(searchQuery)) {
      product.style.display = "block";
    } else {
      product.style.display = "none";
    }
  });
}

// Add event listeners when the DOM is loaded
document.addEventListener("DOMContentLoaded", function () {
  // Add to cart buttons
  const addToCartButtons = document.querySelectorAll(".btn-primary");
  addToCartButtons.forEach((button) => {
    button.addEventListener("click", function (e) {
      const card = e.target.closest(".card");
      const productId = card.dataset.productId;
      const name = card.querySelector(".card-title").textContent;
      const price = card.querySelector(".card-text").textContent;
      addToCart(productId, name, price);
    });
  });

  // Search functionality
  const searchInput = document.querySelector("#searchInput");
  if (searchInput) {
    searchInput.addEventListener("input", function (e) {
      searchProducts(e.target.value);
    });
  }
});
