import React, { useEffect, useState, useCallback } from 'react';
import apiClient from '../utils/api';
import { useAuth } from '../context/AuthContext';
import { Plus, X } from 'lucide-react';

const LIMIT = 15;

export const Branches: React.FC = () => {
  const { user } = useAuth();
  const [branches, setBranches] = useState<any[]>([]);
  const [companies, setCompanies] = useState<any[]>([]);
  const [selectedCompany, setSelectedCompany] = useState('');
  const [page, setPage] = useState(0);
  const [total, setTotal] = useState(0);
  const [loading, setLoading] = useState(false);
  const [showForm, setShowForm] = useState(false);
  const [formLoading, setFormLoading] = useState(false);
  const [actionLoading, setActionLoading] = useState<string | null>(null);
  const [error, setError] = useState('');
  const [form, setForm] = useState({ name: '', code: '', email: '', phone: '', city: '', address: '', manager: '' });

  const isSuperAdmin = user?.role === 'SUPER_ADMIN';

  useEffect(() => {
    if (isSuperAdmin) {
      apiClient.listCompanies(100, 0).then(res => {
        const data = res.data.data;
        const list = data?.companies ?? data?.rows ?? (Array.isArray(data) ? data : []);
        setCompanies(list);
        if (list.length > 0 && !selectedCompany) setSelectedCompany(list[0].id);
      }).catch(() => {});
    } else if (user?.companyId) {
      setSelectedCompany(user.companyId);
    }
  }, [isSuperAdmin, user]);

  const load = useCallback(async () => {
    if (!selectedCompany) return;
    setLoading(true);
    try {
      const res = await apiClient.listBranches(selectedCompany, LIMIT, page * LIMIT);
      const data = res.data.data;
      setBranches(data?.branches ?? data?.rows ?? (Array.isArray(data) ? data : []));
      setTotal(data?.total ?? data?.count ?? 0);
    } catch {/* silent */}
    finally { setLoading(false); }
  }, [selectedCompany, page]);

  useEffect(() => { load(); }, [load]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setFormLoading(true);
    try {
      await apiClient.createBranch(selectedCompany, form);
      setShowForm(false); setForm({ name: '', code: '', email: '', phone: '', city: '', address: '', manager: '' });
      await load();
    } catch (err: any) { setError(err.response?.data?.error || err.response?.data?.details?.join(', ') || 'Failed'); }
    finally { setFormLoading(false); }
  };

  const handleToggleStatus = async (branch: any) => {
    const newStatus = branch.status === 'ACTIVE' ? 'INACTIVE' : 'ACTIVE';
    if (!window.confirm(`Change branch "${branch.name}" status to ${newStatus}?`)) return;
    setActionLoading(branch.id);
    try {
      await apiClient.updateBranchStatus(selectedCompany, branch.id, newStatus);
      await load();
    } catch (err: any) { setError(err.response?.data?.error || 'Failed'); }
    finally { setActionLoading(null); }
  };

  const totalPages = Math.ceil(total / LIMIT);

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">Branches</h1>
        {selectedCompany && (
          <button className="btn btn-primary" onClick={() => setShowForm(true)}><Plus size={16} /> New Branch</button>
        )}
      </div>

      {isSuperAdmin && companies.length > 0 && (
        <div style={{ marginBottom: 16 }}>
          <select value={selectedCompany} onChange={e => { setSelectedCompany(e.target.value); setPage(0); }} style={{ width: 260 }}>
            {companies.map((c: any) => <option key={c.id} value={c.id}>{c.name}</option>)}
          </select>
        </div>
      )}

      {showForm && (
        <div className="card">
          <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 16 }}>
            <h3 style={{ fontWeight: 600 }}>New Branch</h3>
            <button className="btn btn-ghost" onClick={() => setShowForm(false)} style={{ padding: '4px 8px' }}><X size={16} /></button>
          </div>
          {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '8px 12px', borderRadius: 6, marginBottom: 12, fontSize: 13 }}>{error}</div>}
          <form onSubmit={handleSubmit}>
            <div className="form-grid">
              <div className="form-group"><label>Branch Name *</label><input value={form.name} onChange={e => setForm(p => ({ ...p, name: e.target.value }))} required /></div>
              <div className="form-group"><label>Branch Code *</label><input value={form.code} onChange={e => setForm(p => ({ ...p, code: e.target.value }))} required /></div>
              <div className="form-group"><label>Email</label><input type="email" value={form.email} onChange={e => setForm(p => ({ ...p, email: e.target.value }))} /></div>
              <div className="form-group"><label>Phone</label><input value={form.phone} onChange={e => setForm(p => ({ ...p, phone: e.target.value }))} /></div>
              <div className="form-group"><label>City</label><input value={form.city} onChange={e => setForm(p => ({ ...p, city: e.target.value }))} /></div>
              <div className="form-group"><label>Manager</label><input value={form.manager} onChange={e => setForm(p => ({ ...p, manager: e.target.value }))} /></div>
              <div className="form-group full"><label>Address</label><input value={form.address} onChange={e => setForm(p => ({ ...p, address: e.target.value }))} /></div>
            </div>
            <div style={{ display: 'flex', gap: 10, marginTop: 12 }}>
              <button type="submit" className="btn btn-primary" disabled={formLoading}>{formLoading ? 'Saving...' : 'Create Branch'}</button>
              <button type="button" className="btn btn-ghost" onClick={() => setShowForm(false)}>Cancel</button>
            </div>
          </form>
        </div>
      )}

      <div className="card">
        {loading ? <div className="loading-spinner">Loading branches...</div> : !selectedCompany ? (
          <div className="empty-state"><h3>Select a company</h3></div>
        ) : branches.length === 0 ? (
          <div className="empty-state"><h3>No branches yet</h3></div>
        ) : (
          <>
            <div className="table-wrapper">
              <table>
                <thead><tr><th>Name</th><th>Code</th><th>City</th><th>Phone</th><th>Manager</th><th>Status</th><th>Actions</th></tr></thead>
                <tbody>
                  {branches.map((b: any) => (
                    <tr key={b.id}>
                      <td><strong>{b.name}</strong></td>
                      <td><code style={{ fontSize: 12 }}>{b.code}</code></td>
                      <td>{b.city || '—'}</td>
                      <td>{b.phone || '—'}</td>
                      <td>{b.manager || '—'}</td>
                      <td><span className={`badge badge-${b.status?.toLowerCase()}`}>{b.status}</span></td>
                      <td>
                        <button
                          className="btn btn-ghost"
                          style={{ padding: '4px 8px', fontSize: 12 }}
                          onClick={() => handleToggleStatus(b)}
                          disabled={actionLoading === b.id}
                        >
                          {actionLoading === b.id ? '...' : (b.status === 'ACTIVE' ? 'Deactivate' : 'Activate')}
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {totalPages > 1 && (
              <div className="pagination">
                <button className="btn btn-ghost" onClick={() => setPage(p => p - 1)} disabled={page === 0}>Prev</button>
                <span>Page {page + 1} of {totalPages}</span>
                <button className="btn btn-ghost" onClick={() => setPage(p => p + 1)} disabled={page + 1 >= totalPages}>Next</button>
              </div>
            )}
          </>
        )}
      </div>
    </>
  );
};
