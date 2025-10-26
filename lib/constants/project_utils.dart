class ProjectUtils {
  final String image;
  final String title;
  final String subtitle;
  final String? androidLink;
  final String? iosLink;
  final String? webLink;
  final String? liveLink;

  ProjectUtils({
    required this.image,
    required this.title,
    required this.subtitle,
    this.androidLink,
    this.iosLink,
    this.webLink,
    this.liveLink,
  });
}

List<ProjectUtils> hobbyProjectUtils = [
  ProjectUtils(
    image: 'assets/projects/1.png',
    title: 'Food Recipe App',
    subtitle:
        'This is an app to find the recipes of different delicious recipies.',
    liveLink: 'https://github.com/Maaz-Ahmad-dev/recipe_app',
  ),
  ProjectUtils(
    image: 'assets/projects/3.png',
    title: 'Expense Tracker App',
    subtitle:
        'This is a wonderful app that keeps a perfect track of your financial expense.',
    liveLink: 'https://github.com/Maaz-Ahmad-dev/expense_tracker',
  ),
  ProjectUtils(
    image: 'assets/projects/5.png',
    title: 'Weather App',
    subtitle:
        'This is a weather app which helps you keep in touch with current and forecasted weather.',
    liveLink: 'https://github.com/Maaz-Ahmad-dev/weather_app',
  ),
  ProjectUtils(
    image: 'assets/projects/4.png',
    title: 'Currrency Converter App',
    subtitle: 'This app easily balances the amount and weight of any currency.',
  ),
  ProjectUtils(
    image: 'assets/projects/2.png',
    title: 'To-Do App',
    subtitle:
        'This app reminds you of you daily tasks, So you won\'t forget anything.',
    liveLink: 'https://github.com/Maaz-Ahmad-dev/Dep_Task_One',
  ),
];
