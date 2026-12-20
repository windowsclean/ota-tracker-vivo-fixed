const state = {
  devices: [],
  brandFilter: "ALL",
  mode: "auto",
  selectedModel: "",
  history: [],
};

const HISTORY_KEY = "vivo_india_ota_history_v1";

const els = {
  presetChips: document.getElementById("presetChips"),
  modelInput: document.getElementById("modelInput"),
  swInput: document.getElementById("swInput"),
  publicModelInput: document.getElementById("publicModelInput"),
  hwVerInput: document.getElementById("hwVerInput"),
  vgcSwInput: document.getElementById("vgcSwInput"),
  vgcCuInput: document.getElementById("vgcCuInput"),
  chInput: document.getElementById("chInput"),
  cuInput: document.getElementById("cuInput"),
  cyInput: document.getElementById("cyInput"),
  imeiInput: document.getElementById("imeiInput"),
  hostSelect: document.getElementById("hostSelect"),
  validateBtn: document.getElementById("validateBtn"),
  modelStatus: document.getElementById("modelStatus"),
  otaForm: document.getElementById("otaForm"),
  checkBtn: document.getElementById("checkBtn"),
  resultCard: document.getElementById("resultCard"),
  statusBadge: document.getElementById("statusBadge"),
  resultTitle: document.getElementById("resultTitle"),
  resultMeta: document.getElementById("resultMeta"),
  resultBody: document.getElementById("resultBody"),
  historyList: document.getElementById("historyList"),
  clearHistoryBtn: document.getElementById("clearHistoryBtn"),
};

function escapeHtml(str) {
  return String(str ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function copyText(text, btn) {
  const orig = btn.textContent;
  if (!navigator.clipboard || !navigator.clipboard.writeText) {
    btn.textContent = "Copy unavailable";
    setTimeout(() => {
      btn.textContent = orig;
    }, 1200);
    return;
  }
  navigator.clipboard.writeText(text).then(
    () => {
      btn.textContent = "Copied!";
      setTimeout(() => {
        btn.textContent = orig;
      }, 1200);
    },
    () => {
      btn.textContent = "Copy failed";
      setTimeout(() => {
        btn.textContent = orig;
      }, 1200);
    }
  );
}

function setMode(mode) {
  const allowed = new Set(["auto", "full", "incr"]);
  state.mode = allowed.has(mode) ? mode : "auto";
  document.querySelectorAll("#modeSegmented .seg").forEach((b) => {
    b.classList.toggle("active", b.dataset.mode === state.mode);
  });
}

function normalizeFlag(value) {
  if (value === true || value === 1 || value === "1" || value === "true") return true;
  if (value === false || value === 0 || value === "0" || value === "false") return false;
  return null;
}

function renderPresets() {
  const filtered = state.devices.filter(
    (d) => state.brandFilter === "ALL" || d.brand === state.brandFilter
  );
  els.presetChips.innerHTML = "";
  filtered.forEach((dev) => {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.className = "chip" + (state.selectedModel === dev.model ? " active" : "");
    btn.innerHTML = `
      <span class="chip-title">${escapeHtml(dev.name)}</span>
      <span class="chip-sub">${escapeHtml(dev.model)} · ${escapeHtml(dev.public_model)}</span>
    `;
    btn.addEventListener("click", () => applyPreset(dev));
    els.presetChips.appendChild(btn);
  });
}

function applyPreset(dev) {
  state.selectedModel = dev.model;
  els.modelInput.value = dev.model;
  els.swInput.value = dev.default_sw;
  els.publicModelInput.value = dev.public_model || "";
  els.hwVerInput.value = `${dev.model}MA`;
  els.vgcSwInput.value = dev.vgc_sw || "1.1.1";
  els.vgcCuInput.value = dev.vgc_cu || "V000";
  els.chInput.value = "N";
  els.cuInput.value = "N";
  els.cyInput.value = "IN";
  els.imeiInput.value = "";
  els.modelStatus.textContent = `Selected ${dev.name} (${dev.public_model})`;
  els.modelStatus.className = "hint";
  renderPresets();
}

function loadHistory() {
  try {
    const parsed = JSON.parse(localStorage.getItem(HISTORY_KEY) || "[]");
    state.history = Array.isArray(parsed) ? parsed : [];
  } catch {
    state.history = [];
  }
  renderHistory();
}

function saveHistoryItem(item) {
  state.history = [
    item,
    ...state.history.filter(
      (x) =>
        !(
          x.model === item.model &&
          x.swVersion === item.swVersion &&
          x.mode === item.mode &&
          x.host === item.host &&
          x.publicModel === item.publicModel
        )
    ),
  ].slice(0, 15);
  try {
    localStorage.setItem(HISTORY_KEY, JSON.stringify(state.history));
  } catch {
    // Storage can be unavailable or full; keep the in-memory history.
  }
  renderHistory();
}

function renderHistory() {
  if (!state.history.length) {
    els.historyList.innerHTML =
      '<p class="empty-state">No checks yet. Pick an Indian variant above and tap Check Firmware Update.</p>';
    return;
  }
  els.historyList.innerHTML = "";
  state.history.forEach((item) => {
    const row = document.createElement("div");
    row.className = "history-item";
    const retcodeText = item.retcode ?? "?";
    const statusLabel = item.found
      ? `Found: ${item.targetVersion || "Package"}`
      : `retcode ${retcodeText}`;
    row.innerHTML = `
      <div>
        <div class="history-main">${escapeHtml(item.model)} · ${escapeHtml(item.swVersion)}</div>
        <div class="history-sub">${escapeHtml(statusLabel)} · ${escapeHtml(item.time)}</div>
      </div>
      <span class="badge ${item.found ? "ok" : "warn"}">${item.found ? "FOUND" : escapeHtml(`RC ${retcodeText}`)}</span>
    `;
    row.addEventListener("click", () => {
      els.modelInput.value = item.model;
      els.swInput.value = item.swVersion;
      els.publicModelInput.value = item.publicModel || "";
      if (item.hwVer !== undefined) els.hwVerInput.value = item.hwVer;
      els.vgcSwInput.value = item.vgcSwVer || "17.2.1";
      els.vgcCuInput.value = item.vgcCu || "V000";
      if (item.ch !== undefined) els.chInput.value = item.ch;
      if (item.cu !== undefined) els.cuInput.value = item.cu;
      if (item.cy !== undefined) els.cyInput.value = item.cy;
      els.hostSelect.value = item.host || "sysupgrade-api.vivoglobal.com";
      state.selectedModel = item.model;
      setMode(item.mode || "auto");
      renderPresets();
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
    els.historyList.appendChild(row);
  });
}

async function validateModel() {
  const model = els.modelInput.value.trim();
  if (!model) {
    els.modelStatus.textContent = "Enter a software model first (e.g. PD2453F_EX).";
    els.modelStatus.className = "hint err";
    return;
  }
  els.validateBtn.disabled = true;
  els.modelStatus.textContent = "Verifying model with server...";
  els.modelStatus.className = "hint";
  try {
    const resp = await fetch("/api/validate-model", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        model,
        host: els.hostSelect.value,
        cy: els.cyInput.value.trim() || "IN",
      }),
    });
    const data = await resp.json();
    if (!resp.ok) throw new Error(data.error || "Validation failed");
    if (data.valid) {
      els.modelStatus.textContent = `Verified on ${data.host} (retcode 0)`;
      els.modelStatus.className = "hint ok";
    } else {
      els.modelStatus.textContent = `Not recognized (${data.retcode}: ${data.message})`;
      els.modelStatus.className = "hint err";
    }
  } catch (err) {
    els.modelStatus.textContent = err.message;
    els.modelStatus.className = "hint err";
  } finally {
    els.validateBtn.disabled = false;
  }
}

function renderResult(data) {
  els.resultCard.classList.remove("hidden");
  const modeLabel = data.queriedIsFull ? "Full Package" : "Incremental OTA";
  const fbText = data.fallbackUsed ? " (via Full → Incremental fallback)" : "";
  els.resultMeta.textContent = `${data.host} · ${modeLabel}${fbText}`;

  if (!data.found) {
    els.statusBadge.className = "badge warn";
    els.statusBadge.textContent = `retcode ${data.retcode ?? "?"}`;
    els.resultTitle.textContent = "No Firmware Package Returned";
    els.resultBody.innerHTML = `
      <div class="kv-grid">
        <div class="kv full">
          <div class="kv-label">Server Message</div>
          <div class="kv-value">${escapeHtml(data.message || "No update")}</div>
        </div>
      </div>
      <p class="hint">
        Tips: Ensure the model uses the Indian global code (e.g. <code>PD2453F_EX</code>), verify <code>vgcSwVer</code>/<code>vgcCu</code> in Advanced Parameters, or try switching between Full and Incremental mode.
      </p>
      <div class="action-row">
        <button type="button" class="btn-secondary" id="toggleRawBtn">Show Raw JSON</button>
      </div>
      <pre class="raw-box hidden" id="rawBox">${escapeHtml(JSON.stringify(data.raw, null, 2))}</pre>
    `;
    document.getElementById("toggleRawBtn").addEventListener("click", (e) => {
      const box = document.getElementById("rawBox");
      box.classList.toggle("hidden");
      e.target.textContent = box.classList.contains("hidden") ? "Show Raw JSON" : "Hide Raw JSON";
    });
    return;
  }

  const serverIsFull = normalizeFlag(data.serverIsFull);
  const packageIsFull = serverIsFull !== null ? serverIsFull : Boolean(data.queriedIsFull);
  els.statusBadge.className = "badge ok";
  els.statusBadge.textContent = packageIsFull ? "FULL OTA FOUND" : "INCREMENTAL OTA";
  els.resultTitle.textContent = data.version || "Firmware Package Ready";

  const dlUrl = data.downloadUrl || "";
  const sha = data.sha256 || "";

  els.resultBody.innerHTML = `
    <div class="kv-grid">
      <div class="kv">
        <div class="kv-label">Target Version</div>
        <div class="kv-value">${escapeHtml(data.version || "-")}</div>
      </div>
      <div class="kv">
        <div class="kv-label">Package Size</div>
        <div class="kv-value">${escapeHtml(data.sizeFormatted || "-")}</div>
      </div>
      <div class="kv full">
        <div class="kv-label">Package Filename</div>
        <div class="kv-value mono">${escapeHtml(data.filename || "-")}</div>
      </div>
      <div class="kv full">
        <div class="kv-label">SHA-256 Checksum</div>
        <div class="kv-value mono">${escapeHtml(sha || "Not provided")}</div>
        ${sha ? `<div class="action-row"><button type="button" class="btn-secondary" id="copyShaBtn">Copy SHA-256</button></div>` : ""}
      </div>
      <div class="kv full">
        <div class="kv-label">Official CDN Download Link</div>
        <div class="kv-value mono">${escapeHtml(dlUrl || data.redirError || "Unable to resolve direct URL")}</div>
        <div class="action-row">
          ${dlUrl ? `<a class="link-btn" href="${escapeHtml(dlUrl)}" target="_blank" rel="noopener noreferrer">Download Firmware</a>` : ""}
          ${dlUrl ? `<button type="button" class="btn-secondary" id="copyUrlBtn">Copy URL</button>` : ""}
          ${data.changelogUrl ? `<button type="button" class="btn-secondary" id="loadChangelogBtn">Load Changelog</button>` : ""}
          <button type="button" class="btn-secondary" id="toggleRawBtn">Raw JSON</button>
        </div>
      </div>
    </div>
    <div class="changelog-box hidden" id="changelogBox"></div>
    <pre class="raw-box hidden" id="rawBox">${escapeHtml(JSON.stringify(data.raw, null, 2))}</pre>
  `;

  if (sha) {
    document.getElementById("copyShaBtn").addEventListener("click", (e) => copyText(sha, e.target));
  }
  if (dlUrl) {
    document.getElementById("copyUrlBtn").addEventListener("click", (e) => copyText(dlUrl, e.target));
  }
  if (data.changelogUrl) {
    document.getElementById("loadChangelogBtn").addEventListener("click", async (e) => {
      const box = document.getElementById("changelogBox");
      e.target.disabled = true;
      e.target.textContent = "Loading...";
      try {
        const resp = await fetch("/api/changelog", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ url: data.changelogUrl }),
        });
        const cl = await resp.json();
        if (!resp.ok) throw new Error(cl.error || "Failed to load changelog");
        box.textContent = cl.text || "Empty changelog.";
        box.classList.remove("hidden");
        e.target.textContent = "Changelog Loaded";
      } catch (err) {
        box.textContent = `Changelog fetch failed: ${err.message}`;
        box.classList.remove("hidden");
        e.target.disabled = false;
        e.target.textContent = "Retry Changelog";
      }
    });
  }
  document.getElementById("toggleRawBtn").addEventListener("click", (e) => {
    const box = document.getElementById("rawBox");
    box.classList.toggle("hidden");
    e.target.textContent = box.classList.contains("hidden") ? "Raw JSON" : "Hide JSON";
  });
}

function renderError(msg) {
  els.resultCard.classList.remove("hidden");
  els.statusBadge.className = "badge err";
  els.statusBadge.textContent = "ERROR";
  els.resultTitle.textContent = "Request Failed";
  els.resultMeta.textContent = "";
  els.resultBody.innerHTML = `<p class="hint err">${escapeHtml(msg)}</p>`;
}

async function runCheck(ev) {
  ev.preventDefault();
  const payload = {
    model: els.modelInput.value.trim(),
    swVersion: els.swInput.value.trim(),
    publicModel: els.publicModelInput.value.trim(),
    hwVer: els.hwVerInput.value.trim(),
    vgcSwVer: els.vgcSwInput.value.trim() || "17.2.1",
    vgcCu: els.vgcCuInput.value.trim() || "V000",
    ch: els.chInput.value.trim() || "N",
    cu: els.cuInput.value.trim() || "N",
    cy: els.cyInput.value.trim() || "IN",
    imei: els.imeiInput.value.trim(),
    host: els.hostSelect.value,
    isFull: state.mode !== "incr",
    autoFallback: state.mode === "auto",
  };

  els.checkBtn.disabled = true;
  els.checkBtn.querySelector(".btn-label").textContent = "Checking Vivo OTA Server...";
  try {
    const resp = await fetch("/api/check", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    });
    const data = await resp.json();
    if (!resp.ok) throw new Error(data.error || "Server error");
    renderResult(data);
    saveHistoryItem({
      model: payload.model,
      swVersion: payload.swVersion,
      publicModel: payload.publicModel,
      hwVer: payload.hwVer,
      vgcSwVer: payload.vgcSwVer,
      vgcCu: payload.vgcCu,
      ch: payload.ch,
      cu: payload.cu,
      cy: payload.cy,
      host: payload.host,
      mode: state.mode,
      found: Boolean(data.found),
      retcode: data.retcode,
      targetVersion: data.version || "",
      time: new Date().toLocaleTimeString(),
    });
  } catch (err) {
    renderError(err.message);
  } finally {
    els.checkBtn.disabled = false;
    els.checkBtn.querySelector(".btn-label").textContent = "Check Firmware Update";
  }
}

document.querySelectorAll(".brand-tabs .tab").forEach((btn) => {
  btn.addEventListener("click", () => {
    document.querySelectorAll(".brand-tabs .tab").forEach((b) => b.classList.remove("active"));
    btn.classList.add("active");
    state.brandFilter = btn.dataset.brand;
    renderPresets();
  });
});

document.querySelectorAll("#modeSegmented .seg").forEach((btn) => {
  btn.addEventListener("click", () => {
    setMode(btn.dataset.mode);
  });
});

els.validateBtn.addEventListener("click", validateModel);
els.otaForm.addEventListener("submit", runCheck);
els.clearHistoryBtn.addEventListener("click", () => {
  state.history = [];
  try {
    localStorage.removeItem(HISTORY_KEY);
  } catch {
    // Ignore unavailable storage.
  }
  renderHistory();
});

async function init() {
  loadHistory();
  try {
    const resp = await fetch("/api/devices");
    const data = await resp.json();
    state.devices = data.devices || [];
    if (state.devices.length) {
      applyPreset(state.devices[0]);
    } else {
      renderPresets();
    }
  } catch (err) {
    els.presetChips.innerHTML = `<span class="hint err">Failed to load presets: ${escapeHtml(err.message)}</span>`;
  }
}

init();

if ("serviceWorker" in navigator) {
  window.addEventListener("load", () => {
    navigator.serviceWorker.register("/sw.js").catch(() => {
      // Offline shell is optional; the app works normally without it.
    });
  });
}
