import React, { useEffect, useMemo, useState } from "react";
import { createRoot } from "react-dom/client";
import { Minus, Plus, ShoppingBag, Trash2 } from "lucide-react";
import { api } from "./lib/api";
import "./styles.css";

const BRL = new Intl.NumberFormat("pt-BR", {
  style: "currency",
  currency: "BRL"
});

function centsToBRL(value) {
  return BRL.format((value || 0) / 100);
}

function App() {
  const [products, setProducts] = useState([]);
  const [cart, setCart] = useState(null);
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState("");

  useEffect(() => {
    async function load() {
      try {
        const [productsResponse, cartResponse] = await Promise.all([
          api.getProducts(),
          api.getCart()
        ]);
        setProducts(productsResponse.data);
        setCart(cartResponse.data);
      } catch (error) {
        setMessage(error.message);
      } finally {
        setLoading(false);
      }
    }

    load();
  }, []);

  async function addToCart(product) {
    const variant = product.variants?.[0];
    if (!variant) return;

    try {
      const response = await api.addCartItem({ variantId: variant.id, quantity: 1 });
      setCart(response.data);
      setMessage(`${product.name} foi adicionado ao carrinho.`);
    } catch (error) {
      setMessage(error.message);
    }
  }

  async function updateCartItem(item, quantity) {
    try {
      if (quantity < 1) {
        const response = await api.removeCartItem(item.id);
        setCart(response.data);
        return;
      }

      const response = await api.updateCartItem(item.id, quantity);
      setCart(response.data);
    } catch (error) {
      setMessage(error.message);
    }
  }

  const cartTotal = useMemo(() => centsToBRL(cart?.subtotal_cents || 0), [cart]);

  return (
    <main className="app-shell">
      <header className="topbar">
        <a className="brand" href="/">
          acquamare
          <span>moda praia · desde 1996</span>
        </a>
        <div className="cart-pill">
          <ShoppingBag size={18} />
          <span>{cart?.total_items || 0} itens</span>
          <strong>{cartTotal}</strong>
        </div>
      </header>

      <section className="shop-hero">
        <div>
          <p className="eyebrow">Loja online</p>
          <h1>Peças para um verão com presença.</h1>
        </div>
        <p>
          Catálogo conectado à API Acquamare, com carrinho persistido por token e
          preparado para evoluir para checkout, pagamentos e operação multiloja.
        </p>
      </section>

      {message && (
        <button className="notice" onClick={() => setMessage("")}>
          {message}
        </button>
      )}

      <section className="commerce-grid">
        <div className="catalog">
          <div className="section-title">
            <p className="eyebrow">Selecionadas por nós</p>
            <h2>Queridinhas do verão</h2>
          </div>

          {loading ? (
            <div className="loading">Carregando catálogo...</div>
          ) : (
            <div className="products-grid">
              {products.map((product) => (
                <article className="product-card" key={product.id}>
                  <div
                    className="product-art"
                    style={{
                      "--swatch-a": product.swatches?.[0] || "#0E2A3A",
                      "--swatch-b": product.swatches?.[1] || "#D8C4A4",
                      "--swatch-c": product.swatches?.[2] || "#F4EBD9"
                    }}
                  >
                    {product.badge && <span>{product.badge}</span>}
                  </div>
                  <div className="product-info">
                    <h3>{product.name}</h3>
                    <p>{product.description}</p>
                    <div className="product-bottom">
                      <strong>{centsToBRL(product.price_cents)}</strong>
                      <button onClick={() => addToCart(product)}>
                        <Plus size={18} />
                        Adicionar
                      </button>
                    </div>
                  </div>
                </article>
              ))}
            </div>
          )}
        </div>

        <aside className="cart-panel" aria-label="Carrinho">
          <div className="section-title">
            <p className="eyebrow">Carrinho</p>
            <h2>Pedido atual</h2>
          </div>

          {!cart?.items?.length ? (
            <p className="empty-cart">Seu carrinho ainda está vazio.</p>
          ) : (
            <div className="cart-items">
              {cart.items.map((item) => (
                <div className="cart-item" key={item.id}>
                  <div>
                    <strong>{item.product.name}</strong>
                    <span>
                      Tam. {item.variant.size} · {centsToBRL(item.unit_price_cents)}
                    </span>
                  </div>
                  <div className="quantity">
                    <button onClick={() => updateCartItem(item, item.quantity - 1)}>
                      <Minus size={14} />
                    </button>
                    <span>{item.quantity}</span>
                    <button onClick={() => updateCartItem(item, item.quantity + 1)}>
                      <Plus size={14} />
                    </button>
                    <button className="ghost" onClick={() => updateCartItem(item, 0)}>
                      <Trash2 size={14} />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}

          <div className="cart-total">
            <span>Subtotal</span>
            <strong>{cartTotal}</strong>
          </div>

          <button className="checkout-button" disabled={!cart?.items?.length}>
            Finalizar pedido
          </button>
        </aside>
      </section>
    </main>
  );
}

createRoot(document.getElementById("root")).render(<App />);
