async function loadAnggotaSelect(){
  const sel = document.getElementById('anggota-select');
  const res = await fetch(`${API_BASE}/anggota`);
  const arr = await res.json();
  sel.innerHTML = arr.map(a => `<option value="${a.id}">${a.kode_anggota} - ${a.nama}</option>`).join('');
}

async function loadBukuSelect(preselect){
  const sel = document.getElementById('buku-select');
  const res = await fetch(`${API_BASE}/buku`);
  const arr = await res.json();
  sel.innerHTML = arr.map(b => `<option value="${b.id}" data-tersedia="${b.jumlah_tersedia}" ${preselect==b.id?'selected':''}>${b.judul} (${b.jumlah_tersedia} tersedia)</option>`).join('');
}

async function submitPeminjaman(e){
  e.preventDefault();
  const anggota_id = parseInt(document.getElementById('anggota-select').value);
  const buku_id = parseInt(document.getElementById('buku-select').value);
  const durasi = parseInt(document.getElementById('durasi').value) || 7;
  const today = new Date().toISOString().slice(0,10);
  const jatuh = new Date(); jatuh.setDate(jatuh.getDate() + durasi);
  const tanggal_jatuh_tempo = jatuh.toISOString().slice(0,10);
  const payload = { anggota_id, buku_id, staf_id: 1, tanggal_pinjam: today, tanggal_jatuh_tempo };
  const res = await fetch(`${API_BASE}/peminjaman`, {
    method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify(payload)
  });
  if (!res.ok) return alert('Gagal membuat peminjaman');
  // decrement buku jumlah_tersedia
  const bookRes = await fetch(`${API_BASE}/buku/${buku_id}`); const book = await bookRes.json();
  await fetch(`${API_BASE}/buku/${buku_id}`, { method:'PATCH', headers:{'Content-Type':'application/json'}, body: JSON.stringify({ jumlah_tersedia: book.jumlah_tersedia - 1 }) });
  alert('Peminjaman berhasil');
  window.location.href = '/pages/peminjaman-list.html';
}

document.addEventListener('DOMContentLoaded', ()=>{
  const params = new URLSearchParams(window.location.search);
  const buku_id = params.get('buku_id');
  loadAnggotaSelect();
  loadBukuSelect(buku_id?parseInt(buku_id):null);
  const form = document.getElementById('form-peminjaman');
  if (form) form.addEventListener('submit', submitPeminjaman);
});
