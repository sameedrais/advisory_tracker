import apiClient from './api';

const customAdvisoryService = {
  uploadAdvisory: async (formData) => {
    const response = await apiClient.post('/custom-advisories', formData, {
      headers: {
        'Content-Type': 'multipart/form-data',
      },
    });
    return response.data;
  },

  getAllAdvisories: async () => {
    const response = await apiClient.get('/custom-advisories');
    return response.data;
  },

  getAdvisoryById: async (id) => {
    const response = await apiClient.get(`/custom-advisories/${id}`);
    return response.data;
  },

  trackView: async (id) => {
    const response = await apiClient.post(`/custom-advisories/${id}/track-view`);
    return response.data;
  },

  updateAdvisory: async (id, formData) => {
    const response = await apiClient.put(`/custom-advisories/${id}`, formData, {
      headers: {
        'Content-Type': 'multipart/form-data',
      },
    });
    return response.data;
  },

  deleteAdvisory: async (id) => {
    const response = await apiClient.delete(`/custom-advisories/${id}`);
    return response.data;
  }
};

export default customAdvisoryService;
