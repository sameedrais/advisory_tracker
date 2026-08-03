const CustomAdvisoryService = require('../services/CustomAdvisoryService');
const path = require('path');
const fs = require('fs');

exports.getAllAdvisories = async (req, res) => {
  try {
    const advisories = await CustomAdvisoryService.getAllAdvisories();
    res.json(advisories);
  } catch (error) {
    console.error('Error fetching custom advisories:', error);
    res.status(500).json({ error: 'Failed to fetch custom advisories' });
  }
};

exports.getSingleAdvisory = async (req, res) => {
  try {
    const { id } = req.params;
    const advisory = await CustomAdvisoryService.getAdvisoryById(id);
    if (!advisory) {
      return res.status(404).json({ error: 'Advisory not found' });
    }
    res.json(advisory);
  } catch (error) {
    console.error('Error fetching custom advisory:', error);
    res.status(500).json({ error: 'Failed to fetch custom advisory' });
  }
};

exports.createAdvisory = async (req, res) => {
  try {
    const { title, exec_summary, url, affected_products } = req.body;
    
    if (!title || !exec_summary) {
      return res.status(400).json({ error: 'Title and Executive Summary are required.' });
    }

    const file_path = req.file ? req.file.path : null;

    const advisoryData = {
      title,
      exec_summary,
      url: url || null,
      affected_products: affected_products || null,
      file_path: file_path ? path.relative(path.join(__dirname, '../../'), file_path) : null
    };

    const newAdvisory = await CustomAdvisoryService.createAdvisory(advisoryData);
    res.status(201).json(newAdvisory);
  } catch (error) {
    console.error('Error creating custom advisory:', error);
    res.status(500).json({ error: 'Failed to create custom advisory' });
  }
};

exports.updateAdvisory = async (req, res) => {
  try {
    const { id } = req.params;
    const { title, exec_summary, url, affected_products } = req.body;
    
    if (!title || !exec_summary) {
      return res.status(400).json({ error: 'Title and Executive Summary are required.' });
    }

    const existingAdvisory = await CustomAdvisoryService.getAdvisoryById(id);
    if (!existingAdvisory) {
      return res.status(404).json({ error: 'Advisory not found' });
    }

    const advisoryData = {
      title,
      exec_summary,
      url: url || null,
      affected_products: affected_products || null
    };

    if (req.file) {
      // Remove old file if it exists
      if (existingAdvisory.file_path) {
        const absoluteOldPath = path.resolve(__dirname, '../../', existingAdvisory.file_path);
        if (fs.existsSync(absoluteOldPath)) {
          fs.unlinkSync(absoluteOldPath);
        }
      }
      advisoryData.file_path = path.relative(path.join(__dirname, '../../'), req.file.path);
    }

    const updatedAdvisory = await CustomAdvisoryService.updateAdvisory(id, advisoryData);
    res.json(updatedAdvisory);
  } catch (error) {
    console.error('Error updating custom advisory:', error);
    res.status(500).json({ error: 'Failed to update custom advisory' });
  }
};

exports.trackView = async (req, res) => {
  try {
    const { id } = req.params;
    const advisory = await CustomAdvisoryService.incrementViewCount(id);
    if (!advisory) {
      return res.status(404).json({ error: 'Advisory not found' });
    }
    res.json({ success: true, view_count: advisory.view_count });
  } catch (error) {
    console.error('Error tracking view:', error);
    res.status(500).json({ error: 'Failed to track view' });
  }
};

exports.trackDownloadAndRedirect = async (req, res) => {
  try {
    const { id } = req.params;
    const advisory = await CustomAdvisoryService.getAdvisoryById(id);

    if (!advisory) {
      return res.status(404).json({ error: 'Advisory not found' });
    }

    // Only count it as a download/click when there is actually something to
    // serve - previously this incremented unconditionally, so advisories
    // with neither a file nor a url still racked up download_count on every
    // (no-op) click.
    if (advisory.file_path) {
      const absolutePath = path.resolve(__dirname, '../../', advisory.file_path);
      if (!fs.existsSync(absolutePath)) {
        return res.status(404).json({ error: 'File not found on server' });
      }
      await CustomAdvisoryService.incrementDownloadCount(id);
      // Stored filenames are "<timestamp>_<sanitized original name>"; strip
      // the timestamp prefix so the browser's save dialog shows a clean name.
      const downloadName = path.basename(absolutePath).replace(/^\d+_/, '');
      return res.download(absolutePath, downloadName);
    } else if (advisory.url) {
      await CustomAdvisoryService.incrementDownloadCount(id);
      return res.redirect(advisory.url);
    } else {
      return res.json({ message: 'No file or url associated with this advisory', advisory });
    }

  } catch (error) {
    console.error('Error tracking download:', error);
    res.status(500).json({ error: 'Failed to track download' });
  }
};

exports.deleteAdvisory = async (req, res) => {
  try {
    const { id } = req.params;
    const advisory = await CustomAdvisoryService.getAdvisoryById(id);
    
    if (!advisory) {
      return res.status(404).json({ error: 'Advisory not found' });
    }

    if (advisory.file_path) {
      const absolutePath = path.resolve(__dirname, '../../', advisory.file_path);
      if (fs.existsSync(absolutePath)) {
        fs.unlinkSync(absolutePath);
      }
    }

    await CustomAdvisoryService.deleteAdvisory(id);
    res.json({ message: 'Advisory deleted successfully' });
  } catch (error) {
    console.error('Error deleting advisory:', error);
    res.status(500).json({ error: 'Failed to delete advisory' });
  }
};
