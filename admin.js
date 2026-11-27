
(() => {
  "use strict";

  const supabase = window.rowaSupabase;
  const $ = (id) => document.getElementById(id);

  function loadAdminLogo() {
    const logo = $("adminBrandLogo");
    const fallback = $("adminBrandFallback");
    if (!logo || !fallback) return;

    fetch("index.html")
      .then(response => {
        if (!response.ok) throw new Error(`HTTP ${response.status} loading index.html`);
        return response.text();
      })
      .then(markup => {
        const catalog = new DOMParser().parseFromString(markup, "text/html");
        const source = catalog.querySelector(".brand-logo img")?.getAttribute("src");
        if (!source || !source.startsWith("data:image/webp;base64,")) {
          throw new Error("The ROWA logo was not found in index.html");
        }

        logo.addEventListener("load", () => {
          logo.classList.remove("hidden");
          fallback.classList.add("hidden");
        }, { once: true });
        logo.addEventListener("error", () => {
          console.error("Could not display the ROWA logo in the admin header.");
        }, { once: true });
        logo.src = source;
      })
      .catch(error => {
        console.error("Could not load the ROWA logo for the admin header.", error);
      });
  }

  loadAdminLogo();

  const backTopButton = $("adminBackTop");
  if (backTopButton) {
    const updateBackTopVisibility = () => {
      backTopButton.classList.toggle("visible", window.scrollY > 240);
    };

    window.addEventListener("scroll", updateBackTopVisibility, { passive: true });
    backTopButton.addEventListener("click", () => {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
    updateBackTopVisibility();
  }

  const loginView = $("loginView");
  const dashboardView = $("dashboardView");
  const loginForm = $("loginForm");
  const passwordInput = $("loginPassword");
  const passwordToggle = $("togglePassword");
  const productForm = $("productForm");
  const productDialog = $("productDialog");

  passwordToggle.addEventListener("click", () => {
    const showPassword = passwordInput.type === "password";
    passwordInput.type = showPassword ? "text" : "password";
    passwordToggle.textContent = showPassword ? "Ocultar" : "Mostrar";
    passwordToggle.setAttribute(
      "aria-label",
      showPassword ? "Ocultar contraseña" : "Mostrar contraseña"
    );
  });

  const IMAGE_BUCKET = "productos-rowa";
  const MAX_IMAGE_SIZE = 5 * 1024 * 1024;
  const ALLOWED_IMAGE_TYPES = [
    "image/jpeg",
    "image/png",
    "image/webp"
  ];

  let currentProducts = [];
  let selectedImageFile = null;
  let previewObjectUrl = null;

  function message(element, text, type = "") {
    if (!element) return;
    element.textContent = text;
    element.className = "message " + type;
  }

  function escapeHTML(value = "") {
    return String(value).replace(/[&<>"']/g, char => ({
      "&": "&amp;",
      "<": "&lt;",
      ">": "&gt;",
      '"': "&quot;",
      "'": "&#039;"
    })[char]);
  }

  function showLogin() {
    loginView.classList.remove("hidden");
    dashboardView.classList.add("hidden");
  }

  function showDashboard() {
    loginView.classList.add("hidden");
    dashboardView.classList.remove("hidden");
  }

  async function verifyAdmin(user) {
    const { data, error } = await supabase
      .from("admin_users")
      .select("user_id")
      .eq("user_id", user.id)
      .maybeSingle();

    if (error) throw error;
    return Boolean(data);
  }

  
  // VISTA PREVIA DE IMÁGENES
 

  function clearImagePreview() {
    if (previewObjectUrl) {
      URL.revokeObjectURL(previewObjectUrl);
      previewObjectUrl = null;
    }

    const preview = $("imagePreview");
    const container = $("imagePreviewContainer");

    if (preview) preview.removeAttribute("src");
    if (container) container.classList.add("hidden");
  }

  function setImagePreview(source) {
    clearImagePreview();

    if (!source) return;

    const preview = $("imagePreview");
    const container = $("imagePreviewContainer");

    if (!preview || !container) return;

    preview.src = source;
    container.classList.remove("hidden");

    preview.onerror = () => {
      container.classList.add("hidden");
    };
  }

  function resetImageSelection(imageUrl = "") {
    selectedImageFile = null;

    const fileInput = $("productImageFile");
    if (fileInput) fileInput.value = "";

    setImagePreview(imageUrl);
  }

  function handleImageSelection(event) {
    const file = event.target.files?.[0];

    if (!file) return;

    if (!ALLOWED_IMAGE_TYPES.includes(file.type)) {
      message(
        $("formMessage"),
        "Formato no permitido. Usá JPG, PNG o WEBP.",
        "error"
      );
      event.target.value = "";
      return;
    }

    if (file.size > MAX_IMAGE_SIZE) {
      message(
        $("formMessage"),
        "La imagen supera el límite de 5 MB.",
        "error"
      );
      event.target.value = "";
      return;
    }

    selectedImageFile = file;

    if (previewObjectUrl) {
      URL.revokeObjectURL(previewObjectUrl);
    }

    previewObjectUrl = URL.createObjectURL(file);
    setImagePreview(previewObjectUrl);
    message($("formMessage"), "Imagen seleccionada correctamente.", "success");
  }

  
  // SUBIR IMAGEN A SUPABASE
 

  async function uploadProductImage(file) {
    const extension = file.name.split(".").pop().toLowerCase();
    const fileName = `${crypto.randomUUID()}.${extension}`;
    const filePath = `productos/${fileName}`;

    const { error } = await supabase.storage
      .from(IMAGE_BUCKET)
      .upload(filePath, file, {
        cacheControl: "3600",
        upsert: false,
        contentType: file.type
      });

    if (error) {
      throw new Error("No se pudo subir la imagen: " + error.message);
    }

    const { data } = supabase.storage
      .from(IMAGE_BUCKET)
      .getPublicUrl(filePath);

    return data.publicUrl;
  }


  // SESIÓN Y AUTENTICACIÓN
  

  async function checkSession() {
    if (!supabase) {
      message($("loginMessage"), "No se pudo conectar con Supabase.");
      return;
    }

    const { data, error } = await supabase.auth.getSession();

    if (error) {
      message($("loginMessage"), error.message);
      return;
    }

    if (!data.session) {
      showLogin();
      return;
    }

    try {
      const authorized = await verifyAdmin(data.session.user);

      if (!authorized) {
        await supabase.auth.signOut();
        showLogin();
        message(
          $("loginMessage"),
          "Este usuario no está autorizado como administrador."
        );
        return;
      }

      showDashboard();
      await loadProducts();

    } catch (error) {
      message(
        $("loginMessage"),
        "Error de autorización: " + error.message
      );
      showLogin();
    }
  }

  loginForm.addEventListener("submit", async (event) => {
    event.preventDefault();

    const email = $("loginEmail").value.trim();
    const password = $("loginPassword").value;

    message($("loginMessage"), "Verificando acceso...");

    const { data, error } = await supabase.auth.signInWithPassword({
      email,
      password
    });

    if (error) {
      message($("loginMessage"), error.message, "error");
      return;
    }

    try {
      const authorized = await verifyAdmin(data.user);

      if (!authorized) {
        await supabase.auth.signOut();
        message(
          $("loginMessage"),
          "No tenés permisos de administrador.",
          "error"
        );
        return;
      }

      loginForm.reset();
      showDashboard();
      await loadProducts();

    } catch (error) {
      await supabase.auth.signOut();
      message($("loginMessage"), error.message, "error");
    }
  });

  $("logoutButton").addEventListener("click", async () => {
    await supabase.auth.signOut();
    showLogin();
  });

 
  // CARGAR PRODUCTOS
  

  async function loadProducts() {
    const tbody = $("productsTable");
    tbody.innerHTML = '<tr><td colspan="7">Cargando...</td></tr>';

    const { data, error } = await supabase
      .from("products")
      .select("*")
      .order("position", { ascending: true });

    if (error) {
      tbody.innerHTML =
        '<tr><td colspan="7">No se pudieron cargar los productos.</td></tr>';
      message($("adminMessage"), error.message, "error");
      return;
    }

    currentProducts = data || [];

    $("totalProducts").textContent = currentProducts.length;
    $("activeProducts").textContent =
      currentProducts.filter(product => product.active).length;

    renderProducts();
  }

  function renderProducts() {
    const search = $("adminSearch").value.trim().toLowerCase();

    const filtered = currentProducts.filter(product =>
      String(product.name || "").toLowerCase().includes(search) ||
      String(product.cat || "").toLowerCase().includes(search)
    );

    const tbody = $("productsTable");

    if (!filtered.length) {
      tbody.innerHTML =
        '<tr><td colspan="7">No hay productos para mostrar.</td></tr>';
      return;
    }

    tbody.innerHTML = filtered.map(product => `
      <tr>
        <td><strong>${escapeHTML(product.name)}</strong></td>
        <td>${escapeHTML(product.cat)}</td>
        <td>${escapeHTML(product.pressure)}</td>
        <td>${escapeHTML(product.flow)}</td>
        <td>
          <span class="status ${
            product.in_stock === true
              ? "active"
              : product.in_stock === false
                ? "stock-out"
                : "stock-unknown"
          }">
            ${
              product.in_stock === true
                ? "En stock"
                : product.in_stock === false
                  ? "Sin stock"
                  : "Sin definir"
            }
          </span>
        </td>
        <td>
          <span class="status ${product.active ? "active" : "inactive"}">
            ${product.active ? "Visible" : "Oculto"}
          </span>
        </td>
        <td>
          <button class="btn btn-small" data-edit="${escapeHTML(product.id)}">
            Editar
          </button>
          <button class="btn btn-small btn-danger" data-delete="${escapeHTML(product.id)}">
            Eliminar
          </button>
        </td>
      </tr>
    `).join("");
  }

  $("adminSearch").addEventListener("input", renderProducts);

  
  // NUEVO PRODUCTO
  

  $("newProductButton").addEventListener("click", () => {
    productForm.reset();

    $("productId").value = "";
    $("productActive").checked = true;
    $("productPosition").value = currentProducts.length + 1;
    $("productSpecs").value = "{}";
    $("dialogTitle").textContent = "Nuevo producto";

    resetImageSelection("");
    message($("formMessage"), "");

    productDialog.classList.remove("hidden");
  });

  
  // EDITAR Y ELIMINAR
  

  $("productsTable").addEventListener("click", async (event) => {
    const editButton = event.target.closest("[data-edit]");
    const deleteButton = event.target.closest("[data-delete]");

    if (editButton) {
      const product = currentProducts.find(
        item => String(item.id) === editButton.dataset.edit
      );

      if (product) openEdit(product);
    }

    if (deleteButton) {
      const id = deleteButton.dataset.delete;

      if (!confirm("¿Seguro que querés eliminar este producto?")) return;

      const { error } = await supabase
        .from("products")
        .delete()
        .eq("id", id);

      if (error) {
        message($("adminMessage"), error.message, "error");
        return;
      }

      message(
        $("adminMessage"),
        "Producto eliminado correctamente.",
        "success"
      );

      await loadProducts();
    }
  });

  function openEdit(product) {
    productForm.reset();

    $("productId").value = product.id;
    $("productName").value = product.name || "";
    $("productCategory").value = product.cat || "";
    $("productPressure").value = product.pressure || "";
    $("productFlow").value = product.flow || "";
    $("productConnection").value = product.connection || "";
    $("productDescription").value = product.description || "";
    $("productImage").value = product.image_url || "";

    const specs = product.technical_specs || {};

    $("productFamily").value = specs.family || "";
    $("productPage").value = specs.page || "";
    $("productStock").value =
      product.in_stock === true
        ? "in_stock"
        : product.in_stock === false
          ? "out_of_stock"
          : "";
    $("productHomes").value = specs.homes || "";
    $("productComfort").value = specs.comfort || "";
    $("productSource").value = specs.source || "";
    $("productPosition").value = product.position ?? 0;
    $("productActive").checked = product.active !== false;

    $("productSpecs").value = JSON.stringify(specs, null, 2);

    resetImageSelection(product.image_url || "");

    $("dialogTitle").textContent = "Editar producto";
    message($("formMessage"), "");

    productDialog.classList.remove("hidden");
  }

  
  // GUARDAR PRODUCTO
  
  productForm.addEventListener("submit", async (event) => {
    event.preventDefault();

    const id = $("productId").value;
    const button = $("saveProductButton");

    let technicalSpecs;

    try {
      technicalSpecs = JSON.parse($("productSpecs").value || "{}");

      if (
        !technicalSpecs ||
        Array.isArray(technicalSpecs) ||
        typeof technicalSpecs !== "object"
      ) {
        throw new Error("Los datos técnicos deben ser un objeto JSON.");
      }

    } catch (error) {
      message(
        $("formMessage"),
        "Los datos técnicos no son válidos: " + error.message,
        "error"
      );
      return;
    }

    technicalSpecs = {
      ...technicalSpecs,
      family: $("productFamily").value.trim(),
      page: $("productPage").value
        ? Number($("productPage").value)
        : null,
      homes: $("productHomes").value.trim(),
      comfort: $("productComfort").value.trim(),
      source: $("productSource").value.trim()
    };

    if (
      !$("productName").value.trim() ||
      !$("productCategory").value.trim()
    ) {
      message(
        $("formMessage"),
        "Completá el nombre y la categoría.",
        "error"
      );
      return;
    }

    button.disabled = true;
    button.textContent = "Guardando...";
    message($("formMessage"), "Guardando producto...");

    try {
      let imageUrl = $("productImage").value.trim();

      // Si se seleccionó un archivo, se sube a Supabase.
      if (selectedImageFile) {
        message($("formMessage"), "Subiendo imagen...");
        imageUrl = await uploadProductImage(selectedImageFile);
      }

      const product = {
        name: $("productName").value.trim(),
        cat: $("productCategory").value.trim(),
        pressure: $("productPressure").value.trim(),
        flow: $("productFlow").value.trim(),
        connection: $("productConnection").value.trim(),
        description: $("productDescription").value.trim(),
        image_url: imageUrl,
        technical_specs: technicalSpecs,
        in_stock: $("productStock").value === "in_stock",
        active: $("productActive").checked,
        position: Number($("productPosition").value) || 0
      };

      let result;

      if (id) {
        result = await supabase
          .from("products")
          .update(product)
          .eq("id", id);
      } else {
        result = await supabase
          .from("products")
          .insert(product);
      }

      if (result.error) {
        throw new Error(result.error.message);
      }

      productDialog.classList.add("hidden");
      resetImageSelection("");

      message(
        $("adminMessage"),
        "Producto guardado correctamente.",
        "success"
      );

      await loadProducts();

    } catch (error) {
      message(
        $("formMessage"),
        error.message || "Ocurrió un error al guardar.",
        "error"
      );

    } finally {
      button.disabled = false;
      button.textContent = "Guardar producto";
    }
  });

  // -----------------------------
  // EVENTOS DE IMAGEN
  // -----------------------------

  const imageFileInput = $("productImageFile");

  if (imageFileInput) {
    imageFileInput.addEventListener("change", handleImageSelection);
  }

  const imageUrlInput = $("productImage");

  if (imageUrlInput) {
    imageUrlInput.addEventListener("input", () => {
      if (selectedImageFile) {
        selectedImageFile = null;
        if (imageFileInput) imageFileInput.value = "";
      }

      setImagePreview(imageUrlInput.value.trim());
    });
  }

  // -----------------------------
  // CERRAR VENTANA
  // -----------------------------

  document.querySelectorAll("[data-close-dialog]").forEach(element => {
    element.addEventListener("click", () => {
      productDialog.classList.add("hidden");
      resetImageSelection("");
    });
  });

  supabase?.auth.onAuthStateChange((event) => {
    if (event === "SIGNED_OUT") showLogin();
  });

  checkSession();
})();
