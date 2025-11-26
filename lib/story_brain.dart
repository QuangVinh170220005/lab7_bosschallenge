import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
      storyTitle: 'Bạn lạc vào khu rừng tối và gặp một người đàn ông bí ẩn đứng bên đường.',
      choice1: 'Tiếp cận ông ấy.',
      choice2: 'Bỏ đi thật nhanh.',
    ),
    Story(
      storyTitle: 'Ông ấy hỏi: "Bạn có muốn nghe một bí mật không?"',
      choice1: 'Có, tôi muốn nghe.',
      choice2: 'Không, tôi sợ rồi.',
    ),
    Story(
      storyTitle: 'Bạn chạy đi, nhưng đột nhiên nghe tiếng bước chân đuổi theo...',
      choice1: 'Quay lại xem thử.',
      choice2: 'Chạy nhanh hơn nữa!',
    ),
    Story(
      storyTitle: 'Ông ấy chỉ muốn đưa bạn chiếc bản đồ dẫn đến kho báu!',
      choice1: 'Chơi lại từ đầu?',
      choice2: '',
    ),
    Story(
      storyTitle: 'Bạn từ chối. Ông ấy biến mất vào không khí...',
      choice1: 'Chơi lại từ đầu?',
      choice2: '',
    ),
    Story(
      storyTitle: 'Bạn chạy quá nhanh và té xuống hố… kết thúc!',
      choice1: 'Chơi lại từ đầu?',
      choice2: '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  // Điều hướng story dựa trên lựa chọn
  void nextStory(int choiceNumber) {
    if (_storyNumber == 0) {
      _storyNumber = (choiceNumber == 1) ? 1 : 2;
    } else if (_storyNumber == 1) {
      _storyNumber = (choiceNumber == 1) ? 3 : 4;
    } else if (_storyNumber == 2) {
      _storyNumber = (choiceNumber == 1) ? 1 : 5;
    } else {
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    return !(_storyNumber == 3 || _storyNumber == 4 || _storyNumber == 5);
  }
}
