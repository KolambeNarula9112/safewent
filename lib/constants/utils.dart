import '../api/api_calls.dart';
import '../api/api_urls.dart';
import '../models/store/cart_model.dart';

Future<CartModel> getCart() async{
  APICalls apiCalls = APICalls(path: cartURL, body: {});
  try{
    Map<String,dynamic>? response = await apiCalls.getData();
    // print('get cart response: $response');
    print("cartmodel :$response");
    return CartModel.fromJSON(json: response!);
    
  }catch(e){
    
    print('Exception while calling GET CART API');
    return CartModel.fromJSON(json: {});
  }
}