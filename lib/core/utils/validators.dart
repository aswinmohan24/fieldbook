String? validateShopName(String? name) =>
    name == null || name.trim().isEmpty ? 'Enter a shop name' : null;
