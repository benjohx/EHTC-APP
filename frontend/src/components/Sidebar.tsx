import React from 'react';
import { NavLink } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import {
  LayoutDashboard, Package, PackagePlus, CreditCard,
  Building2, GitBranch, Users, Key, Webhook, LogOut, Truck, MapPin,
} from 'lucide-react';
import '../styles/sidebar.css';

interface NavItem {
  to: string;
  label: string;
  icon: React.ReactNode;
  roles?: string[];
}

const NAV: NavItem[] = [
  { to: '/dashboard', label: 'Dashboard', icon: <LayoutDashboard size={18} /> },
  { to: '/shipments', label: 'Shipments', icon: <Package size={18} /> },
  { to: '/shipments/create', label: 'New Shipment', icon: <PackagePlus size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','COMPANY_AGENT','INDEPENDENT_USER'] },
  { to: '/payments', label: 'Payments', icon: <CreditCard size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER'] },
  { to: '/tracking', label: 'Monitor Tracking', icon: <MapPin size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','INDEPENDENT_USER'] },
  { to: '/companies', label: 'Companies', icon: <Building2 size={18} />, roles: ['SUPER_ADMIN'] },
  { to: '/transporters', label: 'Manage Transporters', icon: <Truck size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT'] },
  { to: '/branches', label: 'Branches', icon: <GitBranch size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN'] },
  { to: '/users', label: 'Users', icon: <Users size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN'] },
  { to: '/api-keys', label: 'API Keys', icon: <Key size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN'] },
  { to: '/webhooks', label: 'Webhooks', icon: <Webhook size={18} />, roles: ['SUPER_ADMIN','COMPANY_ADMIN'] },
];

export const Sidebar: React.FC = () => {
  const { user, logout } = useAuth();
  if (!user) return null;

  const visible = NAV.filter(n => !n.roles || n.roles.includes(user.role));

  return (
    <aside className="sidebar">
      <div className="sidebar-brand">
        <Package size={24} />
        <span>E.H.C Logistics</span>
      </div>

      <div className="sidebar-user">
        <div className="sidebar-user-name">{user.firstName} {user.lastName}</div>
        <div className="sidebar-user-role">{user.role.replace(/_/g, ' ')}</div>
      </div>

      <nav className="sidebar-nav">
        {visible.map(item => (
          <NavLink
            key={item.to}
            to={item.to}
            className={({ isActive }) => `sidebar-link${isActive ? ' active' : ''}`}
          >
            {item.icon}
            <span>{item.label}</span>
          </NavLink>
        ))}
      </nav>

      <button className="sidebar-logout" onClick={logout}>
        <LogOut size={18} />
        <span>Logout</span>
      </button>
    </aside>
  );
};
