/// Uygulamadaki tüm adresler. Ekranlarda elle '/...' yazmak yerine bunlar
/// kullanılır; adres değişirse tek yerden değişir.
abstract final class AppRoutes {
  // Giriş yapmadan açılabilen ekranlar
  static const login = '/login';
  static const register = '/register';
  static const verifyEmail = '/verify-email';

  // Alt menüdeki sekmeler
  static const home = '/home';
  static const search = '/search';
  static const messages = '/messages';
  static const profile = '/profile';

  // Sekme içinde açılanlar (alt menü görünür)
  static const photoSearch = '/search/photo';
  static const editProfile = '/profile/edit';
  static const myListings = '/profile/listings';
  static const exchangeOffers = '/profile/offers';

  // Tam ekran açılanlar (alt menü görünmez)
  static const filters = '/search/filters';
  static const admin = '/admin';
  static const notifications = '/notifications';
  static const createListing = '/listings/new';
  static String listing(String id) => '/listings/$id';
  static String editListing(String id) => '/listings/$id/edit';
  static String offerExchange(String id) => '/listings/$id/offer';
  static String chat(String id) => '/chats/$id';
}
