// Auth Types
export interface User {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  role: 'SUPER_ADMIN' | 'COMPANY_ADMIN' | 'DISPATCH_AGENT' | 'RECOVERY_OFFICER' | 'COMPANY_AGENT' | 'INDEPENDENT_USER';
  companyId?: string;
  branchId?: string;
  status: 'ACTIVE' | 'INACTIVE' | 'SUSPENDED';
  lastLogin?: string;
}

export interface LoginResponse {
  user: User;
  accessToken: string;
  refreshToken: string;
}

export interface AuthContextType {
  user: User | null;
  isAuthenticated: boolean;
  isLoading: boolean;
  error: string | null;
  login: (email: string, password: string) => Promise<void>;
  logout: () => void;
  register: (userData: RegisterData) => Promise<void>;
}

export interface RegisterData {
  firstName: string;
  lastName: string;
  email: string;
  password: string;
  phone?: string;
  role?: string;
}

// Company Types
export interface Company {
  id: string;
  name: string;
  registrationNumber?: string;
  email?: string;
  phone?: string;
  address?: string;
  city?: string;
  country: string;
  currency: string;
  status: 'ACTIVE' | 'INACTIVE' | 'SUSPENDED';
  allowApiIntegration: boolean;
  allowWebhooks: boolean;
}

// Branch Types
export interface Branch {
  id: string;
  companyId: string;
  name: string;
  code: string;
  email?: string;
  phone?: string;
  address?: string;
  city?: string;
  latitude?: number;
  longitude?: number;
  status: 'ACTIVE' | 'INACTIVE';
}

// Shipment Types
export interface ShipmentItem {
  id?: string;
  shipmentId?: string;
  commodity: string;
  description?: string;
  quantity: number;
  unit: string;
  unitPrice: number;
  totalPrice: number;
  weight?: number;
  weightUnit?: 'KG' | 'LB' | 'G';
}

export interface Shipment {
  id: string;
  trackingNumber: string;
  senderId: string;
  senderType: 'BRANCH' | 'INDEPENDENT_USER';
  senderName: string;
  senderEmail?: string;
  senderPhone?: string;
  senderAddress?: string;
  receiverName: string;
  receiverEmail?: string;
  receiverPhone: string;
  receiverAddress: string;
  receiverCity?: string;
  status: 'PENDING' | 'CONFIRMED' | 'DEPARTED' | 'IN_TRANSIT' | 'DELIVERED' | 'RETURNED' | 'CANCELLED';
  priority: 'LOW' | 'NORMAL' | 'HIGH' | 'URGENT';
  totalAmount: number;
  currency: string;
  companyId?: string;
  departmentBranchId?: string;
  deliveryType?: 'FULL' | 'PARTIAL' | 'REJECT' | 'PENDING';
  items: ShipmentItem[];
  tracking?: ShipmentTracking[];
  payment?: Payment;
  createdAt: string;
  updatedAt: string;
}

export interface ShipmentTracking {
  id: string;
  shipmentId: string;
  status: string;
  location?: string;
  latitude?: number;
  longitude?: number;
  description?: string;
  createdAt: string;
}

// Payment Types
export interface Payment {
  id: string;
  shipmentId: string;
  amount: number;
  currency: string;
  status: 'PENDING' | 'COMPLETED' | 'FAILED' | 'REFUNDED';
  paymentMethod: 'CASH' | 'BANK_TRANSFER' | 'MOBILE_MONEY' | 'CARD' | 'OTHER';
  transactionReference?: string;
  paidAt?: string;
  dueDate?: string;
}

// API Response Types
export interface ApiResponse<T> {
  message: string;
  data: T;
  error?: string;
}

export interface PaginatedResponse<T> {
  total: number;
  items: T[];
  limit: number;
  offset: number;
}
