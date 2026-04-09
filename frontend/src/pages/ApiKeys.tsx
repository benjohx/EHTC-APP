import React, { useEffect, useState, useCallback } from 'react';
import apiClient from '../utils/api';
import { useAuth } from '../context/AuthContext';
import { Plus, Trash2, Copy, X, Lock, AlertTriangle } from 'lucide-react';

const ALL_SCOPES = ['shipments:read','shipments:write','payments:read','payments:write'];

export const ApiKeys: React.FC = () => {
  const { user } = useAuth();
  const [keys, setKeys] = useState<any[]>([]);
  const [companies, setCompanies] = useState<any[]>([]);
  const [selectedCompany, setSelectedCompany] = useState('');
  const [selectedCompanyData, setSelectedCompanyData] = useState<any>(null);
  const [loading, setLoading] = useState(false);
  const [showForm, setShowForm] = useState(false);
  const [newKey, setNewKey] = useState<string | null>(null);
  const [formLoading, setFormLoading] = useState(false);
  const [error, setError] = useState('');
  const [form, setForm] = useState({ name: '', scopes: [] as string[] });
  const [copied, setCopied] = useState(false);

  const isSuperAdmin = user?.role === 'SUPER_ADMIN';
  const apiEnabled = isSuperAdmin || selectedCompanyData?.allowApiIntegration;

  // Load companies (super admin) or resolve own company
  useEffect(() => {
    if (isSuperAdmin) {
      apiClient.listCompanies(100, 0).then(res => {
        const data = res.data.data;
        const list = data?.companies ?? data?.rows ?? (Array.isArray(data) ? data : []);
        setCompanies(list);
        if (list.length > 0) { setSelectedCompany(list[0].id); setSelectedCompanyData(list[0]); }
      }).catch(() => {});
    } else if (user?.companyId) {
      setSelectedCompany(user.companyId);
      // Fetch company details to check allowApiIntegration
      apiClient.getCompany(user.companyId).then(res => {
        setSelectedCompanyData(res.data.data);
      }).catch(() => {});
    }
  }, [isSuperAdmin, user]);

  // When super admin switches company
  const handleCompanyChange = (id: string) => {
    setSelectedCompany(id);
    const found = companies.find((c: any) => c.id === id);
    setSelectedCompanyData(found || null);
    setShowForm(false);
    setNewKey(null);
  };

  const load = useCallback(async () => {
    if (!selectedCompany) return;
    setLoading(true);
    try {
      const res = await apiClient.listApiKeys(selectedCompany);
      setKeys(res.data.data || []);
    } catch {/* silent */}
    finally { setLoading(false); }
  }, [selectedCompany]);

  useEffect(() => { load(); }, [load]);

  // Enable API integration (super admin only)
  const handleEnableApi = async () => {
    if (!selectedCompany) return;
    try {
      await apiClient.updateCompany(selectedCompany, { allowApiIntegration: true });
      setSelectedCompanyData((p: any) => ({ ...p, allowApiIntegration: true }));
    } catch (err: any) { alert(err.response?.data?.error || 'Failed'); }
  };

  const toggleScope = (scope: string) => {
    setForm(p => ({
      ...p,
      scopes: p.scopes.includes(scope) ? p.scopes.filter(s => s !== scope) : [...p.scopes, scope],
    }));
  };

  const handleGenerate = async (e: React.FormEvent) => {
    e.preventDefault(); setError(''); setFormLoading(true);
    try {
      const res = await apiClient.generateApiKey(selectedCompany, form);
      setNewKey(res.data.data?.key || null);
      setShowForm(false); setForm({ name: '', scopes: [] });
      await load();
    } catch (err: any) { setError(err.response?.data?.error || 'Failed'); }
    finally { setFormLoading(false); }
  };

  const handleRevoke = async (keyId: string) => {
    if (!window.confirm('Revoke this API key? This cannot be undone.')) return;
    try { await apiClient.revokeApiKey(selectedCompany, keyId); await load(); }
    catch {/* silent */}
  };

  const handleCopy = () => {
    if (!newKey) return;
    navigator.clipboard.writeText(newKey);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">API Keys</h1>
        {apiEnabled && selectedCompany && (
          <button className="btn btn-primary" onClick={() => { setShowForm(true); setError(''); }}>
            <Plus size={16} /> Generate Key
          </button>
        )}
      </div>

      {/* Company selector — SUPER_ADMIN only */}
      {isSuperAdmin && companies.length > 0 && (
        <div style={{ marginBottom: 16 }}>
          <select value={selectedCompany} onChange={e => handleCompanyChange(e.target.value)} style={{ width: 280 }}>
            {companies.map((c: any) => (
              <option key={c.id} value={c.id}>{c.name} {!c.allowApiIntegration ? '(API disabled)' : ''}</option>
            ))}
          </select>
        </div>
      )}

      {/* API integration disabled banner */}
      {selectedCompany && !apiEnabled && (
        <div style={{ background: '#fef9c3', border: '1px solid #fde047', borderRadius: 10, padding: '16px 20px', marginBottom: 20, display: 'flex', alignItems: 'flex-start', gap: 14 }}>
          <AlertTriangle size={22} color="#b45309" style={{ flexShrink: 0, marginTop: 2 }} />
          <div>
            <div style={{ fontWeight: 600, color: '#92400e', marginBottom: 4 }}>API Integration is not enabled for your company</div>
            <div style={{ fontSize: 13, color: '#78350f' }}>
              You cannot generate or use API keys until a Super Admin enables API integration for your company.
              Please contact your system administrator to activate this feature.
            </div>
          </div>
        </div>
      )}

      {/* Super admin: enable API integration inline */}
      {isSuperAdmin && selectedCompanyData && !selectedCompanyData.allowApiIntegration && (
        <div style={{ background: '#f0f9ff', border: '1px solid #bae6fd', borderRadius: 10, padding: '14px 20px', marginBottom: 16, display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 12 }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
            <Lock size={18} color="#0369a1" />
            <span style={{ fontSize: 14, color: '#0c4a6e' }}>
              API integration is <strong>disabled</strong> for <strong>{selectedCompanyData.name}</strong>
            </span>
          </div>
          <button className="btn btn-primary" style={{ fontSize: 13 }} onClick={handleEnableApi}>
            Enable API Integration
          </button>
        </div>
      )}

      {/* New key reveal banner */}
      {newKey && (
        <div style={{ background: '#dcfce7', border: '1px solid #86efac', borderRadius: 10, padding: 18, marginBottom: 16 }}>
          <div style={{ fontWeight: 600, color: '#166534', marginBottom: 10 }}>
            ⚠️ Copy this key now — it will <u>never</u> be shown again!
          </div>
          <div style={{ display: 'flex', gap: 10, alignItems: 'center' }}>
            <code style={{ fontSize: 13, background: '#fff', padding: '8px 12px', borderRadius: 6, flex: 1, wordBreak: 'break-all', border: '1px solid #86efac' }}>{newKey}</code>
            <button className="btn btn-success" onClick={handleCopy} style={{ whiteSpace: 'nowrap' }}>
              <Copy size={14} /> {copied ? 'Copied!' : 'Copy'}
            </button>
            <button className="btn btn-ghost" onClick={() => setNewKey(null)} style={{ padding: '8px' }}><X size={14} /></button>
          </div>
        </div>
      )}

      {/* Generate form */}
      {showForm && apiEnabled && (
        <div className="card">
          <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 16 }}>
            <h3 style={{ fontWeight: 600 }}>Generate API Key</h3>
            <button className="btn btn-ghost" onClick={() => setShowForm(false)} style={{ padding: '4px 8px' }}><X size={16} /></button>
          </div>
          {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '8px 12px', borderRadius: 6, marginBottom: 12, fontSize: 13 }}>{error}</div>}
          <form onSubmit={handleGenerate}>
            <div className="form-group" style={{ marginBottom: 16 }}>
              <label>Key Name *</label>
              <input value={form.name} onChange={e => setForm(p => ({ ...p, name: e.target.value }))} required placeholder="e.g. Production Integration" />
            </div>
            <div style={{ marginBottom: 16 }}>
              <label style={{ fontSize: 13, fontWeight: 500, color: '#475569', display: 'block', marginBottom: 8 }}>Permissions (Scopes)</label>
              <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 8 }}>
                {ALL_SCOPES.map(s => (
                  <label key={s} style={{ display: 'flex', alignItems: 'center', gap: 8, fontSize: 14, cursor: 'pointer', padding: '8px 12px', border: `1px solid ${form.scopes.includes(s) ? '#3b82f6' : '#e2e8f0'}`, borderRadius: 6, background: form.scopes.includes(s) ? '#eff6ff' : '#fff' }}>
                    <input type="checkbox" checked={form.scopes.includes(s)} onChange={() => toggleScope(s)} />
                    <code style={{ fontSize: 12 }}>{s}</code>
                  </label>
                ))}
              </div>
            </div>
            <div style={{ display: 'flex', gap: 10 }}>
              <button type="submit" className="btn btn-primary" disabled={formLoading}>{formLoading ? 'Generating...' : 'Generate Key'}</button>
              <button type="button" className="btn btn-ghost" onClick={() => setShowForm(false)}>Cancel</button>
            </div>
          </form>
        </div>
      )}

      {/* Keys table */}
      <div className="card">
        {loading ? <div className="loading-spinner">Loading keys...</div>
          : !apiEnabled ? (
            <div className="empty-state">
              <Lock size={32} color="#cbd5e1" style={{ marginBottom: 12 }} />
              <h3>API Integration Disabled</h3>
              <p style={{ fontSize: 13 }}>Contact your Super Admin to enable API access for your company.</p>
            </div>
          ) : keys.length === 0 ? (
            <div className="empty-state">
              <h3>No API keys yet</h3>
              <p>Generate a key to allow external integrations.</p>
            </div>
          ) : (
            <div className="table-wrapper">
              <table>
                <thead>
                  <tr><th>Name</th><th>Prefix</th><th>Scopes</th><th>Status</th><th>Last Used</th><th>Expires</th><th></th></tr>
                </thead>
                <tbody>
                  {keys.map((k: any) => (
                    <tr key={k.id}>
                      <td><strong>{k.name}</strong></td>
                      <td><code style={{ fontSize: 12 }}>{k.prefix}...</code></td>
                      <td>{(k.scopes || []).map((s: string) => <span key={s} style={{ fontSize: 11, background: '#e0f2fe', color: '#075985', borderRadius: 4, padding: '2px 6px', marginRight: 4 }}>{s}</span>)}</td>
                      <td><span className={`badge badge-${k.status?.toLowerCase()}`}>{k.status}</span></td>
                      <td>{k.lastUsedAt ? new Date(k.lastUsedAt).toLocaleDateString() : 'Never'}</td>
                      <td>{k.expiresAt ? new Date(k.expiresAt).toLocaleDateString() : 'No expiry'}</td>
                      <td>
                        {k.status === 'ACTIVE' && (
                          <button className="btn btn-danger" style={{ padding: '4px 10px', fontSize: 12 }} onClick={() => handleRevoke(k.id)}>
                            <Trash2 size={13} /> Revoke
                          </button>
                        )}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
      </div>
    </>
  );
};
