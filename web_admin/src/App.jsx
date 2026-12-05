import React, { useState } from 'react';

const MENU_ITEMS = [
  'Dashboard Overview',
  'User Management',
  'Host Management',
  'Live Management',
  'Wallet & Finance',
  'Gift Management',
  'PK & Event',
  'Report & Moderation',
  'System Settings',
];

export default function App() {
  const [activeMenu, setActiveMenu] = useState(MENU_ITEMS[0]);

  return (
    <div style={{ display: 'flex', minHeight: '100vh', backgroundColor: '#090c14', color: '#f8fafc', fontFamily: 'system-ui, sans-serif' }}>
      <aside style={{ width: 240, backgroundColor: '#111625', borderRight: '1px solid #1e293b', padding: 16 }}>
        <h2 style={{ marginTop: 0, fontSize: 18 }}>Lumina Admin</h2>
        <p style={{ fontSize: 12, color: '#94a3b8' }}>Role: ADMIN (RBAC Protected)</p>
        <nav style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
          {MENU_ITEMS.map((item) => (
            <button
              key={item}
              onClick={() => setActiveMenu(item)}
              style={{
                textAlign: 'left',
                padding: '10px 12px',
                borderRadius: 8,
                border: 'none',
                cursor: 'pointer',
                backgroundColor: activeMenu === item ? '#6d28d9' : 'transparent',
                color: '#f8fafc',
                fontSize: 13,
              }}
            >
              {item}
            </button>
          ))}
        </nav>
      </aside>
      <main style={{ flex: 1, padding: 24 }}>
        <h1 style={{ marginTop: 0 }}>{activeMenu}</h1>
        <p style={{ color: '#94a3b8' }}>Panel administrasi aktif untuk modul <strong>{activeMenu}</strong>.</p>
      </main>
    </div>
  );
}
