part of 'newsapi_cubit_cubit.dart';

sealed class NewsapiCubitState extends Equatable {
  const NewsapiCubitState();

  @override
  List<Object> get props => [];
}

final class NewsapiCubitInitial extends NewsapiCubitState {}

final class NewsapiCubitloading extends NewsapiCubitState {}

final class NewsapiCubitsucces extends NewsapiCubitState {
  final List<Article> list;

  const NewsapiCubitsucces({required this.list});
}

final class NewsapiCubitfailure extends NewsapiCubitState {
  final String messageerror;

  const NewsapiCubitfailure({required this.messageerror});
}
