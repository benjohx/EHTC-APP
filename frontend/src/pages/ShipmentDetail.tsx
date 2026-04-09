import React, { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import apiClient from '../utils/api';
import { useAuth } from '../context/AuthContext';
import { ArrowLeft, CheckCircle, Truck, MapPin, Package, CreditCard } from 'lucide-react';

const statusColor = (s: string) => s.toLowerCase().replace(/_/g, '-');

export const ShipmentDetail: React.FC = () => {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const { user } = useAuth();
  const [shipment, setShipment] = useState<any>(null);
  const [tracking, setTracking] = useState<any[]>([]);
  const [transporters, setTransporters] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [actionLoading, setActionLoading] = useState(false);
  const [error, setError] = useState('');

  const canPay = user?.role === 'INDEPENDENT_USER';

  // Dispatch form state
  const [showDispatchForm, setShowDispatchForm] = useState(false);
  const [dispatchForm, setDispatchForm] = useState({ transporterId: '', notes: '' });

  // Deliver form state
  const [showDeliverForm, setShowDeliverForm] = useState(false);
  const [deliverForm, setDeliverForm] = useState({ deliveryType: 'FULL', deliveryNotes: '' });

  const load = async () => {
    if (!id) return;
    try {
      const [shipRes, trackRes] = await Promise.all([
        apiClient.getShipment(id),
        apiClient.getTrackingHistory(id),
      ]);
      setShipment(shipRes.data.data);
      setTracking(trackRes.data.data || []);
    } catch { setError('Failed to load shipment'); }
    finally { setLoading(false); }
  };

  const loadTransporters = async () => {
    try {
      const res = await apiClient.listTransporters();
      setTransporters(res.data.data || []);
    } catch {}
  };

  useEffect(() => { load(); }, [id]);

  useEffect(() => {
    if (showDispatchForm && transporters.length === 0) {
      loadTransporters();
    }
  }, [showDispatchForm]);

  const canManage = user && ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT'].includes(user.role);
  const canReceive = user && ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT'].includes(user.role);
  const canReceiveAtBranch = user?.role === 'COMPANY_AGENT';

  const handleConfirm = async () => {
    if (!id) return;
    setActionLoading(true);
    try { await apiClient.confirmShipment(id); await load(); }
    catch (e: any) { setError(e.response?.data?.error || 'Failed'); }
    finally { setActionLoading(false); }
  };

  const handleDispatch = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!id) return;
    setActionLoading(true);
    try {
      await apiClient.dispatchShipment(id, {
        transporterId: dispatchForm.transporterId || undefined,
        notes: dispatchForm.notes,
      });
      setShowDispatchForm(false);
      setDispatchForm({ transporterId: '', notes: '' });
      await load();
    } catch (e: any) { setError(e.response?.data?.error || 'Failed'); }
    finally { setActionLoading(false); }
  };

  const handleDeliver = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!id) return;
    setActionLoading(true);
    try { await apiClient.deliverShipment(id, deliverForm); setShowDeliverForm(false); await load(); }
    catch (e: any) { setError(e.response?.data?.error || 'Failed'); }
    finally { setActionLoading(false); }
  };

  const handlePay = async () => {
    if (!id || !shipment?.payment) return;
    if (!window.confirm('Confirm payment for this shipment?')) return;
    setActionLoading(true);
    try {
      await apiClient.completePayment(shipment.payment.id, {});
      await load();
    } catch (e: any) { setError(e.response?.data?.error || 'Failed'); }
    finally { setActionLoading(false); }
  };

  if (loading) return <div className="loading-spinner">Loading shipment...</div>;
  if (!shipment) return <div className="empty-state"><h3>Shipment not found</h3></div>;

  return (
    <>
      <div className="page-header">
        <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
          <button className="btn btn-ghost" onClick={() => navigate(-1)} style={{ padding: '6px 10px' }}>
            <ArrowLeft size={16} />
          </button>
          <h1 className="page-title">Shipment Details</h1>
        </div>
        <span className={`badge badge-${statusColor(shipment.status)}`} style={{ fontSize: 14, padding: '4px 14px' }}>
          {shipment.status}
        </span>
      </div>

      {error && <div style={{ background: '#fee2e2', color: '#991b1b', padding: '10px 14px', borderRadius: 6, marginBottom: 16 }}>{error}</div>}

      {/* Actions */}
      {(canManage || canReceive) && (
        <div className="card" style={{ display: 'flex', gap: 10 }}>
          {canManage && shipment.status === 'PENDING' && (
            <button className="btn btn-success" onClick={handleConfirm} disabled={actionLoading}>
              <CheckCircle size={16} /> Confirm
            </button>
          )}
          {canManage && shipment.status === 'CONFIRMED' && !showDispatchForm && (
            <button className="btn btn-primary" onClick={() => setShowDispatchForm(true)} disabled={actionLoading}>
              <Truck size={16} /> Dispatch
            </button>
          )}
          {['DEPARTED','IN_TRANSIT'].includes(shipment.status) && !showDeliverForm && (
            <button className="btn btn-success" onClick={() => setShowDeliverForm(true)}>
              <Package size={16} /> {canReceiveAtBranch ? 'Receive Shipment' : 'Mark Delivered'}
            </button>
          )}
        </div>
      )}

      {/* Independent User Payment */}
      {canPay && shipment.payment && shipment.payment.status === 'PENDING' && (
        <div className="card" style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
          <div>
            <strong>Payment Required</strong>
            <p style={{ margin: '4px 0 0', fontSize: 13, color: '#64748b' }}>
              Amount: {Number(shipment.payment.amount).toLocaleString()} {shipment.payment.currency}
            </p>
          </div>
          <button className="btn btn-success" onClick={handlePay} disabled={actionLoading}>
            <CreditCard size={16} /> {actionLoading ? 'Processing...' : 'Pay Now'}
          </button>
        </div>
      )}

      {/* Dispatch Form */}
      {showDispatchForm && (
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15 }}>Dispatch Shipment</h3>
          <form onSubmit={handleDispatch}>
            <div className="form-grid">
              <div className="form-group">
                <label>Assign Transporter</label>
                <select
                  value={dispatchForm.transporterId}
                  onChange={e => setDispatchForm(p => ({ ...p, transporterId: e.target.value }))}
                >
                  <option value="">— Select Transporter (Optional) —</option>
                  {transporters.map(t => (
                    <option key={t.id} value={t.id}>
                      {t.firstName} {t.lastName} ({t.role.replace(/_/g, ' ')})
                    </option>
                  ))}
                </select>
              </div>
              <div className="form-group">
                <label>Dispatch Notes</label>
                <input
                  value={dispatchForm.notes}
                  onChange={e => setDispatchForm(p => ({ ...p, notes: e.target.value }))}
                  placeholder="Optional notes about the dispatch"
                />
              </div>
            </div>
            <div style={{ display: 'flex', gap: 10, marginTop: 12 }}>
              <button type="submit" className="btn btn-primary" disabled={actionLoading}>
                {actionLoading ? 'Dispatching...' : 'Dispatch Shipment'}
              </button>
              <button type="button" className="btn btn-ghost" onClick={() => setShowDispatchForm(false)}>Cancel</button>
            </div>
          </form>
        </div>
      )}

      {showDeliverForm && (
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15 }}>Delivery Details</h3>
          <form onSubmit={handleDeliver}>
            <div className="form-grid">
              <div className="form-group">
                <label>Delivery Type *</label>
                <select value={deliverForm.deliveryType} onChange={e => setDeliverForm(p => ({ ...p, deliveryType: e.target.value }))}>
                  <option value="FULL">Full</option>
                  <option value="PARTIAL">Partial</option>
                  <option value="REJECT">Reject</option>
                </select>
              </div>
              <div className="form-group">
                <label>Notes {deliverForm.deliveryType !== 'FULL' ? '*' : ''}</label>
                <input value={deliverForm.deliveryNotes} onChange={e => setDeliverForm(p => ({ ...p, deliveryNotes: e.target.value }))}
                  required={deliverForm.deliveryType !== 'FULL'} />
              </div>
            </div>
            <div style={{ display: 'flex', gap: 10, marginTop: 12 }}>
              <button type="submit" className="btn btn-success" disabled={actionLoading}>Confirm</button>
              <button type="button" className="btn btn-ghost" onClick={() => setShowDeliverForm(false)}>Cancel</button>
            </div>
          </form>
        </div>
      )}

      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 20 }}>
        {/* Sender */}
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15, color: '#64748b' }}>Sender</h3>
          <p><strong>{shipment.senderName}</strong></p>
          {shipment.senderPhone && <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.senderPhone}</p>}
          {shipment.senderEmail && <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.senderEmail}</p>}
          {shipment.senderAddress && <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.senderAddress}</p>}
        </div>
        {/* Receiver */}
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15, color: '#64748b' }}>Receiver</h3>
          <p><strong>{shipment.receiverName}</strong></p>
          <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.receiverPhone}</p>
          {shipment.receiverEmail && <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.receiverEmail}</p>}
          <p style={{ fontSize: 13, color: '#64748b' }}>{shipment.receiverAddress}{shipment.receiverCity ? `, ${shipment.receiverCity}` : ''}</p>
        </div>
      </div>

      {/* Shipment Info */}
      <div className="card">
        <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15, color: '#64748b' }}>Shipment Info</h3>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: 16 }}>
          {[
            ['Tracking #', <code style={{ fontSize: 13 }}>{shipment.trackingNumber}</code>],
            ['Priority', shipment.priority],
            ['Total Amount', `${Number(shipment.totalAmount).toLocaleString()} ${shipment.currency}`],
            ['Weight', shipment.totalWeight ? `${shipment.totalWeight} ${shipment.weightUnit}` : '—'],
            ['Delivery Type', shipment.deliveryType],
            ['Transporter', shipment.transporter ? `${shipment.transporter.firstName} ${shipment.transporter.lastName}` : '—'],
            ['Created', new Date(shipment.createdAt).toLocaleString()],
            ['Departure', shipment.departureTime ? new Date(shipment.departureTime).toLocaleString() : '—'],
          ].map(([label, value]: any) => (
            <div key={label}>
              <div style={{ fontSize: 11, color: '#94a3b8', textTransform: 'uppercase', letterSpacing: '0.05em' }}>{label}</div>
              <div style={{ fontSize: 14, fontWeight: 500, marginTop: 4 }}>{value}</div>
            </div>
          ))}
        </div>
      </div>

      {/* Items */}
      {shipment.ShipmentItems?.length > 0 && (
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 12, fontSize: 15, color: '#64748b' }}>Items</h3>
          <div className="table-wrapper">
            <table>
              <thead>
                <tr><th>Commodity</th><th>Qty</th><th>Unit</th><th>Unit Price</th><th>Total</th></tr>
              </thead>
              <tbody>
                {shipment.ShipmentItems.map((it: any) => (
                  <tr key={it.id}>
                    <td>{it.commodity}</td>
                    <td>{it.quantity}</td>
                    <td>{it.unit}</td>
                    <td>{Number(it.unitPrice).toLocaleString()} {it.currency}</td>
                    <td><strong>{Number(it.totalPrice).toLocaleString()} {it.currency}</strong></td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      )}

      {/* Tracking History */}
      {tracking.length > 0 && (
        <div className="card">
          <h3 style={{ fontWeight: 600, marginBottom: 16, fontSize: 15, color: '#64748b' }}>Tracking History</h3>
          <div style={{ position: 'relative', paddingLeft: 24 }}>
            <div style={{ position: 'absolute', left: 7, top: 0, bottom: 0, width: 2, background: '#e2e8f0' }} />
            {tracking.map((t: any, i: number) => (
              <div key={t.id} style={{ position: 'relative', marginBottom: i < tracking.length - 1 ? 20 : 0 }}>
                <MapPin size={16} style={{ position: 'absolute', left: -24, top: 0, color: i === 0 ? '#3b82f6' : '#94a3b8' }} />
                <div style={{ fontSize: 13, fontWeight: 600, color: '#1e293b' }}>
                  <span className={`badge badge-${statusColor(t.status)}`} style={{ marginRight: 8 }}>{t.status}</span>
                  {t.location && <span style={{ color: '#64748b', fontWeight: 400 }}>{t.location}</span>}
                </div>
                {t.description && <div style={{ fontSize: 12, color: '#64748b', marginTop: 2 }}>{t.description}</div>}
                <div style={{ fontSize: 11, color: '#94a3b8', marginTop: 2 }}>{new Date(t.createdAt).toLocaleString()}</div>
              </div>
            ))}
          </div>
        </div>
      )}
    </>
  );
};
