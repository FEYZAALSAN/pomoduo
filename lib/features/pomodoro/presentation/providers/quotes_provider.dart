import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/quotes_service.dart';
import '../../../../core/models/quote.dart';

part 'quotes_provider.g.dart';

@riverpod
Future<Quote> dailyQuote(DailyQuoteRef ref) async {
  await QuotesService.initialize();
  return QuotesService.getDailyQuote();
}

@riverpod
Quote successQuote(SuccessQuoteRef ref) {
  return QuotesService.getSuccessQuote();
}

@riverpod
Quote encouragementQuote(EncouragementQuoteRef ref) {
  return QuotesService.getEncouragementQuote();
}







