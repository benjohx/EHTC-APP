import axios, { AxiosInstance, AxiosError } from 'axios';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://68.183.3.84:5000/api/v1';

class ApiClient {
  private client: AxiosInstance;

  constructor() {
    this.client = axios.create({
      baseURL: API_BASE_URL,
      timeout: 10000,
      headers: {
        'Content-Type': 'application/json',
      },
    });

    // Add request interceptor for auth token
    this.client.interceptors.request.use(
      (config) => {
        const token = localStorage.getItem('accessToken');
        if (token) {
          config.headers.Authorization = `Bearer ${token}`;
        }
        return config;
      },
      (error) => Promise.reject(error)
    );

    // Add response interceptor for token refresh
    this.client.interceptors.response.use(
      (response) => response,
      async (error: AxiosError) => {
        const originalRequest = error.config;

        if (error.response?.status === 401 && !originalRequest?.headers['X-Retry']) {
          originalRequest!.headers['X-Retry'] = 'true';

          const refreshToken = localStorage.getItem('refreshToken');
          if (refreshToken) {
            try {
              const response = await this.client.post('/auth/refresh-token', {
                refreshToken,
              });

              localStorage.setItem('accessToken', response.data.data.accessToken);
              return this.client(originalRequest!);
            } catch (err) {
              localStorage.removeItem('accessToken');
              localStorage.removeItem('refreshToken');
              window.location.href = '/login';
            }
          }
        }

        return Promise.reject(error);
      }
    );
  }

  // Auth endpoints
  async register(data: any) {
    return this.client.post('/auth/register', data);
  }

  async login(email: string, password: string) {
    return this.client.post('/auth/login', { email, password });
  }

  async getProfile() {
    return this.client.get('/auth/profile');
  }

  // Shipment endpoints
  async createShipment(data: any) {
    return this.client.post('/shipments', data);
  }

  async getShipment(id: string) {
    return this.client.get(`/shipments/${id}`);
  }

  async listShipments(filters?: any, limit?: number, offset?: number) {
    return this.client.get('/shipments', {
      params: { ...filters, limit, offset },
    });
  }

  async updateShipment(id: string, data: any) {
    return this.client.put(`/shipments/${id}`, data);
  }

  async confirmShipment(id: string) {
    return this.client.post(`/shipments/${id}/confirm`);
  }

  async dispatchShipment(id: string, data: any) {
    return this.client.post(`/shipments/${id}/dispatch`, data);
  }

  async updateTracking(id: string, data: any) {
    return this.client.post(`/shipments/${id}/tracking`, data);
  }

  async deliverShipment(id: string, data: any) {
    return this.client.post(`/shipments/${id}/deliver`, data);
  }

  async getTrackingHistory(id: string) {
    return this.client.get(`/shipments/${id}/tracking`);
  }

  async publicTracking(trackingNumber: string) {
    return this.client.get(`/shipments/track/${trackingNumber}`);
  }

  // Company endpoints
  async createCompany(data: any) {
    return this.client.post('/companies', data);
  }

  async getCompany(id: string) {
    return this.client.get(`/companies/${id}`);
  }

  async listCompanies(limit?: number, offset?: number) {
    return this.client.get('/companies', { params: { limit, offset } });
  }

  async listActiveCompanies() {
    return this.client.get('/companies/active');
  }

  async updateCompany(id: string, data: any) {
    return this.client.put(`/companies/${id}`, data);
  }

  async setCompanyStatus(id: string, status: string) {
    return this.client.patch(`/companies/${id}/status`, { status });
  }

  async deleteCompany(id: string) {
    return this.client.delete(`/companies/${id}`);
  }

  // Branch endpoints
  async createBranch(companyId: string, data: any) {
    return this.client.post(`/branches/${companyId}`, data);
  }

  async getBranch(companyId: string, branchId: string) {
    return this.client.get(`/branches/${companyId}/${branchId}`);
  }

  async listBranches(companyId: string, limit?: number, offset?: number) {
    return this.client.get(`/branches/${companyId}`, { params: { limit, offset } });
  }

  async updateBranch(companyId: string, branchId: string, data: any) {
    return this.client.put(`/branches/${companyId}/${branchId}`, data);
  }

  async updateBranchStatus(companyId: string, branchId: string, status: string) {
    return this.client.patch(`/branches/${companyId}/${branchId}/status`, { status });
  }

  // Payment endpoints
  async createPayment(data: any) {
    return this.client.post('/payments', data);
  }

  async getPayment(id: string) {
    return this.client.get(`/payments/${id}`);
  }

  async listPayments(filters?: any, limit?: number, offset?: number) {
    return this.client.get('/payments', {
      params: { ...filters, limit, offset },
    });
  }

  async completePayment(id: string, data: any) {
    return this.client.post(`/payments/${id}/complete`, data);
  }

  async failPayment(id: string, reason?: string) {
    return this.client.post(`/payments/${id}/fail`, { reason });
  }

  // API Key endpoints
  async generateApiKey(companyId: string, data: any) {
    return this.client.post(`/companies/${companyId}/api-keys/generate`, data);
  }

  async listApiKeys(companyId: string) {
    return this.client.get(`/companies/${companyId}/api-keys`);
  }

  async revokeApiKey(companyId: string, keyId: string) {
    return this.client.delete(`/companies/${companyId}/api-keys/${keyId}`);
  }

  // Webhook endpoints
  async listWebhookEvents(companyId: string, limit?: number, offset?: number) {
    return this.client.get(`/webhooks/${companyId}`, { params: { limit, offset } });
  }

  async getWebhookEvent(id: string) {
    return this.client.get(`/webhooks/event/${id}`);
  }

  async retryWebhookEvent(id: string) {
    return this.client.post(`/webhooks/event/${id}/retry`);
  }

  // User endpoints
  async listUsers(companyId?: string, limit?: number, offset?: number) {
    return this.client.get('/users', { params: { companyId, limit, offset } });
  }

  async createUser(data: any) {
    return this.client.post('/users', data);
  }

  async updateUser(id: string, data: any) {
    return this.client.put(`/users/${id}`, data);
  }

  async deleteUser(id: string) {
    return this.client.delete(`/users/${id}`);
  }

  async getTowns() {
    return this.client.get('/towns');
  }

  async listTransporters() {
    return this.client.get('/users/transporters');
  }
}

export default new ApiClient();
