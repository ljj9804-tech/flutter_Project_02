
class DummyUser {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String image;
  /* final: 한번 정해진 데이터는 바뀌지 않게 고정(불변성)
  * String image: 이미지가 저장된 인터넷 주소(url)문자열*/

  //생성자
  DummyUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
  });
  /*{}중괄호는 이름 있는 매개변수
  * required: 데이터 값 필수*/

  //생성자+자동 분류기: 데이터 가공
  //데이터 가공까지 할 수 있는 생성자(커스텀마이징 가능한 객체 붕어빵 틀, 근데 검토까지 해줌)
  factory DummyUser.fromJson(Map<String, dynamic> json) {
    //(Map<String, dynamic> json): 서버로부터 받은 데이터 박스(정리 안됨)
    return DummyUser(
      //as: 어떤 타입으로 취급할 것인지 지정(형 변환): 타입을 지정하여 오류를 방지하는 안전장치
      id:        json['id'] as int,
      firstName: json['firstName'] as String,
      lastName:  json['lastName'] as String,
      email:     json['email'] as String,
      image:     json['image'] as String,
    );
  }
  //정리한 데이터 박스를 "DummyUser" 라는 새로운 박스(인스턴스)에 옮겨담음(return해옴)

  //firstName + lastName = fullName
  String get fullName => '$firstName $lastName';
}