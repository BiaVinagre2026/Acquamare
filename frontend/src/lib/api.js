const API_URL = import.meta.env.VITE_API_URL || "http://localhost:3000/api/v1";
const CART_TOKEN_KEY = "acquamare_cart_token";

async function request(path, options = {}) {
  const headers = {
    "Content-Type": "application/json",
    ...options.headers
  };

  const cartToken = localStorage.getItem(CART_TOKEN_KEY);
  if (cartToken) headers["X-Cart-Token"] = cartToken;

  const response = await fetch(`${API_URL}${path}`, {
    ...options,
    headers
  });

  const newCartToken = response.headers.get("X-Cart-Token");
  if (newCartToken) localStorage.setItem(CART_TOKEN_KEY, newCartToken);

  const payload = await response.json().catch(() => ({}));

  if (!response.ok) {
    throw new Error(payload.error || "A API retornou um erro.");
  }

  return payload;
}

export const api = {
  getProducts() {
    return request("/products?featured=true");
  },

  async getCart() {
    try {
      return await request("/cart");
    } catch {
      return request("/cart", { method: "POST" });
    }
  },

  addCartItem({ variantId, quantity }) {
    return request("/cart/items", {
      method: "POST",
      body: JSON.stringify({ variant_id: variantId, quantity })
    });
  },

  updateCartItem(id, quantity) {
    return request(`/cart/items/${id}`, {
      method: "PATCH",
      body: JSON.stringify({ quantity })
    });
  },

  removeCartItem(id) {
    return request(`/cart/items/${id}`, {
      method: "DELETE"
    });
  }
};
