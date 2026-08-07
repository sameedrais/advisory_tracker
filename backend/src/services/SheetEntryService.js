const db = require('../config/db');
const NotificationService = require('./NotificationService');

class SheetEntryService {
  
  // Save entries from processed file data to database
  static async saveSheetEntries(sheetId, processedData) {
    try {
      const entries = [];
      
      // Column mapping from Excel headers to database columns
      const columnMapping = {
        // Basic product information
        'Product Name': 'product_name',
        'Product': 'product_name',
        'Name': 'product_name',
        'Product/Name': 'product_name',
        'OEM/Vendor': 'oem_vendor',
        'Vendor Name': 'oem_vendor', // Map vendor_name to oem_vendor to consolidate
        'Vendor': 'oem_vendor',
        'Manufacturer': 'oem_vendor',
        'Source': 'source',
        
        // Location and deployment
        'Installation Location': 'location',
        'Site': 'location', // Alternative header for location
        'Distribution Site': 'distribution_site',
        'Deployment Status': 'status',
        'Status': 'current_status', // Final status column
        'Deployed in KE?': 'deployed_in_ke',
        'Product Deployed in KE?': 'deployed_in_ke',
        'Y/N': 'deployed_in_ke', // Short form header
        
        // Risk and security
        'Risk Level': 'risk_level',
        'CVE': 'cve',
        
        // Dates
        'Date Installed': 'date',
        'Date': 'vendor_contact_date',
        'Patching Est. Release Date': 'patching_est_release_date',
        'Implementation Date': 'implementation_date',
        'Implementation Time': 'implementation_date', // Alternative header
      
        
        // Vendor interaction
        'Vendor Contacted': 'vendor_contacted',
        'Vendor Contacted (Y/N)': 'vendor_contacted',
        
        // Controls and mitigation
        'Compensatory Controls Provided': 'compensatory_controls_provided',
        'Compensatory Controls Provided (Y/N)': 'compensatory_controls_provided',
        'Compensatory Controls Details': 'compensatory_controls_details',
        'Mitigation Steps': 'mitigation_steps',
        
        // Time and comments
        'Est.Time': 'estimated_time',
        'Estimated Time': 'estimated_time',
        'Comments': 'comments',
        'Notes': 'notes',
        'Budget Allocated': 'budget_allocated',
        
        // Technical details
        'Technical Specifications': 'technical_specs',
        'Maintenance Schedule': 'maintenance_schedule',
        'Est. Time': 'estimated_time',
        'Estimated Time': 'estimated_time',
        'Affected Systems': 'affected_systems',
        
        // Status and tracking
        'Status': 'current_status',
        'Current Status': 'current_status',
        'Priority Level': 'priority_level',
        'Resolution Status': 'resolution_status',
        'Approval Status': 'approval_status',
        'Approved By': 'approved_by',
        
        // Comments and notes
        'Comments': 'comments',
        'Notes': 'notes',
        'Testing Results': 'testing_results',
        

      };
      
      // Convert processed data to database entries
      console.log('Processing rows for database insertion...');
      
      for (const [index, row] of processedData.rows.entries()) {
        try {
          // Skip rows that look like headers or contain placeholder values
          const rowValues = typeof row === 'object' && !Array.isArray(row) 
            ? Object.values(row) 
            : row;
          
          // Check if this row contains header-like values - be more specific to avoid false positives
          const hasHeaderValues = rowValues.some(value => {
            if (!value) return false;
            const strValue = String(value).trim().toLowerCase();
            // Only skip if the entire row looks like headers, not just if it contains one header-like value
            return strValue === 'y/n' || 
                   strValue === 'oem/vendor' || 
                   strValue === 'product name' ||
                   strValue === 'risk level' ||
                   strValue === 'cve' ||
                   strValue === 'source' ||
                   strValue === 'vendor contacted';
          });
          
          // More conservative header detection - only skip if multiple header-like values are found
          const headerLikeCount = rowValues.filter(value => {
            if (!value) return false;
            const strValue = String(value).trim().toLowerCase();
            return strValue === 'y/n' || 
                   strValue === 'oem/vendor' || 
                   strValue === 'product name' ||
                   strValue === 'risk level' ||
                   strValue === 'cve' ||
                   strValue === 'source' ||
                   strValue === 'vendor contacted';
          }).length;
          
          if (headerLikeCount >= 3) { // Only skip if 3 or more header-like values found
            console.log(`Skipping row ${index + 1} - appears to be header row (${headerLikeCount} header-like values)`);
            continue;
          }
          
          const entry = {
            sheet_id: sheetId,
            created_at: new Date(),
            updated_at: new Date()
          };
          
          // Handle both object and array format with column mapping
          if (typeof row === 'object' && !Array.isArray(row)) {
            // Row is already an object - apply column mapping
            Object.keys(row).forEach(key => {
              const dbColumn = columnMapping[key];
              if (dbColumn && row[key] !== null && row[key] !== undefined && row[key] !== '') {
                let value = String(row[key]).trim();
                
                console.log(`Processing column "${key}" -> "${dbColumn}" with value: "${value}"`);
                
                // Handle specific data transformations
                if (dbColumn.includes('date') && value) {
                  // Ensure date format is correct
                  if (value.includes('/')) {
                    // Convert MM/DD/YYYY to YYYY-MM-DD
                    const parts = value.split('/');
                    if (parts.length === 3) {
                      value = `${parts[2]}-${parts[0].padStart(2, '0')}-${parts[1].padStart(2, '0')}`;
                    }
                  }
                }
                
                // Handle boolean-like values
                if (dbColumn === 'deployed_in_ke' || dbColumn === 'vendor_contacted' || dbColumn === 'compensatory_controls_provided') {
                  if (value.toLowerCase() === 'yes' || value.toLowerCase() === 'y' || value === '1') {
                    value = 'Y';
                  } else if (value.toLowerCase() === 'no' || value.toLowerCase() === 'n' || value === '0') {
                    value = 'N';
                  } else if (value.toLowerCase() === 'y/n' || value.toLowerCase() === 'n/a' || value.toLowerCase() === 'na') {
                    // Skip placeholder values
                    value = null;
                  } else {
                    // If it's not a recognized Y/N value, set to null
                    value = null;
                  }
                }
                
                // Only set the value if it's not null after processing
                if (value !== null) {
                  entry[dbColumn] = value;
                  if (dbColumn === 'product_name') {
                    console.log(`✅ Successfully set product_name to: "${value}"`);
                  } else if (dbColumn === 'oem_vendor') {
                    console.log(`✅ Successfully set oem_vendor to: "${value}"`);
                  }
                }
              }
            });
          } else {
            // Row is an array
            processedData.headers.forEach((header, colIndex) => {
              const dbColumn = columnMapping[header];
              if (dbColumn && row[colIndex] !== null && row[colIndex] !== undefined && row[colIndex] !== '') {
                let value = String(row[colIndex]).trim();
                
                console.log(`Processing array column "${header}" (index ${colIndex}) -> "${dbColumn}" with value: "${value}"`);
                
                // Apply same transformations as above
                if (dbColumn.includes('date') && value) {
                  if (value.includes('/')) {
                    const parts = value.split('/');
                    if (parts.length === 3) {
                      value = `${parts[2]}-${parts[0].padStart(2, '0')}-${parts[1].padStart(2, '0')}`;
                    }
                  }
                }
                
                if (dbColumn === 'deployed_in_ke' || dbColumn === 'vendor_contacted' || dbColumn === 'compensatory_controls_provided') {
                  if (value.toLowerCase() === 'yes' || value.toLowerCase() === 'y' || value === '1') {
                    value = 'Y';
                  } else if (value.toLowerCase() === 'no' || value.toLowerCase() === 'n' || value === '0') {
                    value = 'N';
                  } else if (value.toLowerCase() === 'y/n' || value.toLowerCase() === 'n/a' || value.toLowerCase() === 'na') {
                    // Skip placeholder values
                    value = null;
                  } else {
                    // If it's not a recognized Y/N value, set to null
                    value = null;
                  }
                }
                
                // Only set the value if it's not null after processing
                if (value !== null) {
                  entry[dbColumn] = value;
                  if (dbColumn === 'product_name') {
                    console.log(`✅ Successfully set product_name from array to: "${value}"`);
                  } else if (dbColumn === 'oem_vendor') {
                    console.log(`✅ Successfully set oem_vendor from array to: "${value}"`);
                  }
                }
              }
            });
          }

          // Try to match product and vendor based on product name
          if (entry.product_name) {
            try {
              const product = await this.findMatchingProduct(entry.product_name, entry.oem_vendor);
              if (product) {
                entry.product_id = product.id;
                entry.vendor_id = product.vendor_id;
              }
            } catch (productError) {
              console.warn(`Could not match product for row ${index + 1}:`, productError.message);
            }
          }

          // Ensure we have some minimal data before saving
          if (entry.product_name || entry.oem_vendor || entry.source) {
            console.log(`Entry ${index + 1} to be saved:`, {
              product_name: entry.product_name,
              oem_vendor: entry.oem_vendor,
              source: entry.source
            });
            entries.push(entry);
          } else {
            console.warn(`Skipping row ${index + 1} - insufficient data`);
            console.warn(`Row ${index + 1} details:`, {
              row_data: row,
              entry_data: entry,
              headers: processedData.headers
            });
          }
        } catch (rowError) {
          console.error(`Error processing row ${index + 1}:`, rowError);
          // Continue processing other rows
        }
      }
      
      // Batch insert all entries
      const insertedEntries = await db('sheet_entries').insert(entries).returning('*');
      
      return {
        success: true,
        count: insertedEntries.length,
        entries: insertedEntries
      };
      
    } catch (error) {
      console.error('Error saving sheet entries:', error);
      throw new Error(`Failed to save sheet entries: ${error.message}`);
    }
  }

  /**
   * Distribute existing sheet entries to multiple teams
   * Creates copies of existing entries for each team
   * @param {number} sheetId - Sheet ID to distribute
   * @param {number} distributedBy - User ID who is distributing
   * @param {Array} teams - Teams to distribute to
   * @returns {Object} Distribution results
   */
  static async distributeSheetToTeams(sheetId, distributedBy, teams = null) {
    try {
      // If no teams provided, fetch all active teams from database
      if (!teams || teams.length === 0) {
        const Team = require('../models/Team');
        const activeTeams = await Team.findActiveTeams();
        teams = activeTeams.map(t => t.name.toLowerCase());
      }
      console.log(`Distributing sheet ${sheetId} to teams:`, teams);
      
      // Get existing entries for this sheet
      const existingEntries = await db('sheet_entries')
        .where('sheet_id', sheetId)
        .whereNull('assigned_team'); // Only get entries not yet assigned to teams
      
      if (existingEntries.length === 0) {
        throw new Error('No entries found for this sheet or all entries are already assigned to teams');
      }
      
      console.log(`Found ${existingEntries.length} entries to distribute`);
      
      const distributionResults = [];
      
      for (const team of teams) {
        console.log(`Creating entries for team: ${team}`);
        
        // Create copies of entries for this team
        const teamEntries = existingEntries.map(entry => {
          const { id, assigned_team, created_at, updated_at, ...entryData } = entry;
          return {
            ...entryData,
            assigned_team: team,
            created_at: new Date(),
            updated_at: new Date()
          };
        });
        
        const insertedEntries = await db('sheet_entries')
          .insert(teamEntries)
          .returning('*');
        
        distributionResults.push({
          team,
          entriesCreated: insertedEntries.length,
          entries: insertedEntries
        });
        
        console.log(`Created ${insertedEntries.length} entries for ${team} team`);
      }
      
      // Update the sheet to mark it as distributed
      await db('sheets')
        .where('id', sheetId)
        .update({
          distributed_to_teams: JSON.stringify(teams),
          updated_at: new Date()
        });
      
      console.log(`Successfully distributed sheet ${sheetId} to ${teams.length} teams`);
      
      return {
        success: true,
        sheetId,
        teamsCount: teams.length,
        totalEntriesCreated: distributionResults.reduce((sum, result) => sum + result.entriesCreated, 0),
        distributionResults
      };
      
    } catch (error) {
      console.error('Error distributing sheet to teams:', error);
      throw new Error(`Failed to distribute sheet to teams: ${error.message}`);
    }
  }

  /**
   * Distribute new sheet data to multiple teams
   * Creates entries from processed data for each team
   */
  static async distributeNewSheetToTeams(sheetId, processedData, teams = null) {
    try {
      // If no teams provided, fetch all active teams from database
      if (!teams || teams.length === 0) {
        const Team = require('../models/Team');
        const activeTeams = await Team.findActiveTeams();
        teams = activeTeams.map(t => t.name.toLowerCase());
      }
      console.log(`Distributing new sheet ${sheetId} to teams:`, teams);
      
      const distributionResults = [];
      
      for (const team of teams) {
        console.log(`Creating entries for team: ${team}`);
        
        // Process data for this specific team
        const teamEntries = [];
        
        for (const [index, row] of processedData.rows.entries()) {
          try {
            // Create entry object for this team
            const entry = {
              sheet_id: sheetId,
              assigned_team: team,
              created_at: new Date(),
              updated_at: new Date()
            };

            // Apply column mapping (same as in saveSheetEntries)
            for (const [excelColumn, dbColumn] of Object.entries(this.getColumnMapping())) {
              if (row.hasOwnProperty(excelColumn) && row[excelColumn] !== null && row[excelColumn] !== undefined && row[excelColumn] !== '') {
                let value = row[excelColumn];
                
                // Handle dates
                if (dbColumn.includes('date') && value) {
                  try {
                    if (typeof value === 'number') {
                      const excelEpoch = new Date(1900, 0, 1);
                      const date = new Date(excelEpoch.getTime() + (value - 2) * 24 * 60 * 60 * 1000);
                      value = date.toISOString().split('T')[0];
                    } else if (typeof value === 'string') {
                      const parsedDate = new Date(value);
                      if (!isNaN(parsedDate.getTime())) {
                        value = parsedDate.toISOString().split('T')[0];
                      }
                    }
                  } catch (dateError) {
                    console.warn(`Date parsing error for ${dbColumn}:`, dateError);
                  }
                }
                
                entry[dbColumn] = value;
              }
            }

            // Try to match product and vendor
            if (entry.product_name) {
              try {
                const product = await this.findMatchingProduct(entry.product_name, entry.oem_vendor);
                if (product) {
                  entry.product_id = product.id;
                  entry.vendor_id = product.vendor_id;
                }
              } catch (productError) {
                console.warn(`Could not match product for ${team} team row ${index + 1}:`, productError.message);
              }
            }

            // Ensure we have minimal data
            if (entry.product_name || entry.vendor_name || entry.source) {
              teamEntries.push(entry);
            }
          } catch (rowError) {
            console.error(`Error processing row ${index + 1} for team ${team}:`, rowError);
          }
        }
        
        // Insert entries for this team
        if (teamEntries.length > 0) {
          const insertedEntries = await db('sheet_entries').insert(teamEntries).returning('*');
          
          distributionResults.push({
            team: team,
            count: insertedEntries.length,
            entries: insertedEntries
          });
          
          console.log(`Successfully created ${insertedEntries.length} entries for ${team} team`);
        }
      }

      // Update sheet to mark as distributed
      await db('sheets')
        .where('id', sheetId)
        .update({
          distributed_to_teams: JSON.stringify(teams),
          updated_at: new Date()
        });

      return {
        success: true,
        distributedTeams: teams,
        results: distributionResults,
        totalEntries: distributionResults.reduce((sum, result) => sum + result.count, 0)
      };
      
    } catch (error) {
      console.error('Error distributing sheet to teams:', error);
      throw new Error(`Failed to distribute sheet to teams: ${error.message}`);
    }
  }

  /**
   * Get column mapping for consistent processing
   */
  static getColumnMapping() {
    return {
      // Basic product information
      'Product Name': 'product_name',
      'Product': 'product_name',
      'Name': 'product_name',
      'Product/Name': 'product_name',
      'OEM/Vendor': 'oem_vendor',
      'Vendor Name': 'oem_vendor',
      'Vendor': 'oem_vendor',
      'Manufacturer': 'oem_vendor',
      'Source': 'source',
      
      // Location and deployment
      'Installation Location': 'location',
      'Site': 'location',
      'Distribution Site': 'distribution_site',
      'Deployment Status': 'status',
      'Status': 'current_status',
      'Deployed in KE?': 'deployed_in_ke',
      'Product Deployed in KE?': 'deployed_in_ke',
      'Y/N': 'deployed_in_ke',
      
      // Risk and security
      'Risk Level': 'risk_level',
      'CVE': 'cve',
      
      // Dates
      'Date Installed': 'date',
      'Date': 'vendor_contact_date',
      'Patching Est. Release Date': 'patching_est_release_date',
      'Implementation Date': 'implementation_date',
      'Implementation Time': 'implementation_date',
      'Testing Date': 'testing_date',
      'Approval Date': 'approval_date',
      'Compliance Deadline': 'compliance_deadline',
      
      // Vendor interaction
      'Vendor Contacted': 'vendor_contacted',
      'Vendor Contacted (Y/N)': 'vendor_contacted',
      
      // Controls and mitigation
      'Compensatory Controls Provided': 'compensatory_controls_provided',
      'Compensatory Controls Provided (Y/N)': 'compensatory_controls_provided',
      'Compensatory Controls Details': 'compensatory_controls_details',
      'Mitigation Steps': 'mitigation_steps',
      
      // Time and comments
      'Est.Time': 'estimated_time',
      'Estimated Time': 'estimated_time',
      'Comments': 'comments',
      'Notes': 'notes',
      'Budget Allocated': 'budget_allocated',
      
      // Technical details
      'Technical Specifications': 'technical_specs',
      'Maintenance Schedule': 'maintenance_schedule',
      'Affected Systems': 'affected_systems',
      
      // Status and tracking
      'Priority Level': 'priority_level',
      'Resolution Status': 'resolution_status',
      'Approval Status': 'approval_status',
      'Approved By': 'approved_by',
      'Testing Results': 'testing_results',
      
      // Compliance
      'Compliance Required': 'compliance_required',
      'Compliance Framework': 'compliance_framework',
      'Testing Completed': 'testing_completed'
    };
  }
  
  // Get all entries for a specific sheet
  static async getSheetEntries(sheetId) {
    try {
      const entries = await db('sheet_entries')
        .where('sheet_id', sheetId)
        .orderBy('id', 'asc');
      
      return entries;
    } catch (error) {
      throw new Error(`Failed to get sheet entries: ${error.message}`);
    }
  }
  
  // Get all entries from all sheets, one row per (entry x team) pair, each
  // merged with THAT team's own sheet_responses data. Every team gets the
  // full sheet (see SheetService.getTeamSheetData / distributeToAllTeams),
  // so a product owned by Distribution and flagged deployed_in_ke='Y' there
  // must show as 'Y' for Distribution regardless of what Transmission's
  // separate copy of the same advisory says - collapsing to a single
  // "whichever team last touched it" row (the old behavior) hid that.
  static async getAllEntries() {
    try {
      const latestResponse = db('sheet_responses')
        .distinctOn(['team_sheet_id', 'original_entry_id'])
        .select(
          'team_sheet_id',
          'original_entry_id',
          'deployed_in_ke',
          'current_status',
          'comments',
          'vendor_contacted',
          'compensatory_controls_provided',
          'estimated_time',
          'sites',
          'updated_at as response_updated_at'
        )
        .orderBy('team_sheet_id', 'asc')
        .orderBy('original_entry_id', 'asc')
        .orderBy('updated_at', 'desc');

      const rows = await db('sheet_entries as se')
        .join('sheets as s', 'se.sheet_id', 's.id')
        .leftJoin('team_sheets as ts', 'ts.sheet_id', 'se.sheet_id')
        .leftJoin('teams as t', 'ts.team_id', 't.id')
        .leftJoin(latestResponse.as('lr'), function () {
          this.on('lr.team_sheet_id', '=', 'ts.id').andOn('lr.original_entry_id', '=', 'se.id');
        })
        .select(
          'se.*',
          's.title as sheet_title',
          's.month_year as sheet_month',
          's.file_name as sheet_file',
          't.id as team_id',
          't.id as responding_team_id',
          't.name as team_name',
          'lr.response_updated_at',
          db.raw('COALESCE(lr.deployed_in_ke, se.deployed_in_ke) as deployed_in_ke'),
          db.raw('COALESCE(lr.current_status, se.current_status) as current_status'),
          db.raw('COALESCE(lr.current_status, se.current_status) as status'),
          db.raw('COALESCE(lr.comments, se.comments) as comments'),
          db.raw('COALESCE(lr.vendor_contacted, se.vendor_contacted) as vendor_contacted'),
          db.raw('COALESCE(lr.compensatory_controls_provided, se.compensatory_controls_provided) as compensatory_controls_provided'),
          db.raw('COALESCE(lr.estimated_time, se.estimated_time) as estimated_time'),
          db.raw("COALESCE(lr.sites, se.sites, '[]'::jsonb) as sites")
        )
        .orderBy(['s.month_year', 'se.id', 't.name']);

      return rows;
    } catch (error) {
      throw new Error(`Failed to get all entries: ${error.message}`);
    }
  }

  // Get single entry by ID with detailed information
  static async getEntryById(id) {
    try {
      const entry = await db('sheet_entries')
        .join('sheets', 'sheet_entries.sheet_id', 'sheets.id')
        .select(
          'sheet_entries.*',
          'sheets.title as sheet_title',
          'sheets.month_year as sheet_month',
          'sheets.file_name as sheet_file',
          'sheets.created_at as sheet_created_at'
        )
        .where('sheet_entries.id', id)
        .first();
      
      if (!entry) {
        throw new Error('Entry not found');
      }
      
      return entry;
    } catch (error) {
      throw new Error(`Failed to get entry: ${error.message}`);
    }
  }
  
  // Filter entries by criteria with merged response data
  static async filterEntries(filters = {}) {
    try {
      // First get all entries with merged response data
      const allEntries = await this.getAllEntries();
      
      // Apply filters to the merged data
      let filteredEntries = allEntries.filter(entry => {
        for (const [key, value] of Object.entries(filters)) {
          if (value !== undefined && value !== null && value !== '') {
            if (key === 'month') {
              const monthNumber = this.getMonthNumber(value);
              if (monthNumber) {
                const entryMonth = new Date(entry.sheet_month).getMonth() + 1;
                if (entryMonth !== monthNumber) return false;
              }
            } else if (key === 'year') {
              const entryYear = new Date(entry.sheet_month).getFullYear();
              if (entryYear !== parseInt(value)) return false;
            } else if (key === 'sheet_id') {
              if (entry.sheet_id !== parseInt(value)) return false;
            } else if (key === 'sheet_title') {
              if (!entry.sheet_title.toLowerCase().includes(value.toLowerCase())) return false;
            } else if (key === 'deployed_in_ke') {
              // Handle both "Y"/"N" and "Yes"/"No" formats for deployed_in_ke filter
              const filterValue = value.toUpperCase();
              const entryValue = entry.deployed_in_ke ? entry.deployed_in_ke.toUpperCase() : '';
              
              // Map filter values to possible entry values
              if (filterValue === 'Y' || filterValue === 'YES') {
                if (entryValue !== 'Y' && entryValue !== 'YES') return false;
              } else if (filterValue === 'N' || filterValue === 'NO') {
                if (entryValue !== 'N' && entryValue !== 'NO') return false;
              } else {
                // For any other filter value, do exact match
                if (entryValue !== filterValue) return false;
              }
            } else if (key === 'status' || key === 'current_status') {
              if (entry.current_status !== value) return false;
            } else if (key === 'team' || key === 'assigned_team') {
              if (entry.assigned_team !== value) return false;
            } else if (key === 'location') {
              if (!entry.location?.toLowerCase().includes(value.toLowerCase())) return false;
            } else if (key === 'product_name') {
              if (!entry.product_name?.toLowerCase().includes(value.toLowerCase())) return false;
            } else if (key === 'vendor' || key === 'vendor_name' || key === 'oem_vendor') {
              if (!entry.oem_vendor?.toLowerCase().includes(value.toLowerCase())) return false;
            } else if (key === 'risk_level') {
              if (entry.risk_level !== value) return false;
            } else if (key === 'cve') {
              if (!entry.cve?.toLowerCase().includes(value.toLowerCase())) return false;
            } else if (key === 'vendor_contacted') {
              if (entry.vendor_contacted !== value) return false;
            } else if (key === 'compensatory_controls_provided') {
              if (entry.compensatory_controls_provided !== value) return false;
            } else if (key === 'site') {
              const entrySites = Array.isArray(entry.sites) ? entry.sites : [];
              const matchesSite = entrySites.some(s => s?.toLowerCase().includes(value.toLowerCase()));
              if (!matchesSite) return false;
            }
          }
        }
        return true;
      });
      
      return filteredEntries;
    } catch (error) {
      throw new Error(`Failed to filter entries: ${error.message}`);
    }
  }

  // Helper method to convert month name to number
  static getMonthNumber(monthName) {
    const months = {
      'january': 1, 'february': 2, 'march': 3, 'april': 4, 'may': 5, 'june': 6,
      'july': 7, 'august': 8, 'september': 9, 'october': 10, 'november': 11, 'december': 12
    };
    return months[monthName.toLowerCase()];
  }
  
  // Delete all entries for a sheet
  static async deleteSheetEntries(sheetId) {
    try {
      const deletedCount = await db('sheet_entries')
        .where('sheet_id', sheetId)
        .del();
      
      return deletedCount;
    } catch (error) {
      throw new Error(`Failed to delete sheet entries: ${error.message}`);
    }
  }
  
  // Get entry statistics
  static async getEntryStats() {
    try {
      const stats = await db('sheet_entries')
        .join('sheets', 'sheet_entries.sheet_id', 'sheets.id')
        .select(
          db.raw('COUNT(*) as total_entries'),
          db.raw('COUNT(DISTINCT sheet_entries.sheet_id) as total_sheets'),
          db.raw('SUM(CASE WHEN sheet_entries.deployed_in_ke = ? THEN 1 ELSE 0 END) as deployed_yes', ['Yes']),
          db.raw('SUM(CASE WHEN sheet_entries.deployed_in_ke = ? THEN 1 ELSE 0 END) as deployed_no', ['No']),
          db.raw('SUM(CASE WHEN sheet_entries.status = ? THEN 1 ELSE 0 END) as status_completed', ['Completed']),
          db.raw('SUM(CASE WHEN sheet_entries.status = ? THEN 1 ELSE 0 END) as status_in_progress', ['In Progress'])
        )
        .first();
      
      return stats;
    } catch (error) {
      throw new Error(`Failed to get entry statistics: ${error.message}`);
    }
  }

  /**
   * Update a specific sheet entry
   * @param {number} id - Entry ID
   * @param {Object} updateData - Data to update
   * @param {Object} user - User making the update (for notifications)
   * @returns {Object} Updated entry
   */
  static async updateEntry(id, updateData, user = null) {
    try {
      console.log(`🔄 SheetEntryService.updateEntry called for entry ${id}`);
      console.log('📝 Update data received:', JSON.stringify(updateData, null, 2));
      console.log('👤 User:', user ? `${user.email} (${user.role})` : 'No user provided');
      
      const allowedFields = [
        'product_name', 
        'location', 
        'status', 
        'current_status',
        'deployed_in_ke', 
        'team', 
        'date', 
        'notes',
        'comments',
        'patching',
        'patching_est_release_date',
        'implementation_date',
        'vendor_contacted',
        'compensatory_controls_provided',
        'compensatory_controls_details',
        'sites',
        'vendor_contact_date',
        'estimated_time',
        'estimated_completion_date',
        'risk_level'
      ];

      // Filter update data to only allowed fields
      const filteredData = {};
      Object.keys(updateData).forEach(key => {
        if (allowedFields.includes(key)) {
          let value = updateData[key];

          // Handle date fields - convert empty strings to null
          const dateFields = [
            'date',
            'patching_est_release_date',
            'implementation_date',
            'vendor_contact_date',
            'estimated_completion_date'
          ];

          if (dateFields.includes(key)) {
            console.log(`Processing date field ${key}: original value="${value}" (type: ${typeof value})`);
            // Convert empty strings to null for date fields
            if (value === '' || value === undefined || value === null) {
              console.log(`  Converting to null`);
              value = null;
            } else {
              console.log(`  Keeping value: "${value}"`);
            }
          }

          if (key === 'sites') {
            // Normalize to a deduped array of trimmed, non-empty site names
            const rawSites = Array.isArray(value) ? value : (value ? [value] : []);
            const normalizedSites = [...new Set(
              rawSites.map(s => String(s).trim()).filter(Boolean)
            )];
            value = JSON.stringify(normalizedSites);
          }

          filteredData[key] = value;
        } else {
          console.log(`⚠️  Skipping field '${key}' - not in allowed fields`);
        }
      });

      // Site only applies when the product is deployed in KE - enforce this
      // server-side too (previously only the frontend cleared it on toggle).
      if (filteredData.deployed_in_ke === 'N' && filteredData.sites === undefined) {
        filteredData.sites = JSON.stringify([]);
      }

      // Add updated timestamp
      filteredData.updated_at = new Date();
      
      console.log('🔍 Filtered data for database update:', JSON.stringify(filteredData, null, 2));

      console.log('💾 Executing database update...');
      const [updatedEntry] = await db('sheet_entries')
        .where('id', id)
        .update(filteredData)
        .returning('*');

      if (!updatedEntry) {
        console.log('❌ No entry returned from update - entry might not exist');
        throw new Error('Entry not found or could not be updated');
      }

      console.log(`✅ Updated entry ${id} successfully`);
      console.log('📄 Updated entry data:', JSON.stringify(updatedEntry, null, 2));

      // Broadcast real-time update to admin clients via SSE (replaces traditional notifications)
      let sseUpdateSent = false;
      try {
        const { broadcastToAdmins } = require('../routes/sse');
        
        // Get additional context about the entry
        const entryWithSheet = await db('sheet_entries')
          .join('sheets', 'sheet_entries.sheet_id', 'sheets.id')
          .select(
            'sheet_entries.*',
            'sheets.title as sheet_title',
            'sheets.month_year'
          )
          .where('sheet_entries.id', id)
          .first();

        if (entryWithSheet) {
          broadcastToAdmins({
            type: 'entry_updated',
            entry: entryWithSheet,
            updatedBy: user ? {
              id: user.id,
              username: user.username,
              team: user.team_name || 'Unknown'
            } : null,
            updatedFields: Object.keys(filteredData).filter(key => key !== 'updated_at')
          }, 'team_sheet_updated');
          
          sseUpdateSent = true;
          console.log('SSE update sent successfully');
        }
      } catch (sseError) {
        console.error('Error broadcasting SSE update:', sseError);
        sseUpdateSent = false;
      }

      // Only send traditional notification if SSE update failed (fallback)
      if (!sseUpdateSent && user && user.role !== 'admin' && updatedEntry) {
        try {
          await NotificationService.handleEntryUpdate(updatedEntry, user);
          console.log('Fallback notification sent (SSE unavailable)');
        } catch (notificationError) {
          console.error('Error sending fallback notification:', notificationError);
          // Don't fail the update if notification fails
        }
      }

      return updatedEntry;
    } catch (error) {
      console.error('Error updating entry:', error);
      throw new Error('Failed to update entry');
    }
  }

  /**
   * Delete a specific sheet entry
   * @param {number} id - Entry ID
   * @returns {boolean} Success status
   */
  static async deleteEntry(id) {
    try {
      const deletedCount = await db('sheet_entries')
        .where('id', id)
        .del();

      if (deletedCount === 0) {
        throw new Error('Entry not found');
      }

      console.log(`Deleted entry ${id}`);
      return true;
    } catch (error) {
      console.error('Error deleting entry:', error);
      throw new Error('Failed to delete entry');
    }
  }

  /**
   * Get entries by sheet ID
   * @param {number} sheetId - Sheet ID
   * @returns {Array} Array of entries
   */
  static async getEntriesBySheet(sheetId) {
    try {
      const entries = await db('sheet_entries')
        .join('sheets', 'sheet_entries.sheet_id', 'sheets.id')
        .select(
          'sheet_entries.*',
          'sheets.title as sheet_title',
          'sheets.month_year as sheet_month'
        )
        .where('sheet_entries.sheet_id', sheetId)
        .orderBy('sheet_entries.id', 'asc');

      console.log(`Retrieved ${entries.length} entries for sheet ${sheetId}`);
      return entries;
    } catch (error) {
      console.error('Error getting entries by sheet:', error);
      throw new Error('Failed to retrieve entries by sheet');
    }
  }

  /**
   * Delete all sheets (and everything under them) from the database.
   * Deleting sheet_entries alone left sheets/team_sheets behind, so admin
   * dashboard totals (totalSheets) and Team Dashboard sheet counts never
   * reflected a "delete all" - deleting from `sheets` instead cascades
   * through team_sheets, sheet_entries, sheet_responses, notifications,
   * entry_logs and edited_entries_tracking in one statement (all FKs in
   * that chain are ON DELETE CASCADE), so the whole dataset clears together.
   * @returns {Object} Result object with deleted counts
   */
  static async deleteAllEntries() {
    try {
      console.log('Starting to delete all sheets and their entries');

      const totalEntries = parseInt((await db('sheet_entries').count('* as count').first()).count, 10);
      const totalSheets = parseInt((await db('sheets').count('* as count').first()).count, 10);

      console.log(`Found ${totalSheets} sheets (${totalEntries} entries) to delete`);

      const deletedSheets = await db('sheets').del();

      console.log(`Successfully deleted ${deletedSheets} sheets and ${totalEntries} entries`);

      // Notification is best-effort: it must never turn a successful delete
      // into a reported failure (NotificationService.addNotification doesn't
      // exist - createNotification does - so this used to throw here and get
      // reported to the frontend as "Failed to delete all entries" even
      // though the rows were already gone).
      try {
        await NotificationService.createNotification({
          type: 'info',
          title: 'Database Cleanup',
          message: `All sheets (${deletedSheets}) and their entries (${totalEntries} total) have been deleted from the database`
        });
      } catch (notifyError) {
        console.error('Failed to send delete-all-entries notification:', notifyError.message);
      }

      return {
        deletedCount: totalEntries,
        deletedSheets,
        totalEntries,
        totalSheets
      };
    } catch (error) {
      console.error('Error deleting all entries:', error);

      try {
        await NotificationService.createNotification({
          type: 'error',
          title: 'Database Cleanup Failed',
          message: `Failed to delete all sheet entries: ${error.message}`
        });
      } catch (notifyError) {
        console.error('Failed to send delete-all-entries-failed notification:', notifyError.message);
      }

      throw new Error('Failed to delete all entries');
    }
  }

  /**
   * Find matching product based on product name, optionally scoped to a
   * vendor first (higher-confidence match, avoids cross-vendor false
   * positives) before falling back to a global product-name match.
   * @param {string} productName - Product name to search for
   * @param {string} [oemVendor] - Vendor name to scope the match to first
   * @returns {Object|null} Matching product with vendor info
   */
  static async findMatchingProduct(productName, oemVendor = null) {
    if (!productName) return null;
    try {
      const base = () =>
        db('products')
          .leftJoin('vendors', 'products.vendor_id', 'vendors.id')
          .select('products.*', 'vendors.name as vendor_name');

      if (oemVendor) {
        const vendor =
          (await db('vendors').where('name', 'ilike', oemVendor).first()) ||
          (await db('vendors').where('name', 'ilike', `%${oemVendor}%`).first());

        if (vendor) {
          let product = await base()
            .where('products.vendor_id', vendor.id)
            .where('products.name', 'ilike', productName)
            .first();

          if (!product && productName.length >= 4) {
            product = await base()
              .where('products.vendor_id', vendor.id)
              .where('products.name', 'ilike', `%${productName}%`)
              .first();
          }

          if (product) return product;
        }
      }

      // Fallback: global product-name match (previous behavior)
      let product = await base().where('products.name', 'ilike', productName).first();

      if (!product && productName.length >= 4) {
        product = await base().where('products.name', 'ilike', `%${productName}%`).first();
      }

      return product;
    } catch (error) {
      console.error('Error finding matching product:', error);
      return null;
    }
  }

  /**
   * Get entries assigned to a specific team
   * @param {string} teamName - Team name (generation, distribution, transmission)
   * @param {Object} filters - Optional filters
   * @returns {Array} Array of entries for the team
   */
  static async getEntriesByTeam(teamName, filters = {}) {
    try {
      if (!teamName || !String(teamName).trim()) {
        throw new Error('Team name is required');
      }

      const team = await db('teams').whereRaw('LOWER(name) = LOWER(?)', [String(teamName).trim()]).first();
      if (!team) {
        throw new Error(`Team not found: ${teamName}`);
      }

      // Every team gets the full sheet on upload (see
      // SheetService.getTeamSheetData / SheetService.distributeToAllTeams),
      // tracked via team_sheets - assigned_team is a legacy column only ever
      // populated by the old manual per-team-copy distribution path, never
      // by the current upload flow, so it can't locate "this team's
      // entries" anymore.
      let query = db('team_sheets')
        .where('team_sheets.team_id', team.id)
        .join('sheet_entries', 'sheet_entries.sheet_id', 'team_sheets.sheet_id')
        .leftJoin('sheets', 'sheet_entries.sheet_id', 'sheets.id')
        .leftJoin('products', 'sheet_entries.product_id', 'products.id')
        .leftJoin('vendors', 'products.vendor_id', 'vendors.id')
        .select(
          'sheet_entries.*',
          'sheets.title as sheet_title',
          'sheets.month_year as sheet_month',
          'products.name as product_name_from_db',
          'vendors.name as vendor_name'
        );

      // Apply additional filters
      query = this.applyFilters(query, filters);

      const entries = await query.orderBy('sheet_entries.id', 'asc');

      console.log(`Retrieved ${entries.length} entries for team ${teamName}`);
      return entries;
    } catch (error) {
      console.error(`Error getting entries for team ${teamName}:`, error);
      throw new Error(`Failed to retrieve entries for team ${teamName}`);
    }
  }

  /**
   * Get statistics for all teams
   * @returns {Object} Team statistics with entry counts and progress
   */
  static async getAllTeamStats() {
    try {
      // Get all active teams from the teams table
      const teams = await db('teams')
        .where('is_active', true)
        .select('id', 'name');

      // Get user counts per team
      const userCounts = await db('users')
        .select('team_id')
        .count('* as count')
        .groupBy('team_id');

      const userCountMap = {};
      userCounts.forEach(row => {
        userCountMap[row.team_id] = parseInt(row.count, 10) || 0;
      });

      // Every team gets the full sheet on upload, tracked via team_sheets -
      // assigned_team is a legacy column the current upload flow never
      // populates, so total/completed entry counts must come from
      // team_sheets x sheet_entries instead, using each team's own latest
      // sheet_responses status where one has been recorded yet.
      const latestResponse = db('sheet_responses')
        .distinctOn(['team_sheet_id', 'original_entry_id'])
        .select('team_sheet_id', 'original_entry_id', 'current_status', 'deployed_in_ke')
        .orderBy('team_sheet_id', 'asc')
        .orderBy('original_entry_id', 'asc')
        .orderBy('updated_at', 'desc');

      // Only products actually deployed in KE are "in scope" for this team -
      // deployed_in_ke = 'No' entries have nothing to patch and shouldn't
      // count toward this team's total/completed/pending. Same Y/Yes-tolerant
      // fallback pattern as dashboard.js's KE_YES_CLAUSE (latest team
      // response, falling back to the sheet's imported default).
      const rows = await db('team_sheets')
        .join('sheet_entries', 'sheet_entries.sheet_id', 'team_sheets.sheet_id')
        .leftJoin(latestResponse.as('latest_response'), function () {
          this.on('latest_response.team_sheet_id', '=', 'team_sheets.id')
              .andOn('latest_response.original_entry_id', '=', 'sheet_entries.id');
        })
        .whereRaw(`
          LOWER(COALESCE(
            NULLIF(latest_response.deployed_in_ke, ''),
            NULLIF(sheet_entries.deployed_in_ke, ''),
            ''
          )) IN ('y', 'yes')
        `)
        .select('team_sheets.team_id')
        .count('* as total_entries')
        .sum({
          completed_entries: db.raw(`
            CASE WHEN LOWER(COALESCE(
              NULLIF(latest_response.current_status, ''),
              NULLIF(sheet_entries.current_status, ''),
              NULLIF(sheet_entries.status, ''),
              ''
            )) = 'completed' THEN 1 ELSE 0 END
          `)
        })
        .groupBy('team_sheets.team_id');

      const statsByTeamId = {};
      rows.forEach(row => { statsByTeamId[row.team_id] = row; });

      const teamStatsArray = teams.map(team => {
        const stat = statsByTeamId[team.id];
        const totalEntries = stat ? parseInt(stat.total_entries, 10) || 0 : 0;
        const completedEntries = stat ? parseInt(stat.completed_entries, 10) || 0 : 0;
        const pendingEntries = Math.max(totalEntries - completedEntries, 0);

        return {
          team_name: team.name,
          user_count: userCountMap[team.id] || 0,
          total_entries: totalEntries,
          completed_entries: completedEntries,
          pending_entries: pendingEntries,
          completion_percentage: totalEntries > 0
            ? Math.round((completedEntries / totalEntries) * 100)
            : 0
        };
      });

      console.log('Retrieved team statistics for all active teams');
      return teamStatsArray;
    } catch (error) {
      console.error('Error getting team statistics:', error);
      throw new Error('Failed to retrieve team statistics');
    }
  }

  /**
   * Get entries for admin monitoring across all teams
   * @param {Object} filters - Optional filters
   * @returns {Object} Entries grouped by team
   */
  static async getEntriesForAdminMonitoring(filters = {}) {
    try {
      const activeTeams = await db('teams')
        .where('is_active', true)
        .select('name');

      const teamData = {};

      for (const team of activeTeams) {
        const entries = await this.getEntriesByTeam(team.name, filters);
        teamData[team.name] = entries;
      }

      console.log('Retrieved entries for admin monitoring across all active teams');
      return teamData;
    } catch (error) {
      console.error('Error getting entries for admin monitoring:', error);
      throw new Error('Failed to retrieve entries for admin monitoring');
    }
  }

  /**
   * Apply filters to a query
   * @param {Object} query - Knex query object
   * @param {Object} filters - Filters to apply
   * @returns {Object} Modified query object
   */
  static applyFilters(query, filters = {}) {
    // Apply search filter
    if (filters.search) {
      query = query.where(function() {
        this.where('sheet_entries.product_name', 'ilike', `%${filters.search}%`)
            .orWhere('sheet_entries.oem_vendor', 'ilike', `%${filters.search}%`)
            .orWhere('sheet_entries.source', 'ilike', `%${filters.search}%`)
            .orWhere('sheet_entries.location', 'ilike', `%${filters.search}%`);
      });
    }

    // Apply status filter
    if (filters.status) {
      query = query.where('sheet_entries.status', filters.status);
    }

    // Apply vendor filter
    if (filters.vendor) {
      query = query.where('sheet_entries.oem_vendor', 'ilike', `%${filters.vendor}%`);
    }

    // Apply deployed_in_ke filter
    if (filters.deployed_in_ke) {
      query = query.where('sheet_entries.deployed_in_ke', filters.deployed_in_ke);
    }

    // Apply pagination
    if (filters.page && filters.limit) {
      const offset = (filters.page - 1) * filters.limit;
      query = query.offset(offset).limit(filters.limit);
    }

    // Apply sorting
    if (filters.sortBy) {
      const order = filters.sortOrder === 'desc' ? 'desc' : 'asc';
      query = query.orderBy(`sheet_entries.${filters.sortBy}`, order);
    }

    return query;
  }
}

module.exports = SheetEntryService;