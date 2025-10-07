
import 'package:flutter/material.dart';

import 'common/my_text_theme.dart';
import 'utils/constant.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return    Column(
      children: [

        Image.asset(Constant.noDataFoundImage ,
        ),
        Text('No Data Found...' ,
          style: MyTextTheme.largeBCB,),
      ],
    );
  }
}
