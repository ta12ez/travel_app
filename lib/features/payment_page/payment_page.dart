import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/payment_page/component/error_page.dart';
import 'package:travel_app/features/payment_page/component/success_page.dart';
import 'package:travel_app/features/payment_page/controller/payment_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
class PaymentPage extends StatelessWidget {
  final String urlPay;
  const PaymentPage({super.key,required this.urlPay});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
  create: (context) => PaymentBloc(),

  child: Builder(
    builder: (context) {
      PaymentBloc bloc = BlocProvider.of<PaymentBloc>(context);
      WebViewController controller = WebViewController(
      )..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (url) {
              debugPrint("Started: $url");
            },
            onPageFinished: (url) {
              debugPrint("Finished: $url");
            },
            onNavigationRequest: (request) async{
              Uri uri = Uri.parse(request.url);

              if (uri.path == '/payment-success' &&
                  uri.queryParameters.containsKey('session_id')) {
                final sessionId = uri.queryParameters['session_id']!;
                debugPrint("Session ID: $sessionId");
                final result =await  Navigator.push(context, MaterialPageRoute(builder: (context)=>SuccessPaymentScreen( sessionId: sessionId,)));
                print(result);
                print("ممممممممممممممممممممممممممممممممممممممممممممممممممممممممم");
                Navigator.pop(context,result);
              //  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>));

              //  bloc.add(ValidatePaymentEvent(sessionId: sessionId));
                return NavigationDecision.prevent;

              }
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ErorrPaymentScreen()));

              return NavigationDecision.prevent;
            },
          ),
        )
        ..loadRequest(Uri.parse(urlPay));

      return Scaffold(
              body:BlocConsumer<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if(state is ValidatePaymentSuccess){
        }else if(state is ValidatePaymentError){
        }

      },
      builder: (context, state) {

        return WebViewWidget(controller:controller,);
      },
      ) ,
        );
    }
  ),
),
    );
  }
}
