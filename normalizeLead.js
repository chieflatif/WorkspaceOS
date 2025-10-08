function normalizeLead(input) {
  const result = { ...input };
  
  // Map email variants to 'email'
  const emailFields = ['Email', 'EMAIL', 'email_address'];
  for (const field of emailFields) {
    if (result[field]) {
      result.email = result[field];
      delete result[field];
    }
  }
  
  // Split name or full_name into first_name, last_name
  if (result.name && !result.first_name && !result.last_name) {
    const nameParts = result.name.trim().split(/\s+/);
    result.first_name = nameParts[0] || '';
    result.last_name = nameParts.slice(1).join(' ') || '';
    delete result.name;
  }
  
  if (result.full_name && !result.first_name && !result.last_name) {
    const nameParts = result.full_name.trim().split(/\s+/);
    result.first_name = nameParts[0] || '';
    result.last_name = nameParts.slice(1).join(' ') || '';
    delete result.full_name;
  }
  
  // Coerce booleans
  for (const [key, value] of Object.entries(result)) {
    if (typeof value === 'string') {
      const lowerValue = value.toLowerCase();
      if (['yes', 'true', '1'].includes(lowerValue)) {
        result[key] = true;
      } else if (['no', 'false', '0'].includes(lowerValue)) {
        result[key] = false;
      }
    } else if (typeof value === 'number' && (value === 1 || value === 0)) {
      result[key] = Boolean(value);
    }
  }
  
  // Detect international phones
  const phoneFields = ['phone', 'phone_number', 'mobile', 'telephone'];
  for (const field of phoneFields) {
    if (result[field]) {
      const phone = String(result[field]).replace(/\s+/g, '');
      result.is_international = !phone.startsWith('+1') && phone.startsWith('+');
      break;
    }
  }
  
  return result;
}


