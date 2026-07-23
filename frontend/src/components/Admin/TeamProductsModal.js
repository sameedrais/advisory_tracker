import React, { useState, useEffect, useMemo } from 'react';
import { toast } from 'react-toastify';
import apiClient from '../../services/api';

const TeamProductsModal = ({ team, onClose, onSaveSuccess }) => {
  const [allProducts, setAllProducts] = useState([]);
  const [selectedProductIds, setSelectedProductIds] = useState(new Set());
  const [loading, setLoading] = useState(false);
  const [dataLoading, setDataLoading] = useState(true);
  const [search, setSearch] = useState('');

  useEffect(() => {
    fetchData();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [team.id]);

  const fetchData = async () => {
    try {
      setDataLoading(true);
      const [productsRes, teamProductsRes] = await Promise.all([
        apiClient.get('/products'),
        apiClient.get(`/teams/${team.id}/products`)
      ]);
      setAllProducts(Array.isArray(productsRes.data) ? productsRes.data : []);
      const assignedIds = (Array.isArray(teamProductsRes.data) ? teamProductsRes.data : []).map(p => p.id);
      setSelectedProductIds(new Set(assignedIds));
    } catch (error) {
      console.error('Error fetching team products data:', error);
      toast.error('Failed to load products for this team');
    } finally {
      setDataLoading(false);
    }
  };

  const toggleProduct = (productId) => {
    setSelectedProductIds(prev => {
      const next = new Set(prev);
      if (next.has(productId)) {
        next.delete(productId);
      } else {
        next.add(productId);
      }
      return next;
    });
  };

  const groupedProducts = useMemo(() => {
    const filtered = allProducts.filter(p => {
      if (!search.trim()) return true;
      const term = search.toLowerCase();
      return p.name.toLowerCase().includes(term) || (p.vendor_name || '').toLowerCase().includes(term);
    });

    const groups = {};
    filtered.forEach(p => {
      const vendorName = p.vendor_name || 'Other';
      if (!groups[vendorName]) groups[vendorName] = [];
      groups[vendorName].push(p);
    });
    return Object.entries(groups).sort(([a], [b]) => a.localeCompare(b));
  }, [allProducts, search]);

  const handleSave = async () => {
    try {
      setLoading(true);
      await apiClient.put(`/teams/${team.id}/products`, {
        productIds: Array.from(selectedProductIds)
      });
      toast.success(`Products updated for ${team.name}`);
      onSaveSuccess();
      onClose();
    } catch (error) {
      console.error('Error saving team products:', error);
      toast.error(error.response?.data?.error || 'Failed to save team products');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <div className="modal-header">
          <h3>Manage Products &mdash; {team.name}</h3>
          <button className="btn-close" onClick={onClose}>&times;</button>
        </div>

        <div className="modal-body">
          <p className="text-muted mb-3">
            Advisories are only shown to this team once the affected product is checked here.
          </p>

          <input
            type="text"
            className="form-select mb-3"
            placeholder="Search products or vendors..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
          />

          {dataLoading ? (
            <div className="loading-spinner-sm"></div>
          ) : groupedProducts.length === 0 ? (
            <p className="text-muted">No products found.</p>
          ) : (
            <div className="product-list">
              {groupedProducts.map(([vendorName, products]) => (
                <div key={vendorName} className="vendor-group">
                  <div className="vendor-group-title">{vendorName}</div>
                  {products.map(product => (
                    <label key={product.id} className="product-checkbox-row">
                      <input
                        type="checkbox"
                        checked={selectedProductIds.has(product.id)}
                        onChange={() => toggleProduct(product.id)}
                        disabled={loading}
                      />
                      <span>{product.name}</span>
                    </label>
                  ))}
                </div>
              ))}
            </div>
          )}
        </div>

        <div className="modal-footer">
          <span className="text-muted" style={{ marginRight: 'auto', alignSelf: 'center' }}>
            {selectedProductIds.size} selected
          </span>
          <button className="btn btn-secondary" onClick={onClose} disabled={loading}>
            Cancel
          </button>
          <button className="btn btn-primary" onClick={handleSave} disabled={loading || dataLoading}>
            {loading ? 'Saving...' : 'Save'}
          </button>
        </div>
      </div>

      <style jsx>{`
        .modal-overlay {
          position: fixed;
          top: 0;
          left: 0;
          right: 0;
          bottom: 0;
          background: rgba(0, 0, 0, 0.5);
          display: flex;
          align-items: center;
          justify-content: center;
          z-index: 1000;
        }
        .modal-content {
          background: white;
          padding: 20px;
          border-radius: 8px;
          width: 480px;
          max-width: 92vw;
          max-height: 85vh;
          display: flex;
          flex-direction: column;
          box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }
        .modal-header {
          display: flex;
          justify-content: space-between;
          align-items: center;
          border-bottom: 1px solid #eee;
          padding-bottom: 10px;
          margin-bottom: 15px;
        }
        .modal-header h3 { margin: 0; font-size: 1.15rem; }
        .btn-close { background: none; border: none; font-size: 24px; cursor: pointer; }
        .modal-body { overflow-y: auto; flex: 1; }
        .mb-3 { margin-bottom: 1rem; }
        .modal-footer {
          border-top: 1px solid #eee;
          padding-top: 15px;
          margin-top: 15px;
          display: flex;
          align-items: center;
          justify-content: flex-end;
          gap: 10px;
        }
        .form-select { width: 100%; padding: 8px; border-radius: 4px; border: 1px solid #ddd; box-sizing: border-box; }
        .product-list { border: 1px solid #eee; border-radius: 6px; padding: 8px; }
        .vendor-group { margin-bottom: 10px; }
        .vendor-group-title { font-weight: 600; font-size: 0.85rem; color: #555; text-transform: uppercase; padding: 4px 6px; }
        .product-checkbox-row {
          display: flex;
          align-items: center;
          gap: 8px;
          padding: 6px 8px;
          border-radius: 4px;
          cursor: pointer;
        }
        .product-checkbox-row:hover { background: #f5f5f5; }
        .loading-spinner-sm { width: 20px; height: 20px; border: 2px solid #f3f3f3; border-top: 2px solid #3498db; border-radius: 50%; animation: spin 2s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
      `}</style>
    </div>
  );
};

export default TeamProductsModal;
