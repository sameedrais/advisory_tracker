const TeamService = require('../services/TeamService');

// Column names accepted for each field, most specific first. Matched
// case-insensitively against the sheet's header row (exact match first,
// then substring) so common variants (e.g. "OEM/Vendor", "Product Name")
// all resolve without the caller needing an exact template.
const VENDOR_COLUMN_ALIASES = ['vendor name', 'oem/vendor', 'vendor_name', 'vendor', 'oem', 'manufacturer'];
const PRODUCT_COLUMN_ALIASES = ['product name', 'product_name', 'product', 'name'];

// knex's .returning('id') resolves to raw scalar ids on some drivers and to
// { id } row objects on others (see BaseModel.create for the same guard).
function extractId(result) {
  return typeof result === 'object' && result !== null ? result.id : result;
}

// Resolve which header in `headers` represents a given field, skipping any
// header already claimed by another field so "Product" can't also win as
// the vendor column on sheets that only have product data.
function resolveColumn(headers, aliases, excludeHeader) {
  const candidates = headers.filter((h) => h !== excludeHeader);
  const lower = candidates.map((h) => String(h).toLowerCase().trim());

  for (const alias of aliases) {
    const idx = lower.findIndex((h) => h === alias);
    if (idx !== -1) return candidates[idx];
  }
  for (const alias of aliases) {
    const idx = lower.findIndex((h) => h.includes(alias));
    if (idx !== -1) return candidates[idx];
  }
  return null;
}

const teamController = {
  // Get all teams
  async getAllTeams(req, res) {
    try {
      const teams = await TeamService.getAllTeams();
      res.json(teams);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },

  // Get active teams only
  async getActiveTeams(req, res) {
    try {
      const teams = await TeamService.getActiveTeams();
      res.json(teams);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },

  // Get team by ID
  async getTeamById(req, res) {
    try {
      const { id } = req.params;
      const team = await TeamService.getTeamById(id);
      res.json(team);
    } catch (error) {
      const statusCode = error.message === 'Team not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Create new team (Admin only)
  async createTeam(req, res) {
    try {
      const team = await TeamService.createTeam(req.body);
      res.status(201).json(team);
    } catch (error) {
      const statusCode = error.message.includes('already exists') ? 409 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Update team (Admin only)
  async updateTeam(req, res) {
    try {
      const { id } = req.params;
      const team = await TeamService.updateTeam(id, req.body);
      res.json(team);
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'Team not found') statusCode = 404;
      else if (error.message.includes('already exists')) statusCode = 409;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Delete team (Admin only)
  async deleteTeam(req, res) {
    try {
      const { id } = req.params;
      await TeamService.deleteTeam(id);
      res.status(204).send();
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'Team not found') statusCode = 404;
      else if (error.message.includes('has members')) statusCode = 400;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Get team members
  async getTeamMembers(req, res) {
    try {
      const { id } = req.params;
      const members = await TeamService.getTeamMembers(id);
      res.json(members);
    } catch (error) {
      const statusCode = error.message === 'Team not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Add member to team
  async addMemberToTeam(req, res) {
    try {
      const { userId, teamId } = req.params;
      await TeamService.addMemberToTeam(parseInt(userId), parseInt(teamId));
      res.json({ message: 'User added to team successfully' });
    } catch (error) {
      let statusCode = 500;
      if (error.message.includes('not found')) statusCode = 404;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Remove member from team
  async removeMemberFromTeam(req, res) {
    try {
      const { userId } = req.params;
      await TeamService.removeMemberFromTeam(parseInt(userId));
      res.json({ message: 'User removed from team successfully' });
    } catch (error) {
      const statusCode = error.message === 'User not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Get products assigned to a team
  async getTeamProducts(req, res) {
    try {
      const { id } = req.params;
      const products = await TeamService.getTeamProducts(id);
      res.json(products);
    } catch (error) {
      const statusCode = error.message === 'Team not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Replace the full product list for a team
  async setTeamProducts(req, res) {
    try {
      const { id } = req.params;
      const { productIds } = req.body;
      const products = await TeamService.setTeamProducts(id, productIds);
      res.json(products);
    } catch (error) {
      const statusCode = error.message === 'Team not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Upload team vendor/product file and assign those products to the team
  async uploadTeamProducts(req, res) {
    try {
      const { id } = req.params;
      const team = await TeamService.getTeamById(id);
      if (!team) {
        return res.status(404).json({ error: 'Team not found' });
      }

      if (!req.fileInfo) {
        return res.status(400).json({ error: 'No file uploaded' });
      }

      const FileProcessingService = require('../services/FileProcessingService');
      const db = require('../config/db');

      const fileExtension = req.fileInfo.extension;
      const processed = await FileProcessingService.processSheetFile(req.fileInfo.path, fileExtension);
      const rows = processed.rows || [];
      const headers = processed.headers || [];

      if (rows.length === 0) {
        return res.status(400).json({
          error: 'The uploaded file has no data rows. Add at least one product row below the header row and try again.'
        });
      }

      const vendorColumn = resolveColumn(headers, VENDOR_COLUMN_ALIASES);
      const productColumn = resolveColumn(headers, PRODUCT_COLUMN_ALIASES, vendorColumn);

      if (!vendorColumn || !productColumn) {
        const missing = [!vendorColumn && 'Vendor Name', !productColumn && 'Product Name'].filter(Boolean);
        return res.status(400).json({
          error: `Could not find required column(s): ${missing.join(', ')}. Detected columns: ${headers.join(', ') || 'none'}. ` +
            `The file must have a "Vendor Name" column and a "Product Name" column.`
        });
      }

      const importedProducts = [];
      const importedVendorMap = {};
      const productIds = [];
      let skippedRows = 0;

      const newAssignments = await db.transaction(async (trx) => {
        for (const row of rows) {
          const vendorName = row[vendorColumn];
          const productName = row[productColumn];
          if (!vendorName || !productName) {
            skippedRows += 1;
            continue;
          }

          const vendorKey = String(vendorName).trim();
          let vendor = importedVendorMap[vendorKey];
          if (!vendor) {
            vendor = await trx('vendors')
              .whereRaw('LOWER(name) = LOWER(?)', [vendorKey])
              .first();

            if (!vendor) {
              const [inserted] = await trx('vendors')
                .insert({ name: vendorKey })
                .returning('id');
              vendor = await trx('vendors').where('id', extractId(inserted)).first();
            }
            importedVendorMap[vendorKey] = vendor;
          }

          const productKey = String(productName).trim();
          let product = await trx('products')
            .whereRaw('LOWER(name) = LOWER(?)', [productKey])
            .andWhere('vendor_id', vendor.id)
            .first();

          if (!product) {
            const [inserted] = await trx('products')
              .insert({ name: productKey, vendor_id: vendor.id })
              .returning('id');
            product = await trx('products').where('id', extractId(inserted)).first();
          }

          if (product && !productIds.includes(product.id)) {
            productIds.push(product.id);
            importedProducts.push(product);
          }
        }

        if (productIds.length === 0) {
          return [];
        }

        const existingTeamProducts = await trx('team_products')
          .where('team_id', id)
          .select('product_id');
        const existingProductIds = existingTeamProducts.map((row) => row.product_id);

        const assignments = productIds
          .filter((productId) => !existingProductIds.includes(productId))
          .map((productId) => ({ team_id: id, product_id: productId }));

        if (assignments.length > 0) {
          await trx('team_products').insert(assignments);
        }

        return assignments;
      });

      if (productIds.length === 0) {
        return res.status(400).json({
          error: `No valid rows found. Every row was missing a value in "${vendorColumn}" or "${productColumn}". ` +
            `${skippedRows} row(s) skipped out of ${rows.length}.`
        });
      }

      const products = await TeamService.getTeamProducts(id);
      const addedCount = newAssignments.length;
      const alreadyAssignedCount = productIds.length - addedCount;

      let message;
      if (addedCount > 0) {
        message = `${addedCount} product(s) added to ${team.name}.`;
        if (alreadyAssignedCount > 0) message += ` ${alreadyAssignedCount} were already assigned.`;
      } else {
        message = `No new products added — all ${alreadyAssignedCount} matched product(s) were already assigned to ${team.name}.`;
      }
      if (skippedRows > 0) message += ` ${skippedRows} row(s) skipped due to missing vendor/product values.`;

      res.json({
        message,
        importedCount: addedCount,
        matchedCount: productIds.length,
        alreadyAssignedCount,
        skippedRows,
        totalRows: rows.length,
        products
      });
    } catch (error) {
      console.error('Error uploading team products:', error);
      res.status(500).json({ error: error.message || 'Failed to upload team products' });
    }
  },

  async removeTeamProduct(req, res) {
    try {
      const { id, productId } = req.params;
      const team = await TeamService.getTeamById(id);
      if (!team) {
        return res.status(404).json({ error: 'Team not found' });
      }

      const db = require('../config/db');
      await db('team_products')
        .where({ team_id: id, product_id: parseInt(productId, 10) })
        .del();

      const products = await TeamService.getTeamProducts(id);
      res.json({
        message: 'Product removed from team successfully',
        products
      });
    } catch (error) {
      console.error('Error removing team product:', error);
      res.status(500).json({ error: error.message || 'Failed to remove team product' });
    }
  }
};

module.exports = teamController;
