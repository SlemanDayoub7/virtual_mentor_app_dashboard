class PaginatedResponse<T> {
  final int count;
  final bool hasNext;
  final bool hasPrevious;
  final int limit;
  final int offset;
  final List<T> results;

  const PaginatedResponse({
    required this.count,
    required this.hasNext,
    required this.hasPrevious,
    required this.limit,
    required this.offset,
    required this.results,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse(
      count: json['count'] as int,
      hasNext: json['has_next'] as bool,
      hasPrevious: json['has_previous'] as bool,
      limit: json['limit'] as int,
      offset: json['offset'] as int,
      results: (json['results'] as List<dynamic>)
          .map((e) => fromJsonT(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
