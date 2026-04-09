import React, { useEffect, useState, useCallback } from 'react';
import apiClient from '../utils/api';
import { useAuth } from '../context/AuthContext';
import { RefreshCw, Webhook, Lock, AlertTriangle } from 'lucide-react';

const LIMIT = 20;
const deliveryColor = (s: string) =>
  ({ DELIVERED: 'delivered', FAILED: 'failed', PENDING: 'pending', RETRYING: 'in-transit' }[s] || 'pending');

export const Webhooks: React.FC = () => {
  const { user } = useAuth();
  const [events, setEvents] = useState<any[]>([]);
  const [companies, setCompanies] = useState<any[]>([]);
  const [selectedCompany, setSelectedCompany] = useState('');
  const [selectedCompanyData, setSelectedCompanyData] = useState<any>(null);
  const [page, setPage] = useState(0);
  const [total, setTotal] = useState(0);
  const [loading, setLoading] = useState(false);
  const [retrying, setRetrying] = useState<string | null>(null);

  const isSuperAdmin = user?.role === 'SUPER_ADMIN';
  const webhooksEnabled = isSuperAdmin || selectedCompanyData?.allowWebhooks;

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
      apiClient.getCompany(user.companyId).then(res => {
        setSelectedCompanyData(res.data.data);
      }).catch(() => {});
    }
  }, [isSuperAdmin, user]);

  const handleCompanyChange = (id: string) => {
    setSelectedCompany(id);
    setPage(0);
    const found = companies.find((c: any) => c.id === id);
    setSelectedCompanyData(found || null);
  };

  const load = useCallback(async () => {
    if (!selectedCompany) return;
    setLoading(true);
    try {
      const res = await apiClient.listWebhookEvents(selectedCompany, LIMIT, page * LIMIT);
      const data = res.data.data;
      setEvents(data?.events ?? data?.rows ?? (Array.isArray(data) ? data : []));
      setTotal(data?.total ?? data?.count ?? 0);
    } catch {/* silent */}
    finally { setLoading(false); }
  }, [selectedCompany, page]);

  useEffect(() => { load(); }, [load]);

  const handleRetry = async (id: string) => {
    setRetrying(id);
    try { await apiClient.retryWebhookEvent(id); await load(); }
    catch {/* silent */}
    finally { setRetrying(null); }
  };

  const handleEnableWebhooks = async () => {
    if (!selectedCompany) return;
    try {
      await apiClient.updateCompany(selectedCompany, { allowWebhooks: true });
      setSelectedCompanyData((p: any) => ({ ...p, allowWebhooks: true }));
    } catch (err: any) { alert(err.response?.data?.error || 'Failed'); }
  };

  const totalPages = Math.ceil(total / LIMIT);

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">Webhook Events</h1>
        <button className="btn btn-ghost" onClick={load}><RefreshCw size={15} /> Refresh</button>
      </div>

      {/* Company selector — SUPER_ADMIN only */}
      {isSuperAdmin && companies.length > 0 && (
        <div style={{ marginBottom: 16 }}>
          <select value={selectedCompany} onChange={e => handleCompanyChange(e.target.value)} style={{ width: 280 }}>
            {companies.map((c: any) => (
              <option key={c.id} value={c.id}>{c.name} {!c.allowWebhooks ? '(Webhooks disabled)' : ''}</option>
            ))}
          </select>
        </div>
      )}

      {/* Webhooks disabled — COMPANY_ADMIN view */}
      {selectedCompany && !webhooksEnabled && (
        <div style={{ background: '#fef9c3', border: '1px solid #fde047', borderRadius: 10, padding: '16px 20px', marginBottom: 20, display: 'flex', alignItems: 'flex-start', gap: 14 }}>
          <AlertTriangle size={22} color="#b45309" style={{ flexShrink: 0, marginTop: 2 }} />
          <div>
            <div style={{ fontWeight: 600, color: '#92400e', marginBottom: 4 }}>Webhooks are not enabled for your company</div>
            <div style={{ fontSize: 13, color: '#78350f' }}>
              Webhook delivery is inactive. Contact your Super Admin to enable webhooks for your company so shipment and payment events can be pushed to your systems.
            </div>
          </div>
        </div>
      )}

      {/* Super admin enable inline */}
      {isSuperAdmin && selectedCompanyData && !selectedCompanyData.allowWebhooks && (
        <div style={{ background: '#f0f9ff', border: '1px solid #bae6fd', borderRadius: 10, padding: '14px 20px', marginBottom: 16, display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 12 }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
            <Lock size={18} color="#0369a1" />
            <span style={{ fontSize: 14, color: '#0c4a6e' }}>
              Webhooks are <strong>disabled</strong> for <strong>{selectedCompanyData.name}</strong>
            </span>
          </div>
          <button className="btn btn-primary" style={{ fontSize: 13 }} onClick={handleEnableWebhooks}>
            Enable Webhooks
          </button>
        </div>
      )}

      <div className="card">
        {loading ? (
          <div className="loading-spinner">Loading events...</div>
        ) : !webhooksEnabled ? (
          <div className="empty-state">
            <Lock size={32} color="#cbd5e1" style={{ marginBottom: 12 }} />
            <h3>Webhooks Disabled</h3>
            <p style={{ fontSize: 13 }}>Contact your Super Admin to enable webhook delivery for your company.</p>
          </div>
        ) : events.length === 0 ? (
          <div className="empty-state">
            <Webhook size={32} color="#cbd5e1" style={{ marginBottom: 12 }} />
            <h3>No webhook events yet</h3>
            <p style={{ fontSize: 13 }}>Events will appear here when shipments or payments are created.</p>
          </div>
        ) : (
          <>
            <div className="table-wrapper">
              <table>
                <thead>
                  <tr><th>Event Type</th><th>Delivery</th><th>Attempts</th><th>Webhook URL</th><th>Last Error</th><th>Created</th><th></th></tr>
                </thead>
                <tbody>
                  {events.map((e: any) => (
                    <tr key={e.id}>
                      <td><code style={{ fontSize: 12 }}>{e.eventType}</code></td>
                      <td><span className={`badge badge-${deliveryColor(e.deliveryStatus)}`}>{e.deliveryStatus}</span></td>
                      <td style={{ textAlign: 'center' }}>{e.deliveryAttempts}</td>
                      <td style={{ maxWidth: 180, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap', fontSize: 12 }}>{e.webhookUrl || '—'}</td>
                      <td style={{ maxWidth: 200, fontSize: 12, color: '#ef4444' }}>{e.lastError ? e.lastError.slice(0, 60) : '—'}</td>
                      <td style={{ whiteSpace: 'nowrap', fontSize: 12 }}>{new Date(e.createdAt).toLocaleString()}</td>
                      <td>
                        {['FAILED','PENDING'].includes(e.deliveryStatus) && (
                          <button className="btn btn-ghost" style={{ padding: '4px 10px', fontSize: 12 }} onClick={() => handleRetry(e.id)} disabled={retrying === e.id}>
                            <RefreshCw size={12} /> {retrying === e.id ? '...' : 'Retry'}
                          </button>
                        )}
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
