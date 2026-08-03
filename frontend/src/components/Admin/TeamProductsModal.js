import React, { useState, useEffect, useMemo, useRef } from 'react';
import { toast } from 'react-toastify';
import apiClient from '../../services/api';
import Modal from '../common/Modal';
import LoadingSpinner from '../common/LoadingSpinner';
import './TeamProductsModal.css';

const TeamProductsModal = ({ team, onClose, onSaveSuccess }) => {
  const [assignedProducts, setAssignedProducts] = useState([]);
  const [loading, setLoading] = useState(false);
  const [dataLoading, setDataLoading] = useState(true);
  const [search, setSearch] = useState('');
  const [uploadFile, setUploadFile] = useState(null);
  const [uploading, setUploading] = useState(false);
  const fileInputRef = useRef(null);

  const [newProduct, setNewProduct] = useState({ vendorName: '', productName: '', version: '' });
  const [addingProduct, setAddingProduct] = useState(false);

  const [editingId, setEditingId] = useState(null);
  const [editForm, setEditForm] = useState({ productName: '', vendorName: '', version: '' });
  const [savingEdit, setSavingEdit] = useState(false);

  useEffect(() => {
    fetchAssignedProducts();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [team.id]);

  const fetchAssignedProducts = async () => {
    try {
      setDataLoading(true);
      const response = await apiClient.get(`/teams/${team.id}/products`);
      setAssignedProducts(Array.isArray(response.data) ? response.data : []);
    } catch (error) {
      console.error('Error fetching team products:', error);
      toast.error('Failed to load assigned products for this team');
      setAssignedProducts([]);
    } finally {
      setDataLoading(false);
    }
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    setUploadFile(file || null);
  };

  const resetFileInput = () => {
    setUploadFile(null);
    if (fileInputRef.current) {
      fileInputRef.current.value = '';
    }
  };

  const handleUploadProducts = async () => {
    if (!uploadFile) {
      toast.error('Please select an Excel or CSV file to upload');
      return;
    }

    try {
      setUploading(true);
      const formData = new FormData();
      formData.append('sheet_file', uploadFile);

      const response = await apiClient.post(`/teams/${team.id}/products/upload`, formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      });

      const { message, importedCount = 0 } = response.data || {};

      // The backend already reports honestly whether anything new was
      // actually assigned - surface that distinction instead of always
      // showing a generic "success" toast, so a 0-imported upload (e.g.
      // every row already assigned, or every row skipped) reads as a
      // warning rather than a false positive.
      if (importedCount > 0) {
        toast.success(message || 'Products imported successfully');
      } else {
        toast.warning(message || 'No new products were added from this file');
      }

      resetFileInput();
      await fetchAssignedProducts();
      onSaveSuccess();
    } catch (error) {
      console.error('Error uploading team products:', error);
      toast.error(error.response?.data?.error || 'Failed to upload products');
    } finally {
      setUploading(false);
    }
  };

  const handleRemoveProduct = async (productId) => {
    if (!window.confirm('Delete this product from the team?')) {
      return;
    }

    try {
      setLoading(true);
      await apiClient.delete(`/teams/${team.id}/products/${productId}`);
      toast.success('Product removed from team successfully');
      await fetchAssignedProducts();
      onSaveSuccess();
    } catch (error) {
      console.error('Error removing team product:', error);
      toast.error(error.response?.data?.error || 'Failed to remove product');
    } finally {
      setLoading(false);
    }
  };

  const handleAddSingleProduct = async () => {
    const vendorName = newProduct.vendorName.trim();
    const productName = newProduct.productName.trim();
    const version = newProduct.version.trim();

    if (!vendorName || !productName) {
      toast.error('Vendor name and product name are required');
      return;
    }

    try {
      setAddingProduct(true);
      const response = await apiClient.post(`/teams/${team.id}/products`, {
        vendorName,
        productName,
        version
      });
      toast.success(response.data?.message || 'Product added successfully');
      setNewProduct({ vendorName: '', productName: '', version: '' });
      await fetchAssignedProducts();
      onSaveSuccess();
    } catch (error) {
      console.error('Error adding product:', error);
      toast.error(error.response?.data?.error || 'Failed to add product');
    } finally {
      setAddingProduct(false);
    }
  };

  const startEdit = (product) => {
    setEditingId(product.id);
    setEditForm({
      productName: product.name || '',
      vendorName: product.vendor_name || '',
      version: product.version || ''
    });
  };

  const cancelEdit = () => {
    setEditingId(null);
  };

  const handleSaveEdit = async (productId) => {
    const productName = editForm.productName.trim();
    const vendorName = editForm.vendorName.trim();
    const version = editForm.version.trim();

    if (!productName || !vendorName) {
      toast.error('Vendor name and product name are required');
      return;
    }

    try {
      setSavingEdit(true);
      await apiClient.put(`/teams/${team.id}/products/${productId}`, {
        productName,
        vendorName,
        version
      });
      toast.success('Product updated successfully');
      setEditingId(null);
      await fetchAssignedProducts();
      onSaveSuccess();
    } catch (error) {
      console.error('Error updating product:', error);
      toast.error(error.response?.data?.error || 'Failed to update product');
    } finally {
      setSavingEdit(false);
    }
  };

  const filteredProducts = useMemo(() => {
    const term = search.trim().toLowerCase();
    if (!term) return assignedProducts;

    return assignedProducts.filter((product) => {
      const productName = product.name || '';
      const vendorName = product.vendor_name || '';
      return (
        productName.toLowerCase().includes(term) ||
        vendorName.toLowerCase().includes(term)
      );
    });
  }, [assignedProducts, search]);

  return (
    <Modal
      title="Manage Team Products & Vendors"
      subtitle={`${team.name} Team`}
      onClose={onClose}
      size="lg"
      footer={(
        <button className="btn btn-secondary" onClick={onClose} disabled={loading || uploading}>
          Close
        </button>
      )}
    >
      <div className="team-products-modal">
          <section className="info-panel">
            <p className="info-panel-lead">
              Products assigned here determine which security advisories this team sees. When an
              advisory affects a product on this list, it is automatically routed to {team.name}.
            </p>

            <div className="info-panel-grid">
              <div className="info-block">
                <h5>File format</h5>
                <ul>
                  <li>Excel (<code>.xlsx</code>, <code>.xls</code>) or CSV (<code>.csv</code>)</li>
                  <li>One header row, one product per row below it</li>
                  <li>Max file size 10&nbsp;MB</li>
                </ul>
              </div>
              <div className="info-block">
                <h5>Required columns</h5>
                <table className="sample-table">
                  <thead>
                    <tr><th>Vendor Name</th><th>Product Name</th><th>Version</th></tr>
                  </thead>
                  <tbody>
                    <tr><td>Siemens</td><td>SICAM PAS/PQS</td><td>V8.08</td></tr>
                    <tr><td>Schneider Electric</td><td>Modicon PLC</td><td></td></tr>
                  </tbody>
                </table>
              </div>
            </div>

            <p className="info-panel-note">
              Column names are matched flexibly (e.g. <code>OEM/Vendor</code> or <code>Product</code>
              also work), but a vendor column and a product column must both be present. A
              <code>Version</code> column is optional. Rows missing a vendor or product value are
              skipped; vendors/products that already exist are reused instead of duplicated, and
              products already assigned to this team are left as-is.
            </p>
          </section>

          <section className="upload-section">
            <label className="file-input-label" htmlFor="team-product-upload">
              <i className="fas fa-file-upload" aria-hidden="true"></i>
              Choose Excel / CSV file
            </label>
            <input
              id="team-product-upload"
              ref={fileInputRef}
              type="file"
              accept=".xlsx,.xls,.csv"
              onChange={handleFileChange}
            />
            {uploadFile && (
              <div className="upload-preview">
                <i className="fas fa-file-alt" aria-hidden="true"></i> {uploadFile.name}
              </div>
            )}
            <button
              className="btn btn-primary"
              onClick={handleUploadProducts}
              disabled={uploading || !uploadFile}
            >
              {uploading ? 'Uploading…' : 'Import Products'}
            </button>
          </section>

          <hr />

          <section className="manual-add-section">
            <h4>Add a Single Product</h4>
            <div className="manual-add-grid">
              <div className="manual-add-field">
                <label htmlFor="manual-vendor-name">Vendor Name</label>
                <input
                  id="manual-vendor-name"
                  type="text"
                  value={newProduct.vendorName}
                  onChange={(e) => setNewProduct((f) => ({ ...f, vendorName: e.target.value }))}
                  placeholder="e.g. Siemens"
                  disabled={addingProduct}
                />
              </div>
              <div className="manual-add-field">
                <label htmlFor="manual-product-name">Product Name</label>
                <input
                  id="manual-product-name"
                  type="text"
                  value={newProduct.productName}
                  onChange={(e) => setNewProduct((f) => ({ ...f, productName: e.target.value }))}
                  placeholder="e.g. SICAM PAS/PQS"
                  disabled={addingProduct}
                />
              </div>
              <div className="manual-add-field">
                <label htmlFor="manual-version">Version</label>
                <input
                  id="manual-version"
                  type="text"
                  value={newProduct.version}
                  onChange={(e) => setNewProduct((f) => ({ ...f, version: e.target.value }))}
                  placeholder="Optional"
                  disabled={addingProduct}
                />
              </div>
              <button
                className="btn btn-primary manual-add-btn"
                onClick={handleAddSingleProduct}
                disabled={addingProduct || !newProduct.vendorName.trim() || !newProduct.productName.trim()}
              >
                {addingProduct ? 'Adding…' : 'Add Product'}
              </button>
            </div>
          </section>

          <hr />

          <section>
            <div className="assigned-products-header">
              <div>
                <h4>Assigned Products</h4>
                <p className="text-muted">{assignedProducts.length} product(s) currently assigned to this team.</p>
              </div>
              <input
                type="text"
                className="form-select"
                placeholder="Search assigned products or vendors..."
                value={search}
                onChange={(e) => setSearch(e.target.value)}
              />
            </div>

            {dataLoading ? (
              <LoadingSpinner size="sm" label="" />
            ) : filteredProducts.length === 0 ? (
              <p className="text-muted no-products-message">
                {assignedProducts.length === 0
                  ? 'No products are currently assigned to this team. Upload a file above to get started.'
                  : 'No assigned products match your search.'}
              </p>
            ) : (
              <div className="assigned-product-list">
                {filteredProducts.map((product) => (
                  <div key={product.id} className="assigned-product-row">
                    {editingId === product.id ? (
                      <div className="assigned-product-edit-row">
                        <div className="assigned-product-edit-grid">
                          <div className="manual-add-field">
                            <label htmlFor={`edit-vendor-${product.id}`}>Vendor</label>
                            <input
                              id={`edit-vendor-${product.id}`}
                              type="text"
                              value={editForm.vendorName}
                              onChange={(e) => setEditForm((f) => ({ ...f, vendorName: e.target.value }))}
                              disabled={savingEdit}
                            />
                          </div>
                          <div className="manual-add-field">
                            <label htmlFor={`edit-product-${product.id}`}>Product</label>
                            <input
                              id={`edit-product-${product.id}`}
                              type="text"
                              value={editForm.productName}
                              onChange={(e) => setEditForm((f) => ({ ...f, productName: e.target.value }))}
                              disabled={savingEdit}
                            />
                          </div>
                          <div className="manual-add-field">
                            <label htmlFor={`edit-version-${product.id}`}>Version</label>
                            <input
                              id={`edit-version-${product.id}`}
                              type="text"
                              value={editForm.version}
                              onChange={(e) => setEditForm((f) => ({ ...f, version: e.target.value }))}
                              placeholder="Optional"
                              disabled={savingEdit}
                            />
                          </div>
                        </div>
                        <div className="assigned-product-edit-actions">
                          <button className="btn btn-secondary" onClick={cancelEdit} disabled={savingEdit}>
                            Cancel
                          </button>
                          <button
                            className="btn btn-primary"
                            onClick={() => handleSaveEdit(product.id)}
                            disabled={savingEdit || !editForm.vendorName.trim() || !editForm.productName.trim()}
                          >
                            {savingEdit ? 'Saving…' : 'Save'}
                          </button>
                        </div>
                      </div>
                    ) : (
                      <>
                        <div>
                          <strong>{product.name || 'Unnamed product'}</strong>
                          <div className="assigned-product-vendor">{product.vendor_name || 'Unknown vendor'}</div>
                          {product.version && (
                            <div className="assigned-product-version">
                              <span className="version-label">Version:</span>{product.version}
                            </div>
                          )}
                        </div>
                        <div className="assigned-product-actions">
                          <button
                            className="btn btn-outline"
                            onClick={() => startEdit(product)}
                            disabled={loading}
                          >
                            <i className="fas fa-pen" aria-hidden="true"></i> Edit
                          </button>
                          <button
                            className="btn btn-outline"
                            onClick={() => handleRemoveProduct(product.id)}
                            disabled={loading}
                          >
                            Delete
                          </button>
                        </div>
                      </>
                    )}
                  </div>
                ))}
              </div>
            )}
          </section>
      </div>
    </Modal>
  );
};

export default TeamProductsModal;
