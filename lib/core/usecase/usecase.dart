//This file is used to define the use cases used in the Domain layer

abstract class UseCase<Type,Params> {
  
  Future<Type> call({Params params});
}