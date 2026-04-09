import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import apiClient from '../utils/api';
import { Package, CreditCard, TrendingUp, Clock } from 'lucide-react';

const statusColor = (s: string) => s.toLowerCase().replace(/_/g, '-');

export const Dashboard: React.FC = () => {
  const { user } = useAuth();
  const [stats, setStats] = useState({ total: 0, pending: 0, inTransit: 0, delivered: 0 });
  const [recent, setRecent] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    (async () => {
      try {
        const res = await apiClient.listShipments({}, 5, 0);
        const data = res.data.data;
        const shipments: any[] = data?.shipments ?? data?.rows ?? (Array.isArray(data) ? data : []);
        const total = data?.total ?? data?.count ?? shipments.length;
        setRecent(shipments);
        setStats({
          total,
          pending: shipments.filter((s: any) => s.status === 'PENDING').length,
          inTransit: shipments.filter((s: any) => s.status === 'IN_TRANSIT').length,
          delivered: shipments.filter((s: any) => s.status === 'DELIVERED').length,
        });
      } catch {/* silent */}
      finally { setLoading(false); }
    })();
  }, []);

  return (
    <>
      <div className="page-header">
        <h1 className="page-title">Welcome, {user?.firstName} {user?.lastName}</h1>
        <Link to="/shipments/create" className="btn btn-primary">
          <Package size={16} /> New Shipment
        </Link>
      </div>

      <div className="stats-grid">
        {[
          { label: 'Total Shipments', value: stats.total, color: '#3b82f6', icon: <TrendingUp size={20} color="#3b82f6" /> },
          { label: 'Pending', value: stats.pending, color: '#f59e0b', icon: <Clock size={20} color="#f59e0b" /> },
          { label: 'In Transit', value: stats.inTransit, color: '#0ea5e9', icon: <Package size={20} color="#0ea5e9" /> },
          { label: 'Delivered', value: stats.delivered, color: '#22c55e', icon: <CreditCard size={20} color="#22c55e" /> },
        ].map(stat => (
          <div className="stat-card" key={stat.label}>
            <div className="stat-label">{stat.label}</div>
            <div className="stat-value" style={{ color: stat.color }}>{stat.value}</div>
            <div style={{ marginTop: 8 }}>{stat.icon}</div>
          </div>
        ))}
      </div>

      <div className="card">
        <div className="page-header" style={{ marginBottom: 16 }}>
          <h2 style={{ fontSize: 16, fontWeight: 600 }}>Recent Shipments</h2>
          <Link to="/shipments" className="btn btn-ghost" style={{ fontSize: 13 }}>View all</Link>
        </div>
        {loading ? (
          <div className="loading-spinner">Loading...</div>
        ) : recent.length === 0 ? (
          <div className="empty-state">
            <h3>No shipments yet</h3>
            <p><Link to="/shipments/create">Create your first shipment</Link></p>
          </div>
        ) : (
          <div className="table-wrapper">
            <table>
              <thead>
                <tr><th>Tracking #</th><th>Receiver</th><th>Status</th><th>Amount (RWF)</th><th>Date</th><th></th></tr>
              </thead>
              <tbody>
                {recent.map((s: any) => (
                  <tr key={s.id}>
                    <td><code style={{ fontSize: 12 }}>{s.trackingNumber}</code></td>
                    <td>{s.receiverName}</td>
                    <td><span className={`badge badge-${statusColor(s.status)}`}>{s.status}</span></td>
                    <td>{Number(s.totalAmount).toLocaleString()}</td>
                    <td>{new Date(s.createdAt).toLocaleDateString()}</td>
                    <td><Link to={`/shipments/${s.id}`} className="btn btn-ghost" style={{ padding: '4px 10px', fontSize: 12 }}>View</Link></td>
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
