import 'package:navigator/providers/hash_tag_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AllProviders {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (context) => HashTagProvider()),
  ];
}
