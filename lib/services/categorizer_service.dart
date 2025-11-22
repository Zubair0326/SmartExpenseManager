class CategorizerService {
// simple keyword to category map
static final Map<String, String> _keywordMap = {
'zomato': 'Food',
'swiggy': 'Food',
'restaurant': 'Food',
'uber': 'Transport',
'ola': 'Transport',
'petrol': 'Transport',
'medicine': 'Health',
'clinic': 'Health',
'grocery': 'Groceries',
'supermarket': 'Groceries',
'rent': 'Rent',
'netflix': 'Entertainment',
'movie': 'Entertainment',
'flight': 'Travel',
'hotel': 'Travel',
};


static String autoCategorize(String note, double amount) {
final lower = note.toLowerCase();
for (final entry in _keywordMap.entries) {
if (lower.contains(entry.key)) return entry.value;
}
// fallback based on amount heuristics (optional)
if (amount > 5000) return 'Bills';
return 'Others';
}
}