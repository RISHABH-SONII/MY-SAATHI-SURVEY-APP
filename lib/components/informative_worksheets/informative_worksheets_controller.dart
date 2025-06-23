import 'package:get/get.dart';
import 'package:research_app/routes/appPages.dart';

class InformativeWorksheetsController extends GetxController{
  final List<String> totalWorksheets = [
    "Addressing Avoidance",
    "Anger Management",
    "Battling Procastination",
    "Being Assertive",
    "Building Healthy Habits",
    "Building Resilience",
    "Building Social Support",
    "Planning for the Future",
    "Reducing Critical Shame",
    "Self Affirmation",
    "Short-term Goals",
    "Stress Management",
    "Time management",
    "Worry Time",
  ];
  final Map<String, String> worksheetRoutes = {
    "Addressing Avoidance": Routes.addressingAvoidance,
    "Anger Management": Routes.angerManagement,
    "Battling Procastination": Routes.battlingProcastination,
    "Being Assertive": Routes.beingAssertive,
    "Building Healthy Habits": Routes.buildingHealthyHabits,
    "Building Resilience": Routes.buildingResilience,
    "Building Social Support": Routes.buildingSocialSupport,
    "Planning for the Future": Routes.planningForTheFuture,
    "Reducing Critical Shame": Routes.reducingCriticalShameAndGuilt,
    "Self Affirmation": Routes.selfAffirmation,
    "Short-term Goals": Routes.shortTermGoals,
    "Stress Management": Routes.stressManagement,
    "Time management": Routes.timeManagement,
    "Worry Time": Routes.worryTime,
  };
}