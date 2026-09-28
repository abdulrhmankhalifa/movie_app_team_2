import 'package:injectable/injectable.dart';

import '../../../network/model/response/suggestion/suggestions_dm.dart';
import '../../domain/entity/suggestions.dart';

@injectable
class SuggestionsMapper {
  SuggestionsEntity toEntity(SuggestionsDm? suggestionsDm) {
    return SuggestionsEntity(
      suggestionId: suggestionsDm?.id ?? 0,
      image: suggestionsDm?.mediumCoverImage ?? '',
      rating: suggestionsDm?.rating ?? 0,
    );
  }

  List<SuggestionsEntity> toEntityList(List<SuggestionsDm>? suggestionsDm) {
    return suggestionsDm?.map((e) => toEntity(e)).toList() ?? [];
  }
}
