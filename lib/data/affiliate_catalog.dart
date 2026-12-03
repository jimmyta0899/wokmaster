/// 带货 SKU（INBOX v63 改 6）。
///
/// 重要：这里只放商品名与搜索词，不放伪造的 Amazon 商品 ID / 联盟标签。
/// Amazon Associates 的移动应用申请通过后，再统一把 [kAmazonAssociateTag]
/// 填上并把 [AffiliateProduct.url] 换成 Creators API / PA API 返回的链接。
/// 现在点击会在系统浏览器新标签打开 Amazon 搜索页（不用 App 内 WebView，
/// 符合 Amazon 的归因政策）。
const String kAmazonAssociateTag = '';

class AffiliateProduct {
  final String name;
  final String why;
  final String searchQuery;

  const AffiliateProduct({
    required this.name,
    required this.why,
    required this.searchQuery,
  });

  String get url {
    final base = 'https://www.amazon.com/s?k=${Uri.encodeQueryComponent(searchQuery)}';
    if (kAmazonAssociateTag.isEmpty) return base;
    return '$base&tag=${Uri.encodeQueryComponent(kAmazonAssociateTag)}';
  }
}

const List<AffiliateProduct> kAffiliateProducts = [
  AffiliateProduct(
    name: 'HexClad 12" Hybrid Wok',
    why: 'Heats evenly on gas and electric — the closest thing to wok hei at home.',
    searchQuery: 'HexClad 12 inch hybrid wok',
  ),
  AffiliateProduct(
    name: 'Lee Kum Kee Oyster Sauce, 18 oz (2-pack)',
    why: 'The oyster sauce behind most Cantonese stir-fries and braises.',
    searchQuery: 'Lee Kum Kee oyster sauce 18 oz 2 pack',
  ),
  AffiliateProduct(
    name: 'Instant Pot Pro 6 qt',
    why: 'For red-braise and congee when you do not want to watch the stove.',
    searchQuery: 'Instant Pot Pro 6 quart',
  ),
  AffiliateProduct(
    name: 'Ninja PossibleCooker PRO',
    why: 'Slow-cook, steam and sear in one pot for clay-pot-style dishes.',
    searchQuery: 'Ninja PossibleCooker PRO',
  ),
];
