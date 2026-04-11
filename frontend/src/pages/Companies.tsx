import React, { useEffect, useState, useCallback } from 'react';
import apiClient from '../utils/api';
import { Plus, X, Building2, User, Pencil, Trash2, ToggleLeft, ToggleRight } from 'lucide-react';

const LIMIT = 15;
const emptyForm = () => ({
  name: '', registrationNumber: '', email: '', phone: '', city: '', address: '', currency: 'RWF',
  adminFirstName: '', adminLastName: '', adminEmail: '', adminPhone: '', adminPassword: '',
});

export const Companies: React.FC = () => {
  const [companies, setCompanies] = useState<any[]>([]);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(0);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  // Create form
  const [showCreate, setShowCreate] = useState(false);
  const [createLoading, setCreateLoading] = useState(false);
  const [form, setForm] = useState(emptyForm());
  const [showPassword, setShowPassword] = useState(false);

  // Edit modal
  const [editTarget, setEditTarget] = useState<any | null>(null);
  const [editForm, setEditForm] = useState({ name: '', registrationNumber: '', email: '', phone: '', city: '', address: '', taxId: '' });
  const [editLoading, setEditLoading] = useState(false);

  const set = (f: string, v: string) => setForm(p => ({ ...p, [f]: v }));

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const res = await apiClient.listCompanies(LIMIT, page * LIMIT);
      const data = res.data.data;
      setCompanies(data?.companies ?? (Array.isArray(data) ? data : []));
      setTotal(data?.total ?? data?.count ?? 0);
    } catch {/* silent */}
    finally { setLoading(false); }
  }, [page]);

  useEffect(() => { load(); }, [load]);

  // ── Create ────────────────────────────────────────────────────────
  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setCreateLoading(true);
    try {
      await apiClient.createCompany(form);
      setShowCreate(false); setForm(emptyForm()); await load();
    } catch (err: any) {
      const details = err.response?.data?.details;
      setError(details?.length ? details.join(' • ') : err.response?.data?.error || 'Failed');
    } finally { setCreateLoading(false); }
  };

  // ── Edit ──────────────────────────────────────────────────────────
  const openEdit = (c: any) => {
    setEditTarget(c);
    setEditForm({ name: c.name, registrationNumber: c.registrationNumber || '', email: c.email || '', phone: c.phone || '', city: c.city || '', address: c.address || '', taxId: c.taxId || '' });
    setError('');
  };

  const handleEdit = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setEditLoading(true);
    try {
      await apiClient.updateCompany(editTarget.id, editForm);
      setEditTarget(null); await load();
    } catch (err: any) {
      setError(err.response?.data?.error || 'Failed to update');
    } finally { setEditLoading(false); }
  };

  // ── Status toggle ─────────────────────────────────────────────────
  const handleStatusToggle = async (c: any) => {
    const next = c.status === 'ACTIVE' ? 'SUSPENDED' : 'ACTIVE';
    if (!window.confirm(`${next === 'SUSPENDED' ? 'Suspend' : 'Activate'} company "${c.name}"?`)) return;
    try { await apiClient.setCompanyStatus(c.id, next); await load(); }
    catch (err: any) { alert(err.response?.data?.error || 'Failed'); }
  };

  // ── Delete ────────────────────────────────────────────────────────
  const handleDelete = async (c: any) => {
    if (!window.confirm(`Deactivate company "${c.name}"? All its users will be deactivated too.`)) return;
    try { await apiClient.deleteCompany(c.id); await load(); }
    catch (err: any) { alert(err.response?.data?.error || 'Failed'); }
  };

  const totalPages = Math.ceil(total / LIMIT);

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">Companies</h1>
        <button className="btn btn-primary" onClick={() => { setShowCreate(true); setError(''); }}>
          <Plus size={16} /> New Company
        </button>
      </div>

      {/* ── Create form ── */}
      {showCreate && (
        <div className="card">
          <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 20 }}>
            <h3 style={{ fontWeight: 600 }}>New Company</h3>
            <button className="btn btn-ghost" onClick={() => setShowCreate(false)} style={{ padding: '4px 8px' }}><X size={16} /></button>
          </div>
          {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '10px 14px', borderRadius: 6, marginBottom: 16, fontSize: 13 }}>{error}</div>}
          <form onSubmit={handleCreate}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 12 }}>
              <Building2 size={16} color="#3b82f6" />
              <span style={{ fontWeight: 600, fontSize: 14 }}>Company Information</span>
            </div>
            <div className="form-grid" style={{ marginBottom: 24 }}>
              <div className="form-group"><label>Company Name *</label><input value={form.name} onChange={e => set('name', e.target.value)} required /></div>
              <div className="form-group"><label>Registration #</label><input value={form.registrationNumber} onChange={e => set('registrationNumber', e.target.value)} /></div>
              <div className="form-group"><label>Company Email</label><input type="email" value={form.email} onChange={e => set('email', e.target.value)} /></div>
              <div className="form-group"><label>Company Phone</label><input value={form.phone} onChange={e => set('phone', e.target.value)} /></div>
              <div className="form-group"><label>City</label><input value={form.city} onChange={e => set('city', e.target.value)} /></div>
              <div className="form-group"><label>Address</label><input value={form.address} onChange={e => set('address', e.target.value)} /></div>
            </div>
            <div style={{ borderTop: '1px solid #e2e8f0', paddingTop: 20, marginBottom: 12 }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 12 }}>
                <User size={16} color="#22c55e" />
                <span style={{ fontWeight: 600, fontSize: 14 }}>Company Admin Account</span>
                <span style={{ fontSize: 12, color: '#94a3b8' }}>(required to log in as this company)</span>
              </div>
              <div className="form-grid">
                <div className="form-group"><label>First Name *</label><input value={form.adminFirstName} onChange={e => set('adminFirstName', e.target.value)} required /></div>
                <div className="form-group"><label>Last Name</label><input value={form.adminLastName} onChange={e => set('adminLastName', e.target.value)} /></div>
                <div className="form-group"><label>Admin Email *</label><input type="email" value={form.adminEmail} onChange={e => set('adminEmail', e.target.value)} required /></div>
                <div className="form-group"><label>Admin Phone</label><input value={form.adminPhone} onChange={e => set('adminPhone', e.target.value)} /></div>
                <div className="form-group full">
                  <label>Password *</label>
                  <div style={{ position: 'relative' }}>
                    <input type={showPassword ? 'text' : 'password'} value={form.adminPassword} onChange={e => set('adminPassword', e.target.value)} required placeholder="Min 8 chars, uppercase + lowercase + number" style={{ width: '100%', paddingRight: 70 }} />
                    <button type="button" onClick={() => setShowPassword(p => !p)} style={{ position: 'absolute', right: 10, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: 12, color: '#64748b' }}>
                      {showPassword ? 'Hide' : 'Show'}
                    </button>
                  </div>
                </div>
              </div>
            </div>
            <div style={{ display: 'flex', gap: 10, marginTop: 8 }}>
              <button type="submit" className="btn btn-primary" disabled={createLoading}>{createLoading ? 'Creating...' : 'Create Company & Admin'}</button>
              <button type="button" className="btn btn-ghost" onClick={() => setShowCreate(false)}>Cancel</button>
            </div>
          </form>
        </div>
      )}

      {/* ── Edit modal ── */}
      {editTarget && (
        <div style={{ position: 'fixed', inset: 0, background: 'rgba(0,0,0,0.4)', zIndex: 100, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          <div style={{ background: '#fff', borderRadius: 12, padding: 28, width: 560, maxHeight: '90vh', overflowY: 'auto' }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 20 }}>
              <h3 style={{ fontWeight: 600 }}>Edit Company</h3>
              <button className="btn btn-ghost" onClick={() => setEditTarget(null)} style={{ padding: '4px 8px' }}><X size={16} /></button>
            </div>
            {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '10px 14px', borderRadius: 6, marginBottom: 16, fontSize: 13 }}>{error}</div>}
            <form onSubmit={handleEdit}>
              <div className="form-grid">
                <div className="form-group"><label>Company Name *</label><input value={editForm.name} onChange={e => setEditForm(p => ({ ...p, name: e.target.value }))} required /></div>
                <div className="form-group"><label>Registration #</label><input value={editForm.registrationNumber} onChange={e => setEditForm(p => ({ ...p, registrationNumber: e.target.value }))} /></div>
                <div className="form-group"><label>Email</label><input type="email" value={editForm.email} onChange={e => setEditForm(p => ({ ...p, email: e.target.value }))} /></div>
                <div className="form-group"><label>Phone</label><input value={editForm.phone} onChange={e => setEditForm(p => ({ ...p, phone: e.target.value }))} /></div>
                <div className="form-group"><label>City</label><input value={editForm.city} onChange={e => setEditForm(p => ({ ...p, city: e.target.value }))} /></div>
                <div className="form-group"><label>Tax ID</label><input value={editForm.taxId} onChange={e => setEditForm(p => ({ ...p, taxId: e.target.value }))} /></div>
                <div className="form-group full"><label>Address</label><input value={editForm.address} onChange={e => setEditForm(p => ({ ...p, address: e.target.value }))} /></div>
              </div>
              <div style={{ display: 'flex', gap: 10, marginTop: 16 }}>
                <button type="submit" className="btn btn-primary" disabled={editLoading}>{editLoading ? 'Saving...' : 'Save Changes'}</button>
                <button type="button" className="btn btn-ghost" onClick={() => setEditTarget(null)}>Cancel</button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ── Table ── */}
      <div className="card">
        {loading ? <div className="loading-spinner">Loading companies...</div> : companies.length === 0 ? (
          <div className="empty-state"><h3>No companies yet</h3></div>
        ) : (
          <>
            <div className="table-wrapper">
              <table>
                <thead>
                  <tr><th>Name</th><th>Reg #</th><th>Email</th><th>Phone</th><th>City</th><th>Status</th><th>API</th><th>Webhooks</th><th>Actions</th></tr>
                </thead>
                <tbody>
                  {companies.map((c: any) => (
                    <tr key={c.id}>
                      <td><strong>{c.name}</strong></td>
                      <td>{c.registrationNumber || '—'}</td>
                      <td style={{ fontSize: 13 }}>{c.email || '—'}</td>
                      <td style={{ fontSize: 13 }}>{c.phone || '—'}</td>
                      <td>{c.city || '—'}</td>
                      <td><span className={`badge badge-${c.status?.toLowerCase()}`}>{c.status}</span></td>
                      <td><span className={`badge ${c.allowApiIntegration ? 'badge-active' : 'badge-inactive'}`}>{c.allowApiIntegration ? 'ON' : 'OFF'}</span></td>
                      <td><span className={`badge ${c.allowWebhooks ? 'badge-active' : 'badge-inactive'}`}>{c.allowWebhooks ? 'ON' : 'OFF'}</span></td>
                      <td>
                        <div style={{ display: 'flex', gap: 6 }}>
                          <button className="btn btn-ghost" style={{ padding: '4px 8px' }} title="Edit" onClick={() => openEdit(c)}>
                            <Pencil size={13} />
                          </button>
                          <button
                            className="btn btn-ghost"
                            style={{ padding: '4px 8px', color: c.status === 'ACTIVE' ? '#f59e0b' : '#22c55e' }}
                            title={c.status === 'ACTIVE' ? 'Suspend' : 'Activate'}
                            onClick={() => handleStatusToggle(c)}
                          >
                            {c.status === 'ACTIVE' ? <ToggleRight size={15} /> : <ToggleLeft size={15} />}
                          </button>
                          <button className="btn btn-ghost" style={{ padding: '4px 8px', color: '#ef4444' }} title="Deactivate" onClick={() => handleDelete(c)}>
                            <Trash2 size={13} />
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {totalPages > 1 && (
              <div className="pagination">
                <button className="btn btn-ghost" onClick={() => setPage(p => p - 1)} disabled={page === 0}>Prev</button>
                <span>Page {page + 1} of {totalPages} — {total} total</span>
                <button className="btn btn-ghost" onClick={() => setPage(p => p + 1)} disabled={page + 1 >= totalPages}>Next</button>
              </div>
            )}
          </>
        )}
      </div>
    </>
  );
};
