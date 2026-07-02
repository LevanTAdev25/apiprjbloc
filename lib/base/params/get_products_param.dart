class GetProductParams {
  final int page;
  final int limit;
  final int? categoryId;

  GetProductParams({required this.page, required this.limit, this.categoryId});
}
