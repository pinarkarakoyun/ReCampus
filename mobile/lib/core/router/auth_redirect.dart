import 'app_routes.dart';

/// Bir adrese gidilmeden önce çağrılır.
///
/// `null` dönerse kullanıcı istediği sayfaya gider; bir adres dönerse
/// oraya yönlendirilir.
///
/// Kurallar:
/// - Giriş yapmamış kullanıcı yalnızca login, register ve verifyEmail
///   ekranlarını açabilir.
/// - Giriş yapmış kullanıcının login/register ekranında işi yoktur.
/// - `/admin` ekranını yalnızca yönetici açabilir (FR-32, NFR-03).
String? authRedirect({
  required bool isLoggedIn,
  required bool isAdmin,
  required String location,
}) {
  const guestRoutes = {
    AppRoutes.login,
    AppRoutes.register,
    AppRoutes.verifyEmail,
  };

  if (!isLoggedIn) {
    return guestRoutes.contains(location) ? null : AppRoutes.login;
  }
  if (location == AppRoutes.login || location == AppRoutes.register) {
    return AppRoutes.home;
  }
  if (location == AppRoutes.admin && !isAdmin) return AppRoutes.home;
  return null;
}
