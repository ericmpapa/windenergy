import 'package:dotenv/dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:windenergy/features/data/repositories/authentication_repository_impl.dart';
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/data/services/supabase/supabase_service.dart';
import 'package:windenergy/features/domain/repositories/authentication_repository.dart';
import 'package:windenergy/features/ui/pages/signin/signin_page_view_model.dart';
import 'package:windenergy/features/ui/pages/signup/signup_page_view_model.dart';

final sl = GetIt.instance;
void initSl() async{
  final env = DotEnv()..load([".env"]);
  final supabaseUrl =  env["supabase_url"] ?? "";
  final supabaseKey = env["supabase_key"] ?? "";
  final supabase = await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseKey);
  sl.registerCachedFactory<SigninPageViewModel>(()=> SigninPageViewModel(repository: sl()));
  sl.registerCachedFactory<SignupPageViewModel>(()=> SignupPageViewModel(repository: sl()));
  sl.registerCachedFactory<AuthenticationRepository>(()=> AuthenticationRepositoryImpl(dbService: sl()));
  sl.registerCachedFactory<DbService>(()=> SupabaseService(supabaseClient: sl()));
  sl.registerCachedFactory<SupabaseClient>(()=> supabase.client);
}