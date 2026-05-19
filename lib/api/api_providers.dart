import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/api/dio_provider.dart';
import 'package:xframe_mobile/api/priceframe_client.dart';
import 'package:xframe_mobile/api/xframe_agent_client.dart';

part 'api_providers.g.dart';

@Riverpod(keepAlive: true)
PriceframeClient priceframeAuthlessClient(PriceframeAuthlessClientRef ref) {
  return PriceframeClient(ref.watch(priceframeAuthlessDioProvider));
}

@Riverpod(keepAlive: true)
PriceframeClient priceframeClient(PriceframeClientRef ref) {
  return PriceframeClient(ref.watch(priceframeDioProvider));
}

@Riverpod(keepAlive: true)
XframeAgentClient xframeAgentClient(XframeAgentClientRef ref) {
  return XframeAgentClient(ref.watch(xframeAgentDioProvider));
}
