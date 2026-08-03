import apiClient from './api';

// Opens/downloads an advisory's attachment or reference link and tracks the
// access server-side. Shared by the detail page and the admin table so
// there is exactly one implementation of this (previously fragile) flow to
// test and fix.
//
// - url-only advisories: window.open() is called synchronously so browser
//   popup blockers see it as a direct result of the click; the tracking hit
//   is fired separately with `redirect: 'manual'` so fetch never tries to
//   follow the backend's redirect into the external site (which would
//   re-run the CORS check against that site and fail for virtually any
//   external host that hasn't opted in).
// - file advisories: fetched as a blob from our own backend (same-origin,
//   no redirect involved) and saved via a synthetic <a download> click.
const accessAdvisoryDocument = (advisory) => {
  if (!advisory) return Promise.reject(new Error('No advisory provided'));

  const token = localStorage.getItem('token');
  const downloadUrl = `${apiClient.defaults.baseURL}/custom-advisories/${advisory.id}/download`;

  if (advisory.url && !advisory.file_path) {
    window.open(advisory.url, '_blank', 'noopener,noreferrer');
    fetch(downloadUrl, {
      method: 'GET',
      headers: { Authorization: `Bearer ${token}` },
      redirect: 'manual'
    }).catch((err) => console.error('Failed to track reference click', err));
    return Promise.resolve();
  }

  if (advisory.file_path) {
    return fetch(downloadUrl, {
      method: 'GET',
      headers: { Authorization: `Bearer ${token}` }
    }).then(async (response) => {
      if (!response.ok) throw new Error('Failed to access document');

      const blob = await response.blob();
      const disposition = response.headers.get('Content-Disposition');
      let filename = 'advisory-document';
      if (disposition && disposition.indexOf('filename=') !== -1) {
        const filenameRegex = /filename[^;=\n]*=((['"]).*?\2|[^;\n]*)/;
        const matches = filenameRegex.exec(disposition);
        if (matches != null && matches[1]) {
          filename = matches[1].replace(/['"]/g, '');
        }
      }

      const blobUrl = window.URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = blobUrl;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      window.URL.revokeObjectURL(blobUrl);
      document.body.removeChild(a);
    });
  }

  return Promise.reject(new Error('No attachment or reference link available'));
};

const customAdvisoryService = {
  accessAdvisoryDocument,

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
