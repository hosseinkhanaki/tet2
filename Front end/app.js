const API = "http://127.0.0.1:8000";

/* ----------------- TOKEN ----------------- */
function getToken() {
  return localStorage.getItem("token");
}
function setToken(t) {
  localStorage.setItem("token", t);
}
function clearToken() {
  localStorage.removeItem("token");
}

/* ----------------- AUTH GUARD ----------------- */
if (location.pathname.includes("dashboard") && !getToken()) {
  location.href = "index.html";
}

/* ----------------- LOGIN ----------------- */
const loginForm = document.getElementById("loginForm");
if (loginForm) {
  loginForm.addEventListener("submit", async (e) => {
    e.preventDefault();
    const fd = new FormData(loginForm);

    const res = await fetch(API + "/token", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        username: fd.get("username"),
        password: fd.get("password"),
      }),
    });

    if (!res.ok) {
      document.getElementById("loginError").innerText = "Invalid username or password";
      return;
    }

    const data = await res.json();
    setToken(data.access_token);
    location.href = "dashboard.html";
  });
}

/* ----------------- LOGOUT ----------------- */
function logout() {
  clearToken();
  location.href = "index.html";
}

/* ----------------- HEADERS ----------------- */
function authHeaders(isJson = false) {
  const h = { Authorization: "Bearer " + getToken() };
  if (isJson) h["Content-Type"] = "application/json";
  return h;
}

/* ----------------- SAFE READ ----------------- */
async function safeErrorText(res) {
  try {
    const j = await res.json();
    return JSON.stringify(j);
  } catch {
    try { return await res.text(); } catch { return "Unknown error"; }
  }
}

/* ----------------- CONFIG (MATCHES YOUR BACKEND) ----------------- */
const sections = {
  users: {
    title: "Users",
    list: "/users/",
    get: (id) => `/users/${id}`,
    create: "/users/admin/",
    update: (id) => `/users/${id}`,
    del: null, // no delete endpoint in your backend
    fields: [
      { name: "username", type: "text" },
      { name: "password", type: "text" },
      { name: "fullname", type: "text" },
      { name: "email", type: "email" },
      { name: "phone_number", type: "text" },
      { name: "role_id", type: "number" },
    ],
    cols: ["user_id", "username", "fullname", "email", "phone_number", "role_id", "disabled", "created_at"],
  },

  province: {
    title: "Province",
    list: "/province/",
    create: "/province/",
    del: (row) => `/province/${encodeURIComponent(row.province)}`,
    fields: [{ name: "province", type: "text" }],
    cols: ["id", "province", "created_at"],
  },

  city: {
    title: "City",
    list: "/city/",
    create: "/city/",
    del: (row) => `/city/${encodeURIComponent(row.city)}`,
    fields: [
      { name: "city", type: "text" },
      { name: "province_id", type: "number" },
    ],
    cols: ["id", "city", "province_id", "created_at"],
  },

  village: {
    title: "Village",
    list: "/village/",
    create: "/village/",
    del: (row) => `/village/${encodeURIComponent(row.village)}`,
    fields: [
      { name: "village", type: "text" },
      { name: "city_id", type: "number" },
    ],
    cols: ["id", "village", "city_id", "created_at"],
  },

  factory: {
    title: "Factory",
    list: "/factory/",
    create: "/factory/",
    del: (row) => `/factory/${encodeURIComponent(row.factory_name)}`,
    fields: [{ name: "factory_name", type: "text" }],
    cols: ["id", "factory_name", "created_at"],
  },

  "measure-unit": {
    title: "Measure Unit",
    list: "/measure-unit/",
    create: "/measure-unit/",
    del: (row) => `/measure-unit/${encodeURIComponent(row.unit_name)}`,
    fields: [{ name: "unit_name", type: "text" }],
    cols: ["id", "unit_name", "created_at"],
  },

  pesticide: {
    title: "Pesticide",
    list: "/pesticide/",
    create: "/pesticide/",
    del: (row) => `/pesticide/${encodeURIComponent(row.pesticide_name)}`,
    fields: [
      { name: "pesticide_name", type: "text" },
      { name: "measure_unit_id", type: "number" },
    ],
    cols: ["id", "pesticide_name", "measure_unit_id", "created_at"],
  },
};

let currentSection = "users";
let editingUserId = null;

/* ----------------- DASHBOARD INIT ----------------- */
if (location.pathname.includes("dashboard")) {
  document.addEventListener("DOMContentLoaded", () => {
    openSection("users"); // after login go directly to users
  });
}

/* ----------------- DOM HELPERS ----------------- */
function el(id) { return document.getElementById(id); }

/* ----------------- OPEN SECTION ----------------- */
function openSection(name) {
  currentSection = name;
  editingUserId = null;

  const sec = sections[name];

  el("sectionTitle").innerText = sec.title;
  el("formTitle").innerText = "Create";

  // Users search visible only on users
  el("searchBox").classList.toggle("hidden", name !== "users");

  // Build form
  const formFields = el("formFields");
  formFields.innerHTML = "";
  sec.fields.forEach((f) => {
    formFields.innerHTML += `
      <div>
        <label style="font-size:12px; opacity:.7;">${f.name}</label>
        <input name="${f.name}" type="${f.type}" placeholder="${f.name}">
      </div>
    `;
  });

  // Bind submit
  const createForm = el("createForm");
  createForm.onsubmit = async (e) => {
    e.preventDefault();
    const fd = new FormData(createForm);
    const payload = Object.fromEntries(fd.entries());

    // Convert numeric fields
    for (const k in payload) {
      if (k.endsWith("_id") || k === "role_id") {
        payload[k] = payload[k] === "" ? payload[k] : Number(payload[k]);
      }
    }

    // Decide create/update (only users has update)
    let url = sec.create;
    let method = "POST";

    if (name === "users" && editingUserId !== null) {
      url = sec.update(editingUserId);
      method = "PUT";
    }

    const res = await fetch(API + url, {
      method,
      headers: authHeaders(true),
      body: JSON.stringify(payload),
    });

    if (!res.ok) {
      alert((method === "POST" ? "Create" : "Update") + " failed: " + await safeErrorText(res));
      return;
    }

    createForm.reset();
    editingUserId = null;
    el("formTitle").innerText = "Create";

    await loadTable();
  };

  loadTable();
}

/* ----------------- NORMALIZE LIST RESPONSE ----------------- */
function normalizeItems(data) {
  if (Array.isArray(data)) return data;
  if (data && typeof data === "object") {
    if (Array.isArray(data.items)) return data.items;
  }
  return [];
}

/* ----------------- LOAD TABLE (GET ALL) ----------------- */
async function loadTable() {
  const sec = sections[currentSection];

  const res = await fetch(API + sec.list, {
    headers: authHeaders(false),
  });

  if (!res.ok) {
    alert("Get list failed: " + await safeErrorText(res));
    return;
  }

  const data = await res.json();

  // ✅ FIX: users list always comes in { items: [...] }
  let items;
  if (currentSection === "users") {
    items = (data && Array.isArray(data.items)) ? data.items : [];
  } else {
    items = normalizeItems(data);
  }

  el("tableHead").innerHTML =
    "<tr>" +
    sec.cols.map((c) => `<th>${c}</th>`).join("") +
    "<th>Actions</th></tr>";

  el("tableBody").innerHTML = items.map((row) => {
    const cells = sec.cols.map((c) => `<td>${row?.[c] ?? ""}</td>`).join("");

    let actions = "";

    if (currentSection === "users") {
      actions = `<button type="button" class="ghost" onclick='startEditUser(${row.user_id})'>Edit</button>`;
    } else if (sec.del) {
      actions = `<button type="button" class="danger" onclick='deleteRow(${JSON.stringify(row)})'>Delete</button>`;
    }

    return `<tr>${cells}<td>${actions}</td></tr>`;
  }).join("");
}


/* ----------------- DELETE (NON-USERS) ----------------- */
async function deleteRow(row) {
  const sec = sections[currentSection];
  if (!sec.del) return;

  if (!confirm("Delete record?")) return;

  const res = await fetch(API + sec.del(row), {
    method: "DELETE",
    headers: authHeaders(false),
  });

  if (!res.ok) {
    alert("Delete failed: " + await safeErrorText(res));
    return;
  }

  loadTable();
}

/* ----------------- USERS: SEARCH BY ID ----------------- */
async function searchUser() {
  const id = el("searchId").value.trim();
  if (!id) return;

  const sec = sections.users;

  const res = await fetch(API + sec.get(id), {
    headers: authHeaders(false),
  });

  if (!res.ok) {
    alert("User not found: " + await safeErrorText(res));
    return;
  }

  const u = await res.json();

  // render just one row
  el("tableHead").innerHTML =
    "<tr>" +
    sec.cols.map((c) => `<th>${c}</th>`).join("") +
    "<th>Actions</th></tr>";

  el("tableBody").innerHTML = `
    <tr>
      ${sec.cols.map((c) => `<td>${u?.[c] ?? ""}</td>`).join("")}
      <td><button type="button" class="ghost" onclick="startEditUser(${u.user_id})">Edit</button></td>
    </tr>
  `;
}

/* ----------------- USERS: EDIT ----------------- */
async function startEditUser(userId) {
  const sec = sections.users;

  const res = await fetch(API + sec.get(userId), {
    headers: authHeaders(false),
  });

  if (!res.ok) {
    alert("Get user failed: " + await safeErrorText(res));
    return;
  }

  const u = await res.json();

  editingUserId = userId;
  el("formTitle").innerText = `Edit User (ID: ${userId})`;

  // fill the same form (no modal; reliable)
  const createForm = el("createForm");
  sec.fields.forEach((f) => {
    const inp = createForm.querySelector(`[name="${f.name}"]`);
    if (inp) inp.value = (u?.[f.name] ?? "");
  });

  // scroll to form
  createForm.scrollIntoView({ behavior: "smooth", block: "start" });
}

function resetUserForm() {
  if (currentSection !== "users") return;
  editingUserId = null;
  el("formTitle").innerText = "Create";
  el("createForm").reset();
  loadTable();
}
