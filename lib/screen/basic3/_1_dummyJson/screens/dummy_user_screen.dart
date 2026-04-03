
import 'package:flutter/material.dart';
import '../models/dummy_user.dart';
import '../services/dummy_user_service.dart';

//StatefulWidget을 상속받음
//.key 상속 주소
class DummyUserScreen extends StatefulWidget {
  const DummyUserScreen({super.key});
  //재정의
  @override
  //createState로 _DummyUserScreenState라는 작업 구역을 생성
  //_: private과 같은 역할: 외부 파일에서 수정 못하게 막아줌
  State<DummyUserScreen> createState() => _DummyUserScreenState();
}
//여기까지 레이어단(수정 불가)


//여기부터 기능단(수정 가능)
class _DummyUserScreenState extends State<DummyUserScreen> {
  //Future: 당장은 데이터가 없지만, 이후 데이터(<List<DummyUser>)가 도착할 거거니 그걸 담을 상자를 준비해둔 것(변수인가요?)
  //_usersFuture: 미래에 올 데이터를 담을 변수이름 뒤에 Future를 붙이는 관습이 있음(아직 빈 상자인 변수)
  // 지연 초기화 명령(지금 변수 비어있는데 나중에 꼭 넣을거니깐 에러내지말아줘)
  late Future<List<DummyUser>> _usersFuture;

  int _currentPage = 0; //현재 페이지를 알려주는 변수
  static const int _limit = 10; //한번에 보여줄 데이터의 수(바뀌면 안됨)

  //initState: 자바 클래스에서 생성자 같은 역할
  //가장 먼저 실행하는 중요한 역할, 관습적으로 가장 위쪽에 작성해둠(클래스 초기화 역할)
  @override
  void initState() {
    //이때 부모 클래스가 초기화를 해줌
    super.initState();
    //화면이 켜지자마자 데이터를 불러오는 역할, 아래에 만들어둔 함수
    _loadUsers();
  }

  //얘도 중요함
  void _loadUsers() {
    //setState 데이터 변경 시 화면을 다시 그려주는 함수
    setState(() {
      _usersFuture = DummyUserService.fetchUsers(
        limit: _limit,
        skip: _currentPage * _limit,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DummyJSON 사용자 목록'),
        actions: [

          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: _currentPage > 0
                ? () {
              setState(() => _currentPage--);
              _loadUsers();
            }
                : null,
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                '${_currentPage + 1} 페이지',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
          // 다음 페이지
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {
              setState(() => _currentPage++);
              _loadUsers();
            },
          ),
        ],
      ),
      body: FutureBuilder<List<DummyUser>>(
        future: _usersFuture,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text('오류: ${snapshot.error}',
                      textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _loadUsers,
                    child: const Text('다시 시도'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('사용자가 없습니다.'));
          }

          final users = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: users.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(user.image),
                  onBackgroundImageError: (_, __) {},
                  backgroundColor: Colors.grey.shade200,
                ),

                title: Text(
                  user.fullName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                subtitle: Text(
                  user.email,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),

                trailing: Chip(
                  label: Text('#${user.id}'),
                  backgroundColor: Colors.green.shade50,
                  labelStyle: const TextStyle(fontSize: 11),
                ),
              );
            },
          );
        },
      ),
    );
  }
}