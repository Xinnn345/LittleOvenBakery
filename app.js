// Change this to the bakery WhatsApp number in international format: Malaysia = 60 + number without the first 0.
const GOOGLE_SCRIPT_URL = "https://script.google.com/macros/s/AKfycbzZSfmS5vpYgczGSI5FuFQiePsdnvdu6YwO2ZODBZawyEiPf2Uqcljqz0fdvpNZGrbO/exec";

const products = [
  // CUPCAKES
  {
    id: "PD1",
    name: "Chocolate Cake",
    cat: "Cupcakes",
    price: 2.5,
    desc: "A rich and delicious chocolate treat.",
    img: "chocake.png"
  },
  {
    id: "PD2",
    name: "Vanilla Cupcake",
    cat: "Cupcakes",
    price: 2.4,
    desc: "A soft vanilla cupcake topped with creamy frosting.",
    img: "vancake.png"
  },
  {
    id: "PD3",
    name: "Red Velvet Cupcake",
    cat: "Cupcakes",
    price: 2.7,
    desc: "A delicate red velvet cupcake with smooth cream frosting.",
    img: "redcake.png"
  },
  {
    id: "PD4",
    name: "Matcha Cupcake",
    cat: "Cupcakes",
    price: 2.8,
    desc: "A soft cupcake with a rich and fragrant matcha flavour.",
    img: "matcake.png"
  },

  // DESSERTS
  {
    id: "PD5",
    name: "Caramel Custard",
    cat: "Desserts",
    price: 3.2,
    desc: "Silky smooth custard topped with golden caramel.",
    img: "caramel.png"
  },
  {
    id: "PD6",
    name: "Strawberry Mousse",
    cat: "Desserts",
    price: 3.5,
    desc: "Light and creamy strawberry mousse with fresh berry flavour.",
    img: "berry.png"
  },
  {
    id: "PD7",
    name: "Chocolate Lava Cake",
    cat: "Desserts",
    price: 4.0,
    desc: "A warm chocolate cake with a rich molten centre.",
    img: "lava.png"
  },
  {
    id: "PD8",
    name: "Lemon Tart",
    cat: "Desserts",
    price: 3.8,
    desc: "A buttery pastry shell filled with refreshing lemon cream.",
    img: "lemon.png"
  },

  // PASTRIES
  {
    id: "PD9",
    name: "Butter Croissant",
    cat: "Pastry",
    price: 2.8,
    desc: "A golden, flaky croissant with buttery layers.",
    img: "butter.png"
  },
  {
    id: "PD10",
    name: "Almond Danish",
    cat: "Pastry",
    price: 3.0,
    desc: "A golden Danish pastry topped with crunchy almonds.",
    img: "almond.png"
  },
  {
    id: "PD11",
    name: "Apple Turnover",
    cat: "Pastry",
    price: 3.2,
    desc: "Crispy golden pastry filled with gently spiced apple.",
    img: "apple.png"
  },
  {
    id: "PD12",
    name: "Pain au Chocolat",
    cat: "Pastry",
    price: 3.1,
    desc: "A buttery, flaky pastry filled with rich chocolate.",
    img: "pain.png"
  },
  {
    id: "PD13",
    name: "Cinnamon Roll",
    cat: "Pastry",
    price: 3.0,
    desc: "A soft cinnamon swirl finished with sweet icing.",
    img: "roll.png"
  },

  // BREADS
  {
    id: "PD14",
    name: "Whole Wheat Bread",
    cat: "Bread",
    price: 2.6,
    desc: "A wholesome loaf with a hearty texture.",
    img: "wheat.png"
  },
  {
    id: "PD15",
    name: "Sourdough Loaf",
    cat: "Bread",
    price: 3.4,
    desc: "A rustic loaf with a golden crust and tangy centre.",
    img: "loaf.png"
  },
  {
    id: "PD16",
    name: "Brioche Bun",
    cat: "Bread",
    price: 2.9,
    desc: "A soft, fluffy bun with a rich buttery taste.",
    img: "bun.png"
  },
  {
    id: "PD17",
    name: "Classic Bagel",
    cat: "Bread",
    price: 2.5,
    desc: "A freshly baked bagel with a golden, chewy texture.",
    img: "bagel.png"
  },

  // BEVERAGES
  {
    id: "PD18",
    name: "Iced Latte",
    cat: "Beverage",
    price: 3.5,
    desc: "Chilled espresso blended with creamy milk.",
    img: "ice.png"
  },
  {
    id: "PD19",
    name: "Hot Chocolate",
    cat: "Beverage",
    price: 3.3,
    desc: "A comforting cup of smooth and rich hot chocolate.",
    img: "hot.png"
  },
  {
    id: "PD20",
    name: "Mint Herbal Tea",
    cat: "Beverage",
    price: 2.7,
    desc: "A refreshing herbal tea with a soothing mint aroma.",
    img: "herbal.png"
  },
  {
    id: "PD21",
    name: "Vanilla Latte",
    cat: "Beverage",
    price: 3.6,
    desc: "Smooth espresso and creamy milk with a hint of vanilla.",
    img: "vanilla.png"
  },
  {
    id: "PD22",
    name: "Iced Mocha",
    cat: "Beverage",
    price: 3.8,
    desc: "A chilled blend of espresso, chocolate and milk.",
    img: "mocha.png"
  }
];

let cart=[],category="All";const rm=n=>"RM"+n.toFixed(2);
function drawProducts(){const q=document.getElementById("search").value.toLowerCase();const list=products.filter(p=>(category==="All"||p.cat===category)&&(p.name+" "+p.cat+" "+p.desc).toLowerCase().includes(q));document.getElementById("resultCount").textContent=list.length+" treats to explore";document.getElementById("empty").hidden=!!list.length;document.getElementById("products").innerHTML=list.map(p=>`<article class="product"><img src="${p.img}" alt="${p.name}" loading="lazy"><h3>${p.name}<span class="price">${rm(p.price)}</span></h3><p>${p.desc}</p><button data-add="${p.id}">＋ Add to basket</button></article>`).join("")}
function total(){return cart.reduce((s,p)=>s+p.price*p.qty,0)}
function drawCart(){document.getElementById("count").textContent=cart.reduce((s,p)=>s+p.qty,0);document.getElementById("subtotal").textContent=rm(total());document.getElementById("modalTotal").textContent=rm(total());document.getElementById("cartItems").innerHTML=cart.length?cart.map(p=>`<div class="cart-line"><img src="${p.img}" alt=""><div><strong>${p.name}</strong><small>${rm(p.price)} each</small><div class="qty"><button data-change="${p.id}" data-delta="-1">−</button>${p.qty}<button data-change="${p.id}" data-delta="1">＋</button></div></div><b>${rm(p.qty*p.price)}</b></div>`).join(""):'<p class="muted">Your basket is waiting for something lovely.</p>'}
function showCart(){document.getElementById("drawer").classList.add("open");document.getElementById("shade").classList.add("show")}
function closeAll(){document.getElementById("drawer").classList.remove("open");document.getElementById("shade").classList.remove("show");document.getElementById("checkoutModal").classList.remove("show")}
document.getElementById("filters").onclick=e=>{let b=e.target.closest("[data-cat]");if(!b)return;category=b.dataset.cat;document.querySelectorAll("[data-cat]").forEach(x=>x.classList.toggle("active",x===b));drawProducts()};
document.getElementById("search").oninput=drawProducts;
document.getElementById("products").onclick=e=>{let b=e.target.closest("[data-add]");if(!b)return;let p=products.find(x=>x.id==b.dataset.add),item=cart.find(x=>x.id===p.id);item?item.qty++:cart.push({...p,qty:1});drawCart();showCart()};
document.getElementById("cartItems").onclick=e=>{let b=e.target.closest("[data-change]");if(!b)return;let p=cart.find(x=>x.id==b.dataset.change);p.qty+=Number(b.dataset.delta);if(p.qty<1)cart=cart.filter(x=>x!==p);drawCart()};
document.getElementById("openCart").onclick=showCart;document.getElementById("closeCart").onclick=closeAll;document.getElementById("shade").onclick=closeAll;document.getElementById("closeModal").onclick=closeAll;
document.getElementById("checkout").onclick=()=>{if(!cart.length)return;document.getElementById("drawer").classList.remove("open");document.getElementById("checkoutModal").classList.add("show")};
document.getElementById("method").onchange=e=>{document.getElementById("addressLabel").hidden=e.target.value!=="Delivery"};

document.getElementById("orderForm").onsubmit = async e => {
  e.preventDefault();

  if (!cart.length) {
    alert("Your basket is empty.");
    return;
  }

  if (
    !GOOGLE_SCRIPT_URL ||
    GOOGLE_SCRIPT_URL === "PASTE_YOUR_GOOGLE_SCRIPT_URL_HERE"
  ) {
    alert("Please add your Google Apps Script URL in app.js first.");
    return;
  }

  const form = e.target;
  const submitButton = form.querySelector('[type="submit"]');

  if (submitButton) {
    submitButton.disabled = true;
    submitButton.textContent = "Submitting...";
  }

  const d = new FormData(form);

  // Prepare the ordered products
  const productLines = cart.map(p =>
    `${p.name} x ${p.qty} - ${rm(p.price * p.qty)}`
  );

  const orderData = {
    customerName: d.get("name"),
    phone: d.get("phone"),
    products: productLines.join("\n"),
    quantity: cart.reduce((sum, p) => sum + p.qty, 0),
    total: total().toFixed(2),
    orderType: d.get("method"),
    address: d.get("address") || "",
    preferredDate: d.get("when") || "",
    preferredTime: "",
    notes: d.get("notes") || "",
    website: d.get("website") || ""
  };

  try {
    await fetch(GOOGLE_SCRIPT_URL, {
      method: "POST",
      mode: "no-cors",
      headers: {
        "Content-Type": "text/plain;charset=utf-8"
      },
      body: JSON.stringify(orderData)
    });

    alert(
      "Your order submission has been sent! " +
      "Please wait for Little Oven Bakery to contact you to confirm your order."
    );

    cart = [];
    drawCart();
    form.reset();
    closeAll();

  } catch (error) {
    console.error("Order submission error:", error);

    alert(
      "We couldn't send your order. Please check your internet connection and try again."
    );

  } finally {
    if (submitButton) {
      submitButton.disabled = false;
      submitButton.textContent = "Place Order";
    }
  }
};

document.getElementById("navToggle").onclick=()=>document.getElementById("nav").classList.toggle("show");document.querySelectorAll("#nav a").forEach(a=>a.onclick=()=>document.getElementById("nav").classList.remove("show"));document.getElementById("year").textContent=new Date().getFullYear();drawProducts();drawCart();