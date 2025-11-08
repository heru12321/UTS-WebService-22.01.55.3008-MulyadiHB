const API_BASE = 'http://localhost:8000';
const APP_NAME = 'MUL - Sistem Perpustakaan';

function saveSession(user){
  localStorage.setItem('mul_user', JSON.stringify(user));
}
function getSession(){
  return JSON.parse(localStorage.getItem('mul_user') || 'null');
}
function logout(){
  localStorage.removeItem('mul_user');
  window.location.href = '/pages/login.html';
}
async function login(emailOrUsername, password){
  // Try staf first
  const stafRes = await fetch(`${API_BASE}/staf?filter=email,eq,${encodeURIComponent(emailOrUsername)}`);
  if (stafRes.ok){
    const staf = await stafRes.json();
    if (staf.length && staf[0].password === password){
      saveSession({role: staf[0].peran, id: staf[0].id, name: staf[0].nama, type: 'staf'});
      return {ok:true};
    }
  }
  // Try anggota by username or email
  const anggotaRes = await fetch(`${API_BASE}/anggota?filter=username,eq,${encodeURIComponent(emailOrUsername)}`);
  if (anggotaRes.ok){
    const ang = await anggotaRes.json();
    if (ang.length && ang[0].password === password){
      saveSession({role: 'anggota', id: ang[0].id, name: ang[0].nama, type: 'anggota'});
      return {ok:true};
    }
  }
  // try by email for anggota
  const anggotaRes2 = await fetch(`${API_BASE}/anggota?filter=email,eq,${encodeURIComponent(emailOrUsername)}`);
  if (anggotaRes2.ok){
    const ang2 = await anggotaRes2.json();
    if (ang2.length && ang2[0].password === password){
      saveSession({role: 'anggota', id: ang2[0].id, name: ang2[0].nama, type: 'anggota'});
      return {ok:true};
    }
  }
  return {ok:false, message: 'User tidak ditemukan atau password salah'};
}

function requireAuth(allowedRoles){
  const user = getSession();
  if (!user) window.location.href = '/pages/login.html';
  if (allowedRoles && !allowedRoles.includes(user.role) && user.role !== 'admin'){
    alert('Akses ditolak');
    window.location.href = '/pages/login.html';
  }
  return user;
}
