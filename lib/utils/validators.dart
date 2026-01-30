/// Allowed countries for employee validation.
const List<String> allowedCountries = ['India', 'United States', 'other'];

bool isValidCountry(String? value) =>
    value != null && allowedCountries.contains(value);

bool isPositiveSalary(num? value) => value != null && value > 0;
