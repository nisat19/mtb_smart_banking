import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/users/provider/user_view_model.dart';
import 'package:mtb_smart_banking/views/users/model/user_model.dart';
import 'package:tuple/tuple.dart';

class UserList extends ConsumerWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final data = ref.watch(userListProvider(const Tuple2('hello', 1)));
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).title, false),
            Expanded(
              child: data.when(
                  data: (data) {
                    List<UserModel> userList = data.map((e) => e).toList();
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        children: [
                          Expanded(
                              child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: userList.length,
                                  itemBuilder: (_, index) {
                                    return InkWell(
                                      onTap: () {},
                                      child: Card(
                                        color: Colors.blue,
                                        elevation: 4,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: ListTile(
                                          title: Text(
                                            userList.elementAt(index).firstName,
                                            style: textBody.copyWith(
                                                color: Colors.white),
                                          ),
                                          subtitle: Text(
                                            userList.elementAt(index).lastName,
                                            style: textBody.copyWith(
                                                color: Colors.white),
                                          ),
                                          trailing: CircleAvatar(
                                            backgroundImage: NetworkImage(
                                                userList[index].avatar),
                                          ),
                                        ),
                                      ),
                                    );
                                  }))
                        ],
                      ),
                    );
                  },
                  error: ((error, stackTrace) =>
                      Text(error.toString())), // SizedBox.shrink(),
                  loading: () => Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0))),
            ),
          ],
        ),
      ),
    );
  }
}
