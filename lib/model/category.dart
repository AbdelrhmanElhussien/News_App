import 'package:flutter/cupertino.dart';
import 'package:newsapp/app_Utils/app_assets.dart';
import 'package:newsapp/l10n/app_localizations.dart';

class category {
  String id;
  String image;
  String tilte;

  category({required this.id, required this.image, required this.tilte});
  /*
  *       technology*/
  static List<category> getCategoriesList(bool isDark ,BuildContext context) {
    return [
      category(
        id: 'general',
        image: isDark
            ? app_assets.general_darkImgLighte
            : app_assets.generalImgLighte,
        tilte: AppLocalizations.of(context)!.general,
      ),
      category(
        id: 'business',
        image: isDark
            ? app_assets.busniess_darkImgLighte
            : app_assets.busniessImgLighte,
        tilte: AppLocalizations.of(context)!.business,
      ),
      category(
        id: 'sports',
        image: isDark
            ? app_assets.sport_darkImgLighte
            : app_assets.SportImgLighte ,
        tilte: AppLocalizations.of(context)!.sports,
      ),
      category(
        id: 'health',
        image: isDark
            ? app_assets.helth_darkImgLighte
            : app_assets.heltheImgLighte ,
        tilte: AppLocalizations.of(context)!.health,
      ),
      category(
        id: 'entertainment',
        image: isDark
            ? app_assets.entertainment_darkImgLighte
            : app_assets.entertainmentImgLighte ,
        tilte: AppLocalizations.of(context)!.entertainment,
      ),
      category(
        id: 'technology',
        image: isDark
            ? app_assets.technology_darkImgLighte
            : app_assets.technologyImgLighte ,
        tilte: AppLocalizations.of(context)!.technology,
      ),
      category(
        id: 'science',
        image: isDark
            ? app_assets.science_darkImgLighte
            : app_assets.scienceImgLighte ,
        tilte: AppLocalizations.of(context)!.science,
      ),

    ];
  }
}
