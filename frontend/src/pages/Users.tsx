import React, { useEffect, useState, useCallback } from 'react';
import apiClient from '../utils/api';
import { useAuth } from '../context/AuthContext';
import { Plus, X, Search, Pencil, Trash2 } from 'lucide-react';

const ROLES = ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER','TRANSPORTER'];
const STATUSES = ['ACTIVE','INACTIVE','SUSPENDED'];
const LIMIT = 15;

const roleColor: Record<string, string> = {
  SUPER_ADMIN: '#7c3aed', COMPANY_ADMIN: '#1d4ed8', DISPATCH_AGENT: '#0369a1',
  RECOVERY_OFFICER: '#b45309', COMPANY_AGENT: '#047857', INDEPENDENT_USER: '#475569',
  TRANSPORTER: '#0f766e',
};

const emptyCreate = () => ({ firstName: '', lastName: '', email: '', phone: '', password: '', role: 'COMPANY_AGENT', companyId: '', branchId: '' });

export const Users: React.FC = () => {
  const { user: currentUser } = useAuth();
  const [users, setUsers] = useState<any[]>([]);
  const [companies, setCompanies] = useState<any[]>([]);
  const [branches, setBranches] = useState<any[]>([]);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(0);
  const [loading, setLoading] = useState(true);
  const [search, setSearch] = useState('');
  const [roleFilter, setRoleFilter] = useState('');
  const [statusFilter, setStatusFilter] = useState('');
  const [companyFilter, setCompanyFilter] = useState('');
  const [error, setError] = useState('');

  // Create
  const [showCreate, setShowCreate] = useState(false);
  const [createLoading, setCreateLoading] = useState(false);
  const [createForm, setCreateForm] = useState(emptyCreate());
  const [showCreatePwd, setShowCreatePwd] = useState(false);

  // Edit
  const [editTarget, setEditTarget] = useState<any | null>(null);
  const [editForm, setEditForm] = useState({ firstName: '', lastName: '', email: '', phone: '', role: '', status: '', companyId: '', branchId: '', password: '' });
  const [editLoading, setEditLoading] = useState(false);
  const [showEditPwd, setShowEditPwd] = useState(false);

  const isSuperAdmin = currentUser?.role === 'SUPER_ADMIN';
  const isCompanyAdmin = currentUser?.role === 'COMPANY_ADMIN';
  const availableRoles = isSuperAdmin ? ROLES : ROLES.filter(r => r !== 'SUPER_ADMIN');

  // Load companies (SUPER_ADMIN only)
  useEffect(() => {
    if (isSuperAdmin) {
      apiClient.listCompanies(100, 0).then(res => {
        const data = res.data.data;
        setCompanies(data?.companies ?? data?.rows ?? (Array.isArray(data) ? data : []));
      }).catch(() => {});
    }
  }, [isSuperAdmin]);

  // Load branches for COMPANY_ADMIN based on their companyId
  useEffect(() => {
    if (isCompanyAdmin && currentUser?.companyId) {
      apiClient.listBranches(currentUser.companyId, 100, 0).then(res => {
        const data = res.data.data;
        setBranches(data?.branches ?? data?.rows ?? (Array.isArray(data) ? data : []));
      }).catch(() => {});
    }
  }, [isCompanyAdmin, currentUser?.companyId]);

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const companyId = companyFilter || (!isSuperAdmin ? currentUser?.companyId : undefined);
      const res = await apiClient.listUsers(companyId, LIMIT, page * LIMIT);
      const data = res.data.data;
      let list = data?.users ?? data?.rows ?? (Array.isArray(data) ? data : []);
      if (roleFilter) list = list.filter((u: any) => u.role === roleFilter);
      if (statusFilter) list = list.filter((u: any) => u.status === statusFilter);
      if (search) list = list.filter((u: any) =>
        `${u.firstName} ${u.lastName} ${u.email}`.toLowerCase().includes(search.toLowerCase())
      );
      setUsers(list);
      setTotal(data?.total ?? data?.count ?? list.length);
    } catch {/* silent */}
    finally { setLoading(false); }
  }, [page, search, roleFilter, statusFilter, companyFilter, isSuperAdmin, currentUser]);

  useEffect(() => { load(); }, [load]);

  // ── Create ──
  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setCreateLoading(true);
    try {
      // COMPANY_ADMIN: never send companyId — backend enforces it from JWT.
      // SUPER_ADMIN: send companyId only when explicitly selected.
      const payload: any = {
        firstName: createForm.firstName,
        lastName: createForm.lastName,
        email: createForm.email,
        phone: createForm.phone || undefined,
        password: createForm.password,
        role: createForm.role,
        branchId: createForm.branchId || undefined,
      };
      if (isSuperAdmin && createForm.companyId) {
        payload.companyId = createForm.companyId;
      }
      await apiClient.createUser(payload);
      setShowCreate(false); setCreateForm(emptyCreate()); await load();
    } catch (err: any) {
      setError(err.response?.data?.error || err.response?.data?.details?.join(', ') || 'Failed');
    } finally { setCreateLoading(false); }
  };

  // ── Edit ──
  const openEdit = (u: any) => {
    setEditTarget(u);
    setEditForm({
      firstName: u.firstName, lastName: u.lastName, email: u.email,
      phone: u.phone || '', role: u.role, status: u.status,
      companyId: u.companyId || '', branchId: u.branchId || '', password: '',
    });
    setShowEditPwd(false); setError('');
  };

  const handleEdit = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setEditLoading(true);
    try {
      const payload: any = { ...editForm };
      if (!payload.password) delete payload.password;
      if (!payload.branchId) payload.branchId = null; // allow clearing branch
      // COMPANY_ADMIN must never send companyId — backend strips it anyway.
      if (!isSuperAdmin) delete payload.companyId;
      if (isSuperAdmin && !payload.companyId) delete payload.companyId;
      await apiClient.updateUser(editTarget.id, payload);
      setEditTarget(null); await load();
    } catch (err: any) {
      setError(err.response?.data?.error || err.response?.data?.details?.join(', ') || 'Failed');
    } finally { setEditLoading(false); }
  };

  // ── Toggle status ──
  const handleToggleStatus = async (u: any) => {
    const newStatus = u.status === 'ACTIVE' ? 'INACTIVE' : 'ACTIVE';
    if (!window.confirm(`${newStatus === 'ACTIVE' ? 'Activate' : 'Deactivate'} user "${u.firstName} ${u.lastName}"?`)) return;
    try {
      await apiClient.updateUser(u.id, { status: newStatus });
      await load();
    } catch (err: any) { alert(err.response?.data?.error || 'Failed'); }
  };

  const totalPages = Math.ceil(total / LIMIT);

  const branchName = (branchId: string) => {
    const b = branches.find((b: any) => b.id === branchId);
    return b ? b.name : '—';
  };

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">Users</h1>
        <button className="btn btn-primary" onClick={() => { setShowCreate(true); setError(''); }}><Plus size={16} /> New User</button>
      </div>

      {/* ── Create form ── */}
      {showCreate && (
        <div className="card">
          <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 16 }}>
            <h3 style={{ fontWeight: 600 }}>New User</h3>
            <button className="btn btn-ghost" onClick={() => setShowCreate(false)} style={{ padding: '4px 8px' }}><X size={16} /></button>
          </div>
          {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '8px 12px', borderRadius: 6, marginBottom: 12, fontSize: 13 }}>{error}</div>}
          <form onSubmit={handleCreate}>
            <div className="form-grid">
              <div className="form-group"><label>First Name *</label><input value={createForm.firstName} onChange={e => setCreateForm(p => ({ ...p, firstName: e.target.value }))} required /></div>
              <div className="form-group"><label>Last Name *</label><input value={createForm.lastName} onChange={e => setCreateForm(p => ({ ...p, lastName: e.target.value }))} required /></div>
              <div className="form-group"><label>Email *</label><input type="email" value={createForm.email} onChange={e => setCreateForm(p => ({ ...p, email: e.target.value }))} required /></div>
              <div className="form-group"><label>Phone</label><input value={createForm.phone} onChange={e => setCreateForm(p => ({ ...p, phone: e.target.value }))} placeholder="+250..." /></div>
              <div className="form-group"><label>Role *</label>
                <select value={createForm.role} onChange={e => setCreateForm(p => ({ ...p, role: e.target.value }))}>
                  {availableRoles.map(r => <option key={r} value={r}>{r.replace(/_/g, ' ')}</option>)}
                </select>
              </div>
              {isSuperAdmin && (
                <div className="form-group"><label>Company</label>
                  <select value={createForm.companyId} onChange={e => setCreateForm(p => ({ ...p, companyId: e.target.value }))}>
                    <option value="">— None —</option>
                    {companies.map((c: any) => <option key={c.id} value={c.id}>{c.name}</option>)}
                  </select>
                </div>
              )}
              {isCompanyAdmin && branches.length > 0 && (
                <div className="form-group"><label>Branch</label>
                  <select value={createForm.branchId} onChange={e => setCreateForm(p => ({ ...p, branchId: e.target.value }))}>
                    <option value="">— No Branch —</option>
                    {branches.map((b: any) => <option key={b.id} value={b.id}>{b.name}</option>)}
                  </select>
                </div>
              )}
              <div className="form-group full">
                <label>Password *</label>
                <div style={{ position: 'relative' }}>
                  <input type={showCreatePwd ? 'text' : 'password'} value={createForm.password} onChange={e => setCreateForm(p => ({ ...p, password: e.target.value }))} required placeholder="Min 8 chars, uppercase + lowercase + number" style={{ width: '100%', paddingRight: 70 }} />
                  <button type="button" onClick={() => setShowCreatePwd(p => !p)} style={{ position: 'absolute', right: 10, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: 12, color: '#64748b' }}>{showCreatePwd ? 'Hide' : 'Show'}</button>
                </div>
              </div>
            </div>
            <div style={{ display: 'flex', gap: 10, marginTop: 16 }}>
              <button type="submit" className="btn btn-primary" disabled={createLoading}>{createLoading ? 'Creating...' : 'Create User'}</button>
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
              <h3 style={{ fontWeight: 600 }}>Edit User — {editTarget.firstName} {editTarget.lastName}</h3>
              <button className="btn btn-ghost" onClick={() => setEditTarget(null)} style={{ padding: '4px 8px' }}><X size={16} /></button>
            </div>
            {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '8px 12px', borderRadius: 6, marginBottom: 12, fontSize: 13 }}>{error}</div>}
            <form onSubmit={handleEdit}>
              <div className="form-grid">
                <div className="form-group"><label>First Name *</label><input value={editForm.firstName} onChange={e => setEditForm(p => ({ ...p, firstName: e.target.value }))} required /></div>
                <div className="form-group"><label>Last Name *</label><input value={editForm.lastName} onChange={e => setEditForm(p => ({ ...p, lastName: e.target.value }))} required /></div>
                <div className="form-group"><label>Email *</label><input type="email" value={editForm.email} onChange={e => setEditForm(p => ({ ...p, email: e.target.value }))} required /></div>
                <div className="form-group"><label>Phone</label><input value={editForm.phone} onChange={e => setEditForm(p => ({ ...p, phone: e.target.value }))} /></div>
                <div className="form-group"><label>Role</label>
                  <select value={editForm.role} onChange={e => setEditForm(p => ({ ...p, role: e.target.value }))}>
                    {availableRoles.map(r => <option key={r} value={r}>{r.replace(/_/g, ' ')}</option>)}
                  </select>
                </div>
                <div className="form-group"><label>Status</label>
                  <select value={editForm.status} onChange={e => setEditForm(p => ({ ...p, status: e.target.value }))}>
                    {STATUSES.map(s => <option key={s} value={s}>{s}</option>)}
                  </select>
                </div>
                {isSuperAdmin && (
                  <div className="form-group"><label>Company</label>
                    <select value={editForm.companyId} onChange={e => setEditForm(p => ({ ...p, companyId: e.target.value }))}>
                      <option value="">— None —</option>
                      {companies.map((c: any) => <option key={c.id} value={c.id}>{c.name}</option>)}
                    </select>
                  </div>
                )}
                {isCompanyAdmin && branches.length > 0 && (
                  <div className="form-group"><label>Branch</label>
                    <select value={editForm.branchId} onChange={e => setEditForm(p => ({ ...p, branchId: e.target.value }))}>
                      <option value="">— No Branch —</option>
                      {branches.map((b: any) => <option key={b.id} value={b.id}>{b.name}</option>)}
                    </select>
                  </div>
                )}
                <div className="form-group full">
                  <label>New Password <span style={{ color: '#94a3b8', fontSize: 12 }}>(leave blank to keep current)</span></label>
                  <div style={{ position: 'relative' }}>
                    <input type={showEditPwd ? 'text' : 'password'} value={editForm.password} onChange={e => setEditForm(p => ({ ...p, password: e.target.value }))} placeholder="Min 8 chars..." style={{ width: '100%', paddingRight: 70 }} />
                    <button type="button" onClick={() => setShowEditPwd(p => !p)} style={{ position: 'absolute', right: 10, top: '50%', transform: 'translateY(-50%)', background: 'none', border: 'none', cursor: 'pointer', fontSize: 12, color: '#64748b' }}>{showEditPwd ? 'Hide' : 'Show'}</button>
                  </div>
                </div>
              </div>
              <div style={{ display: 'flex', gap: 10, marginTop: 16 }}>
                <button type="submit" className="btn btn-primary" disabled={editLoading}>{editLoading ? 'Saving...' : 'Save Changes'}</button>
                <button type="button" className="btn btn-ghost" onClick={() => setEditTarget(null)}>Cancel</button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ── Filters ── */}
      <div className="card">
        <div style={{ display: 'flex', gap: 12, marginBottom: 16, flexWrap: 'wrap' }}>
          <div style={{ position: 'relative', flex: 1, minWidth: 200 }}>
            <Search size={15} style={{ position: 'absolute', left: 10, top: '50%', transform: 'translateY(-50%)', color: '#94a3b8' }} />
            <input placeholder="Search name or email..." value={search} onChange={e => { setSearch(e.target.value); setPage(0); }} style={{ paddingLeft: 32, width: '100%' }} />
          </div>
          <select value={roleFilter} onChange={e => { setRoleFilter(e.target.value); setPage(0); }} style={{ width: 180 }}>
            <option value="">All Roles</option>
            {availableRoles.map(r => <option key={r} value={r}>{r.replace(/_/g, ' ')}</option>)}
          </select>
          <select value={statusFilter} onChange={e => { setStatusFilter(e.target.value); setPage(0); }} style={{ width: 140 }}>
            <option value="">All Statuses</option>
            {STATUSES.map(s => <option key={s} value={s}>{s}</option>)}
          </select>
          {isSuperAdmin && (
            <select value={companyFilter} onChange={e => { setCompanyFilter(e.target.value); setPage(0); }} style={{ width: 200 }}>
              <option value="">All Companies</option>
              {companies.map((c: any) => <option key={c.id} value={c.id}>{c.name}</option>)}
            </select>
          )}
        </div>

        {loading ? <div className="loading-spinner">Loading users...</div> : users.length === 0 ? (
          <div className="empty-state"><h3>No users found</h3></div>
        ) : (
          <>
            <div className="table-wrapper">
              <table>
                <thead>
                  <tr>
                    <th>Name</th><th>Email</th><th>Phone</th><th>Role</th>
                    {isCompanyAdmin && <th>Branch</th>}
                    <th>Status</th><th>Last Login</th><th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {users.map((u: any) => (
                    <tr key={u.id}>
                      <td><strong>{u.firstName} {u.lastName}</strong></td>
                      <td style={{ fontSize: 13 }}>{u.email}</td>
                      <td style={{ fontSize: 13 }}>{u.phone || '—'}</td>
                      <td>
                        <span style={{ fontSize: 11, fontWeight: 600, padding: '2px 8px', borderRadius: 4, background: roleColor[u.role] + '20', color: roleColor[u.role] }}>
                          {u.role.replace(/_/g, ' ')}
                        </span>
                      </td>
                      {isCompanyAdmin && (
                        <td style={{ fontSize: 13 }}>
                          {u.branchId ? branchName(u.branchId) : <span style={{ color: '#94a3b8' }}>—</span>}
                        </td>
                      )}
                      <td><span className={`badge badge-${u.status?.toLowerCase()}`}>{u.status}</span></td>
                      <td style={{ fontSize: 12, color: '#64748b' }}>{u.lastLogin ? new Date(u.lastLogin).toLocaleDateString() : 'Never'}</td>
                      <td>
                        <div style={{ display: 'flex', gap: 6 }}>
                          <button className="btn btn-ghost" style={{ padding: '4px 8px' }} title="Edit" onClick={() => openEdit(u)}>
                            <Pencil size={13} />
                          </button>
                          {u.id !== currentUser?.id && u.role !== 'SUPER_ADMIN' && (
                            <button
                              className="btn btn-ghost"
                              style={{ padding: '4px 8px', color: u.status === 'ACTIVE' ? '#ef4444' : '#22c55e' }}
                              title={u.status === 'ACTIVE' ? 'Deactivate' : 'Activate'}
                              onClick={() => handleToggleStatus(u)}
                            >
                              {u.status === 'ACTIVE' ? <Trash2 size={13} /> : <span style={{ fontSize: 12 }}>↻</span>}
                            </button>
                          )}
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', marginTop: 12 }}>
              <span style={{ fontSize: 13, color: '#64748b' }}>{total} user{total !== 1 ? 's' : ''} total</span>
              {totalPages > 1 && (
                <div className="pagination">
                  <button className="btn btn-ghost" onClick={() => setPage(p => p - 1)} disabled={page === 0}>Prev</button>
                  <span>Page {page + 1} of {totalPages}</span>
                  <button className="btn btn-ghost" onClick={() => setPage(p => p + 1)} disabled={page + 1 >= totalPages}>Next</button>
                </div>
              )}
            </div>
          </>
        )}
      </div>
    </>
  );
};
