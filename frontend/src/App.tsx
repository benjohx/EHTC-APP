import React from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider } from './context/AuthContext';
import { PrivateRoute } from './components/PrivateRoute';
import { ErrorBoundary } from './components/ErrorBoundary';
import { Layout } from './components/Layout';

import { Login } from './pages/Login';
import { Dashboard } from './pages/Dashboard';
import { Shipments } from './pages/Shipments';
import { CreateShipment } from './pages/CreateShipment';
import { ShipmentDetail } from './pages/ShipmentDetail';
import { Payments } from './pages/Payments';
import { Companies } from './pages/Companies';
import { Branches } from './pages/Branches';
import { ApiKeys } from './pages/ApiKeys';
import { Webhooks } from './pages/Webhooks';
import { Users } from './pages/Users';
import { Transporters } from './pages/Transporters';
import { Tracking } from './pages/Tracking';

import './styles/index.css';
import './styles/layout.css';

const Protected: React.FC<{ children: React.ReactNode; roles?: string[] }> = ({ children, roles }) => (
  <PrivateRoute requiredRoles={roles}>
    <Layout>{children}</Layout>
  </PrivateRoute>
);

function App() {
  return (
    <ErrorBoundary>
      <Router>
        <AuthProvider>
          <Routes>
            <Route path="/login" element={<Login />} />

            <Route path="/dashboard" element={<Protected><Dashboard /></Protected>} />
            <Route path="/shipments" element={<Protected><Shipments /></Protected>} />
            <Route path="/shipments/create" element={<Protected><CreateShipment /></Protected>} />
            <Route path="/shipments/:id" element={<Protected><ShipmentDetail /></Protected>} />
            <Route path="/payments" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT']}><Payments /></Protected>} />
            <Route path="/companies" element={<Protected roles={['SUPER_ADMIN']}><Companies /></Protected>} />
            <Route path="/branches" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN']}><Branches /></Protected>} />
            <Route path="/users" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN']}><Users /></Protected>} />
            <Route path="/transporters" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT']}><Transporters /></Protected>} />
            <Route path="/tracking" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','INDEPENDENT_USER']}><Tracking /></Protected>} />
            <Route path="/api-keys" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN']}><ApiKeys /></Protected>} />
            <Route path="/webhooks" element={<Protected roles={['SUPER_ADMIN','COMPANY_ADMIN']}><Webhooks /></Protected>} />

            <Route path="/" element={<Navigate to="/dashboard" replace />} />
            <Route path="*" element={<Navigate to="/dashboard" replace />} />
          </Routes>
        </AuthProvider>
      </Router>
    </ErrorBoundary>
  );
}

export default App;
