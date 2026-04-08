class Project {
  final String name;
  final String description;
  final List<String> features;
  final List<String> techUsed;
  final String? playStoreLink;
  final String imagePath;

  Project({
    required this.name,
    required this.description,
    required this.features,
    required this.techUsed,
    this.playStoreLink,
    required this.imagePath,
  });
}

final List<Project> projects = [
  Project(
    name: "FGV App",
    description: "Enterprise mobile application for managing attendance and grievances.",
    features: ["Attendance system", "SOS alerts", "Grievance system"],
    techUsed: ["Flutter", "REST API", "FCM"],
    playStoreLink: "https://play.google.com/store/apps/details?id=com.vanilatechmta.fgv",
    imagePath: "assets/projects/fgv.png",
  ),
  Project(
    name: "OSJ Global",
    description: "Scalable e-learning mobile application with video streaming.",
    features: ["Digital courses", "Video lectures", "Progress tracking"],
    techUsed: ["Flutter", "REST API", "Auth"],
    playStoreLink: "https://play.google.com/store/apps/details?id=com.grasp.osjglobal",
    imagePath: "assets/projects/osj.png",
  ),
  Project(
    name: "Food Delivery App",
    description: "Delivery partner application for tracking and managing orders.",
    features: ["Order management", "Real-time tracking", "Push notifications"],
    techUsed: ["Flutter", "REST API", "Firebase"],
    playStoreLink: "https://play.google.com/store/apps/details?id=com.vinsup.vinsuppartner",
    imagePath: "assets/projects/food.png",
  ),
];
