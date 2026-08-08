import axios from 'axios';
import apiClient from './api';

const authService = {
  // Login user. Deliberately bare axios, not apiClient - apiClient's 401
  // interceptor hard-redirects to /login on any 401, which is exactly right
  // for an expired session but would blow away the login form (and the
  // "wrong password" toast Login.js wants to show) on every failed attempt.
  login: async (email, password) => {
    try {
      const response = await axios.post(`${apiClient.defaults.baseURL}/users/login`, {
        email,
        password
      });

      if (response.data.token) {
        localStorage.setItem('token', response.data.token);
        localStorage.setItem('user', JSON.stringify(response.data.user));
      }
      
      return response.data;
    } catch (error) {
      throw error.response?.data || { message: 'Login failed' };
    }
  },

  // Verify token
  verifyToken: async () => {
    try {
      const token = localStorage.getItem('token');
      if (!token) throw new Error('No token found');

      const response = await apiClient.get('/users/profile');
      
      return response.data;
    } catch (error) {
      throw error.response?.data || { message: 'Token verification failed' };
    }
  },

  // Logout user
  logout: () => {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
  },

  // Get current user
  getCurrentUser: () => {
    const user = localStorage.getItem('user');
    return user ? JSON.parse(user) : null;
  }
};

export default authService;
