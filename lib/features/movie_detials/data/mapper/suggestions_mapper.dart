import 'package:injectable/injectable.dart';

import '../../../network/model/response/suggestion/suggestions_dm.dart';
import '../../domain/entity/suggestions.dart';

@injectable
class SuggestionsMapper {
  Suggestions toEntity(SuggestionsDm? suggestionsDm) {
    return Suggestions(
      suggestionId: suggestionsDm?.id ?? 0,
      image: suggestionsDm?.mediumCoverImage ?? '',
      rating: suggestionsDm?.rating ?? 0,
    );
  }

  List<Suggestions> toEntityList(List<SuggestionsDm>? suggestionsDm) {
    return suggestionsDm?.map((e) => toEntity(e)).toList() ?? [];
  }
}
