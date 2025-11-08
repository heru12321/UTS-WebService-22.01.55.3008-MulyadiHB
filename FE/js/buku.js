async function loadBukuList(){
  const res = await fetch(`${API_BASE}/records/buku?join=kategori,penulis,penerbit`);
  const data = await res.json();
  const tbody = document.getElementById('buku-tbody');
  console.log(data);
  if (!tbody) return;
  tbody.innerHTML = data.records.map(b => `
    <tr>
      <td>${b.id}</td>
      <td><a href="/pages/buku-detail.html?id=${b.id}">${b.judul}</a></td>
      <td>${b.kategori_id?b.kategori_id.nama:'-'}</td>
      <td>${b.tahun_terbit||'-'}</td>
      <td>${b.jumlah}</td>
      <td>${b.jumlah_tersedia}</td>
      <td><button ${b.jumlah_tersedia==0?'disabled':''} onclick="startPinjam(${b.id})">Pinjam</button></td>
    </tr>`).join('');
}

function startPinjam(bukuId){
  // redirect to peminjaman create with buku preselected
  window.location.href = `/pages/peminjaman-create.html?buku_id=${bukuId}`;
}

document.addEventListener('DOMContentLoaded', loadBukuList);
