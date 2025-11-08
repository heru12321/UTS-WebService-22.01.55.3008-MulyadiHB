async function submitPengembalian(e){
  e.preventDefault();
  const peminjaman_id = parseInt(document.getElementById('peminjaman-id').value);
  const tanggal_kembali = document.getElementById('tanggal-kembali').value;
  const kondisi = document.getElementById('kondisi').value;
  const staf_id = 1;
  const payload = { peminjaman_id, tanggal_kembali, staf_id, kondisi };
  const res = await fetch(`${API_BASE}/pengembalian`, { method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify(payload) });
  if (!res.ok) return alert('Gagal input pengembalian');
  alert('Pengembalian dicatat');
  window.location.href = '/pages/pengembalian-list.html';
}

document.addEventListener('DOMContentLoaded', ()=>{
  const form = document.getElementById('form-pengembalian');
  if (form) form.addEventListener('submit', submitPengembalian);
});
