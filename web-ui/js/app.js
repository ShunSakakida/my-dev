(() => {
	"use strict";

	// Utilities
	const yen = new Intl.NumberFormat("ja-JP", { style: "currency", currency: "JPY" });
	const qs = (sel, el = document) => el.querySelector(sel);
	const qsa = (sel, el = document) => Array.from(el.querySelectorAll(sel));

	// Data
	const products = [
		{
			id: "p-hoodie-1",
			name: "エッセンシャル オーバーサイズ フーディ",
			category: "ファッション",
			price: 8900,
			image: "https://images.unsplash.com/photo-1617137968427-85924c800a22?q=80&w=1600&auto=format&fit=crop",
			rating: 4.7,
			popular: 98,
			isNew: true,
			desc: "上質コットン混。リラックス感のある現代的シルエット。",
		},
		{
			id: "p-sneakers-1",
			name: "ライトウェイト ランニングスニーカー",
			category: "ファッション",
			price: 12900,
			image: "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?q=80&w=1600&auto=format&fit=crop",
			rating: 4.5,
			popular: 87,
			desc: "反発性に優れたソールと軽量メッシュで快適な履き心地。",
		},
		{
			id: "p-headphones-1",
			name: "ワイヤレス ノイズキャンセリングヘッドホン",
			category: "テック",
			price: 23800,
			image: "https://images.unsplash.com/photo-1518444028785-8f1b0e1897a0?q=80&w=1600&auto=format&fit=crop",
			rating: 4.8,
			popular: 99,
			isNew: true,
			desc: "アクティブノイズキャンセリングと長時間バッテリー。",
		},
		{
			id: "p-mug-1",
			name: "ダブルウォール ガラスマグ 350ml",
			category: "ホーム",
			price: 2200,
			image: "https://images.unsplash.com/photo-1498804103079-a6351b050096?q=80&w=1600&auto=format&fit=crop",
			rating: 4.4,
			popular: 72,
			desc: "保温保冷に優れた二重構造。結露しにくくテーブルも快適。",
		},
		{
			id: "p-diffuser-1",
			name: "アロマディフューザー ミニ",
			category: "ホーム",
			price: 3980,
			image: "https://images.unsplash.com/photo-1544161515-4ab6ce6db874?q=80&w=1600&auto=format&fit=crop",
			rating: 4.3,
			popular: 65,
			desc: "ミストとLEDで空間をやさしく演出。静音設計。",
		},
		{
			id: "p-serum-1",
			name: "ビタミンC ブライトニングセラム",
			category: "ビューティー",
			price: 3200,
			image: "https://images.unsplash.com/photo-1614548535608-03b85d1e6d5d?q=80&w=1600&auto=format&fit=crop",
			rating: 4.6,
			popular: 80,
			desc: "透明感を引き出すビタミンC*配合。*製品の抗酸化成分。",
		},
		{
			id: "p-backpack-1",
			name: "トラベル バックパック 28L",
			category: "アウトドア",
			price: 14800,
			image: "https://images.unsplash.com/photo-1511988617509-a57c8a288659?q=80&w=1600&auto=format&fit=crop",
			rating: 4.7,
			popular: 91,
			desc: "耐久性の高い生地と収納力。PCスリーブ付き。",
		},
		{
			id: "p-bottle-1",
			name: "ステンレス ウォーターボトル 500ml",
			category: "アウトドア",
			price: 2500,
			image: "https://images.unsplash.com/photo-1526404079167-2eb796f7d08e?q=80&w=1600&auto=format&fit=crop",
			rating: 4.2,
			popular: 60,
			desc: "真空二重構造で保温保冷。シンプルで持ちやすい。",
		},
		{
			id: "p-keyboard-1",
			name: "メカニカル キーボード 75%",
			category: "テック",
			price: 16800,
			image: "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1600&auto=format&fit=crop",
			rating: 4.6,
			popular: 84,
			desc: "ホットスワップ対応。快適な打鍵感と静音性のバランス。",
		},
		{
			id: "p-chair-1",
			name: "ファブリック ラウンジチェア",
			category: "ホーム",
			price: 29800,
			image: "https://images.unsplash.com/photo-1540573133985-87b6da6d54a9?q=80&w=1600&auto=format&fit=crop",
			rating: 4.5,
			popular: 79,
			desc: "やわらかな座り心地と上質なテクスチャ。リビングに最適。",
		},
		{
			id: "p-watch-1",
			name: "スマートウォッチ Pro",
			category: "テック",
			price: 29800,
			image: "https://images.unsplash.com/photo-1517411032315-54ef2cb783bb?q=80&w=1600&auto=format&fit=crop",
			rating: 4.4,
			popular: 77,
			desc: "ヘルスケアと通知をスマートに。1週間バッテリー。",
		},
		{
			id: "p-cream-1",
			name: "セラミド モイスチャライザー",
			category: "ビューティー",
			price: 2800,
			image: "https://images.unsplash.com/photo-1611930022073-b7a4ba5fcccd?q=80&w=1600&auto=format&fit=crop",
			rating: 4.6,
			popular: 82,
			desc: "肌の水分を守るセラミド配合。ベタつかずしっとり。",
		},
	];

	// State
	const state = {
		search: "",
		category: "all",
		sort: "popular",
		cart: [],
	};

	// Persist
	const CART_KEY = "nebula_cart";
	const THEME_KEY = "nebula_theme";

	function loadPersisted() {
		try {
			const raw = localStorage.getItem(CART_KEY);
			if (raw) state.cart = JSON.parse(raw);
		} catch {}
		try {
			const theme = localStorage.getItem(THEME_KEY);
			if (theme === "dark") document.documentElement.classList.add("dark");
			if (theme === "light") document.documentElement.classList.remove("dark");
		} catch {}
	}
	function saveCart() {
		try {
			localStorage.setItem(CART_KEY, JSON.stringify(state.cart));
		} catch {}
	}

	// DOM
	const grid = qs("#productGrid");
	const emptyState = qs("#emptyState");
	const tplCard = qs("#tplProductCard");
	const cartDrawer = qs("#cartDrawer");
	const cartOverlay = qs("#cartOverlay");
	const cartItemsEl = qs("#cartItems");
	const cartSubtotalEl = qs("#cartSubtotal");
	const cartCountEl = qs("#cartCount");
	const btnCart = qs("#btnCart");
	const btnCartClose = qs("#btnCartClose");
	const btnClearCart = qs("#btnClearCart");
	const btnCheckout = qs("#btnCheckout");

	const searchInput = qs("#searchInput");
	const searchInputMobile = qs("#searchInputMobile");
	const btnClearSearch = qs("#btnClearSearch");
	const navCategories = qs("#navCategories");
	const categoryButtons = () => qsa('[data-category]');
	const sortSelect = qs("#sortSelect");
	const sortSelectMobile = qs("#sortSelectMobile");
	const btnResetFilters = qs("#btnResetFilters");
	const btnFilters = qs("#btnFilters");

	const quickView = qs("#quickView");
	const quickOverlay = qs("#quickOverlay");
	const btnQvClose = qs("#btnQvClose");
	const qvTitle = qs("#qvTitle");
	const qvImage = qs("#qvImage");
	const qvCategory = qs("#qvCategory");
	const qvName = qs("#qvName");
	const qvStars = qs("#qvStars");
	const qvRating = qs("#qvRating");
	const qvPrice = qs("#qvPrice");
	const qvDesc = qs("#qvDesc");
	const btnQvAdd = qs("#btnQvAdd");
	const btnQvBuy = qs("#btnQvBuy");
	let qvProductId = null;

	const btnDark = qs("#btnDark");
	const btnMobileMenu = qs("#btnMobileMenu");
	const mobileMenu = qs("#mobileMenu");
	const btnMobileClose = qs("#btnMobileClose");
	const yearEl = qs("#year");

	// Helpers
	function getProductById(id) {
		return products.find((p) => p.id === id);
	}
	function getFilteredProducts() {
		let list = [...products];
		if (state.category !== "all") {
			list = list.filter((p) => p.category === state.category);
		}
		if (state.search) {
			const q = state.search.toLowerCase();
			list = list.filter((p) => `${p.name} ${p.category} ${p.desc}`.toLowerCase().includes(q));
		}
		switch (state.sort) {
			case "new":
				list.sort((a, b) => (b.isNew === true) - (a.isNew === true));
				break;
			case "priceAsc":
				list.sort((a, b) => a.price - b.price);
				break;
			case "priceDesc":
				list.sort((a, b) => b.price - a.price);
				break;
			default:
				list.sort((a, b) => b.popular - a.popular);
		}
		return list;
	}
	function renderStars(container, rating) {
		container.innerHTML = "";
		const full = Math.floor(rating);
		const hasHalf = rating - full >= 0.5;
		for (let i = 0; i < 5; i++) {
			let path;
			if (i < full) {
				path = '<path d="M12 .587l3.668 7.431 8.2 1.192-5.934 5.786 1.402 8.168L12 18.896l-7.336 3.868 1.402-8.168L.132 9.21l8.2-1.192z"/>';
			} else if (i === full && hasHalf) {
				path = '<path d="M12 .587l3.668 7.431 8.2 1.192-5.934 5.786 1.402 8.168L12 18.896V.587z"/>';
			} else {
				path = '<path d="M12 18.896l-7.336 3.868 1.402-8.168L.132 9.21l8.2-1.192L12 .587l3.668 7.431 8.2 1.192-5.934 5.786 1.402 8.168z" fill="none" stroke="currentColor" stroke-width="1"/>';
			}
			const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
			svg.setAttribute("viewBox", "0 0 24 24");
			svg.setAttribute("class", "h-4 w-4");
			svg.innerHTML = path;
			container.appendChild(svg);
		}
	}

	// Render
	function renderProducts() {
		const list = getFilteredProducts();
		grid.innerHTML = "";
		if (list.length === 0) {
			emptyState.classList.remove("hidden");
			return;
		}
		emptyState.classList.add("hidden");
		for (const p of list) {
			const node = tplCard.content.firstElementChild.cloneNode(true);
			const img = qs('[data-role="image"]', node);
			const badge = qs('[data-role="badge"]', node);
			const category = qs('[data-role="category"]', node);
			const name = qs('[data-role="name"]', node);
			const price = qs('[data-role="price"]', node);
			const stars = qs('[data-role="stars"]', node);
			const btnAdd = qs('[data-role="add"]', node);
			const btnQuick = qs('[data-role="quick"]', node);
			img.src = p.image;
			img.alt = p.name;
			category.textContent = p.category;
			name.textContent = p.name;
			price.textContent = yen.format(p.price);
			renderStars(stars, p.rating);
			if (p.isNew) {
				badge.textContent = "New";
				badge.classList.remove("hidden");
			}
			btnAdd.addEventListener("click", () => {
				addToCart(p.id);
				openCart();
			});
			btnQuick.addEventListener("click", () => openQuickView(p.id));
			grid.appendChild(node);
		}
	}

	function renderCart() {
		cartItemsEl.innerHTML = "";
		if (state.cart.length === 0) {
			const empty = document.createElement("div");
			empty.className = "p-6 text-center text-sm text-slate-500 dark:text-slate-400";
			empty.textContent = "カートに商品はありません。";
			cartItemsEl.appendChild(empty);
			cartSubtotalEl.textContent = yen.format(0);
			updateCartCount();
			return;
		}
		let subtotal = 0;
		for (const item of state.cart) {
			const product = getProductById(item.id);
			if (!product) continue;
			const row = document.createElement("div");
			row.className = "flex gap-3 p-4";
			row.innerHTML = `
				<img src="${product.image}" alt="${product.name}" class="h-20 w-20 flex-none rounded-md object-cover" />
				<div class="min-w-0 flex-1">
					<p class="truncate text-sm font-semibold">${product.name}</p>
					<p class="mt-1 text-xs text-slate-500 dark:text-slate-400">${product.category}</p>
					<div class="mt-2 flex items-center gap-3">
						<div class="flex items-center rounded-md border border-slate-200 dark:border-slate-800">
							<button class="px-2 py-1 text-slate-600 hover:bg-slate-50 dark:text-slate-300 dark:hover:bg-slate-900" data-act="dec" aria-label="数量を減らす">−</button>
							span-qty
							<button class="px-2 py-1 text-slate-600 hover:bg-slate-50 dark:text-slate-300 dark:hover:bg-slate-900" data-act="inc" aria-label="数量を増やす">＋</button>
						</div>
						<button class="text-sm text-slate-500 hover:underline dark:text-slate-400" data-act="remove">削除</button>
					</div>
				</div>
				<div class="text-right">
					<p class="text-sm font-semibold">${yen.format(product.price * item.qty)}</p>
				</div>
			`;
			const spanQty = document.createElement("span");
			spanQty.textContent = String(item.qty);
			spanQty.className = "inline-block w-8 text-center text-sm";
			row.innerHTML = row.innerHTML.replace("span-qty", spanQty.outerHTML);

			qsa("[data-act]", row).forEach((btn) => {
				btn.addEventListener("click", () => {
					const act = btn.getAttribute("data-act");
					if (act === "inc") changeQty(product.id, item.qty + 1);
					if (act === "dec") changeQty(product.id, item.qty - 1);
					if (act === "remove") removeFromCart(product.id);
				});
			});
			cartItemsEl.appendChild(row);
			subtotal += product.price * item.qty;
		}
		cartSubtotalEl.textContent = yen.format(subtotal);
		updateCartCount();
	}

	function updateCartCount() {
		const count = state.cart.reduce((s, c) => s + c.qty, 0);
		if (count > 0) {
			cartCountEl.textContent = String(count);
			cartCountEl.classList.remove("hidden");
		} else {
			cartCountEl.classList.add("hidden");
		}
	}

	// Cart operations
	function addToCart(productId) {
		const found = state.cart.find((c) => c.id === productId);
		if (found) {
			found.qty += 1;
		} else {
			state.cart.push({ id: productId, qty: 1 });
		}
		saveCart();
		renderCart();
	}
	function removeFromCart(productId) {
		state.cart = state.cart.filter((c) => c.id !== productId);
		saveCart();
		renderCart();
	}
	function changeQty(productId, qty) {
		if (qty <= 0) {
			removeFromCart(productId);
			return;
		}
		const found = state.cart.find((c) => c.id === productId);
		if (found) {
			found.qty = qty;
			saveCart();
			renderCart();
		}
	}

	// Drawer / Modal
	function openCart() {
		cartDrawer.classList.remove("hidden");
	}
	function closeCart() {
		cartDrawer.classList.add("hidden");
	}
	function openQuickView(productId) {
		const p = getProductById(productId);
		if (!p) return;
		qvProductId = p.id;
		qvTitle.textContent = "商品詳細";
		qvImage.src = p.image;
		qvImage.alt = p.name;
		qvCategory.textContent = p.category;
		qvName.textContent = p.name;
		qvPrice.textContent = yen.format(p.price);
		qvDesc.textContent = p.desc;
		qvRating.textContent = `${p.rating.toFixed(1)} / 5`;
		renderStars(qvStars, p.rating);
		quickView.classList.remove("hidden");
	}
	function closeQuickView() {
		quickView.classList.add("hidden");
		qvProductId = null;
	}

	// Theme
	function toggleTheme() {
		const root = document.documentElement;
		const isDark = root.classList.toggle("dark");
		try {
			localStorage.setItem(THEME_KEY, isDark ? "dark" : "light");
		} catch {}
	}

	// Event bindings
	function bindEvents() {
		btnCart.addEventListener("click", openCart);
		btnCartClose.addEventListener("click", closeCart);
		cartOverlay.addEventListener("click", closeCart);
		btnClearCart.addEventListener("click", () => {
			state.cart = [];
			saveCart();
			renderCart();
		});
		btnCheckout.addEventListener("click", () => {
			alert("デモUIのため、購入フローは実装していません。");
		});

		btnQvClose.addEventListener("click", closeQuickView);
		quickOverlay.addEventListener("click", closeQuickView);
		btnQvAdd.addEventListener("click", () => {
			if (qvProductId) addToCart(qvProductId);
			closeQuickView();
			openCart();
		});
		btnQvBuy.addEventListener("click", () => {
			if (qvProductId) addToCart(qvProductId);
			closeQuickView();
			openCart();
		});

		btnDark.addEventListener("click", toggleTheme);

		if (searchInput) {
			searchInput.addEventListener("input", (e) => {
				state.search = e.target.value.trim();
				btnClearSearch.classList.toggle("hidden", state.search.length === 0);
				renderProducts();
			});
		}
		if (btnClearSearch) {
			btnClearSearch.addEventListener("click", () => {
				state.search = "";
				searchInput.value = "";
				btnClearSearch.classList.add("hidden");
				renderProducts();
			});
		}
		if (searchInputMobile) {
			searchInputMobile.addEventListener("input", (e) => {
				state.search = e.target.value.trim();
				renderProducts();
			});
		}

		if (sortSelect) {
			sortSelect.addEventListener("change", (e) => {
				state.sort = e.target.value;
				renderProducts();
			});
		}
		if (sortSelectMobile) {
			sortSelectMobile.addEventListener("change", (e) => {
				state.sort = e.target.value;
				renderProducts();
			});
		}
		if (btnResetFilters) {
			btnResetFilters.addEventListener("click", () => {
				state.search = "";
				state.category = "all";
				state.sort = "popular";
				if (searchInput) searchInput.value = "";
				if (searchInputMobile) searchInputMobile.value = "";
				if (sortSelect) sortSelect.value = "popular";
				if (sortSelectMobile) sortSelectMobile.value = "popular";
				categoryButtons().forEach((b) => b.classList.remove("active"));
				categoryButtons().filter((b) => b.dataset.category === "all").forEach((b) => b.classList.add("active"));
				renderProducts();
			});
		}

		qsa(".category-chip").forEach((btn) => {
			btn.addEventListener("click", () => {
				categoryButtons().forEach((b) => b.classList.remove("active"));
				btn.classList.add("active");
				state.category = btn.getAttribute("data-category") || "all";
				renderProducts();
				closeMobileMenu();
			});
		});

		if (btnFilters) {
			btnFilters.addEventListener("click", () => {
				alert("デモUIのため、詳細フィルターは省略しています。カテゴリ・検索・ソートをご利用ください。");
			});
		}

		if (btnMobileMenu && mobileMenu && btnMobileClose) {
			btnMobileMenu.addEventListener("click", () => mobileMenu.classList.remove("hidden"));
			btnMobileClose.addEventListener("click", closeMobileMenu);
			mobileMenu.addEventListener("click", (e) => {
				if (e.target === mobileMenu) closeMobileMenu();
			});
		}

		document.addEventListener("keydown", (e) => {
			if (e.key === "Escape") {
				closeCart();
				closeQuickView();
				closeMobileMenu();
			}
		});
	}

	function closeMobileMenu() {
		if (mobileMenu) mobileMenu.classList.add("hidden");
	}

	// Init
	function init() {
		loadPersisted();
		if (yearEl) yearEl.textContent = String(new Date().getFullYear());
		renderProducts();
		renderCart();
		bindEvents();
	}

	document.addEventListener("DOMContentLoaded", init);
})();


