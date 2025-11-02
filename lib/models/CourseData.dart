
class CourseItem {
  final String id;
  final String title;
  CourseItem(this.id, this.title);

}

class CourseData {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<CourseItem> lessons;

  CourseData({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.lessons,
  });

  Lesson? nextLesson(Lesson current) {
    final lessonList = lessons.whereType<Lesson>().toList();
    final index = lessonList.indexWhere((l) => l.id == current.id);
    if (index != -1 && index < lessonList.length - 1) {
      return lessonList[index + 1];
    }
    return null;
  }
}

class Lesson extends CourseItem {
  final String id;
  final String title;
  final String? lesson_video;

  Lesson({
    required this.id,
    required this.title,
    this.lesson_video,
  }) :super(id, title);
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int answer_index;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.answer_index,
  });
}

class Quiz extends CourseItem {
  final String id;
  final String title;
  final List<QuizQuestion> quiz;

  Quiz({
    required this.title,
    required this.id,
    required this.quiz,
  }) :super(id, title);
}

// Example course with quizzes filled in
final solarSystemCourse = CourseData(
  id: "solar_system_course",
  title: "Solar System",
  description:
      "The solar system is made up of the Sun and everything that orbits around it...",
  imageUrl: "assets/images/solar-system.png",
  lessons: [
    Lesson(
      id: "lesson_1",
      title: "What Is the Solar System",
      lesson_video: "https://youtu.be/57go7yzxjds?si=89BYmL8cS1BrJOeV",
    ),
    Quiz(
      id: "quiz_1",
      title: "Solar System Quiz",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "What is in a solar system?",
          options: ["A big library", "A star with planets going around it", "A playground", "A rainbow"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q2",
          question: "Which thing is not usually part of our solar system?",
          options: ["Planets", "Comets", "Dwarf galaxies", "Meteoroids"],
          answer_index: 2,
        ),
        QuizQuestion(
          id: "q3",
          question: "The Sun is a kind of star called a:",
          options: ["Red dwarf", "Yellow dwarf", "White dwarf", "Black hole"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "Gravity helps planets:",
          options: ["Fly to the Moon", "Stay in orbit around the Sun", "Walk on the Sun", "Grow trees"],
          answer_index: 1,
        ),
      ],
    ),
    Lesson(
      id: "lesson_2",
      title: "Meet The Planets",
      lesson_video: "https://youtu.be/ya6Ko9bF5v8?si=hPgrn1sJGS3fqqlB",
    ),
    Quiz(
      title: "Planets Quiz",
      id: "quiz_2",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "How many planets go around the Sun (not counting tiny ones)?",
          options: ["7", "8", "9", "10"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q2",
          question: "Which planet has rings you can see from far away?",
          options: ["Mars", "Saturn", "Venus", "Mercury"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "Which planet is closest to the Sun?",
          options: ["Venus", "Earth", "Mercury", "Mars"],
          answer_index: 2,
        ),
        QuizQuestion(
          id: "q4",
          question: "Which planet is the biggest rocky planet?",
          options: ["Earth", "Venus", "Mars", "Mercury"],
          answer_index: 0,
        ),
      ],
    ),
    Lesson(
      id: "lesson_3",
      title: "Earth-Our Special Planet",
      lesson_video: "https://youtu.be/uAwTWAC0vt0?si=udk8GvvHaqnugX2-",
    ),
    Quiz(
      title: "About Earth Quiz",
      id: "quiz_3",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "What makes Earth special among the planets?",
          options: ["It has oceans with water", "It is a big ice ball", "It never spins", "It has no air"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q2",
          question: "What is the main gas in Earth’s air?",
          options: ["Oxygen", "Nitrogen", "Carbon", "Hydrogen"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "Why does Earth look blue from space?",
          options: ["It’s full of water", "It is very big", "It has blue paint", "It has no land"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q4",
          question: "Day and night happen because Earth:",
          options: ["Spins and tilts", "Changes color", "Moves very fast around the Sun", "Plays music"],
          answer_index: 0,
        ),
      ],
    ),
    Lesson(
      id: "lesson_4",
      title: "The Moon and Its Phases",
      lesson_video: "https://youtu.be/B-b4XvuQo1Y?si=66sFSZ0Dy_pX85Bj",
    ),
    Quiz(
      title: "About Moon Quiz",
      id: "quiz_4",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "The Moon looks different because of:",
          options: ["Its color", "Where the Sun lights it", "The Moon’s size", "The wind"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q2",
          question: "When the Moon is between the Sun and us and we see it fully lit, what is it?",
          options: ["New Moon", "Full Moon", "Half Moon", "Crescent Moon"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "A what happens when Earth blocks the Sun and makes a shadow on the Moon?",
          options: ["Solar eclipse", "Lunar eclipse", "Moon eclipse", "Sun eclipse"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "The Moon’s surface is covered with:",
          options: ["Water", "Sand", "Dust and rocks (regolith)", "Thick air"],
          answer_index: 2,
        ),
      ],
    ),
    Lesson(
      id: "lesson_5",
      title: "Stars",
      lesson_video: "https://youtu.be/PeNuj2GH8xg?si=gFH5YqDpG-Pa6WAL",
    ),
    Quiz(
      title: "About Stars Quiz",
      id: "quiz_5",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "A star’s color tells us about its:",
          options: ["Size", "Temperature", "Age", "Distance"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q2",
          question: "Our Sun is a:",
          options: ["Red giant", "Yellow dwarf", "White dwarf", "Neutron star"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "A light-year tells us about:",
          options: ["Time", "Distance", "Brightness", "Size"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "A tool to learn about stars’ colors is a:",
          options: ["Microscope", "Spectroscope", "Thermometer", "Ruler"],
          answer_index: 1,
        ),
      ],
    ),
    Lesson(
      id: "lesson_6",
      title: "Comets, Meteors, and Asteroids",
      lesson_video: "https://youtu.be/UHK-fbdbwF8?si=IvgczWZyV4hR2JnX",
    ),
    Quiz(
      title: "Comets, Meteors, and Asteroids Quiz",
      id: "quiz_6",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "An asteroid is mainly made of:",
          options: ["Gas", "Ice", "Rock and metal", "Water"],
          answer_index: 2,
        ),
        QuizQuestion(
          id: "q2",
          question: "A meteoroid becomes a meteor when it:",
          options: ["Enters a planet’s atmosphere and burns up", "Leaves the atmosphere", "Orbits the Sun", "Forms a comet"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q3",
          question: "A comet is best described as:",
          options: ["A rocky body with a tail", "A small planet", "A moon", "A star"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q4",
          question: "Which is usually the smallest?",
          options: ["Comet", "Meteor", "Asteroid", "Dwarf planet"],
          answer_index: 1,
        ),
      ],
    ),
    Lesson(
      id: "lesson_7",
      title: "Space Travel and Astronauts",
      lesson_video: "https://youtu.be/jhD8GFwy734?si=cJ0pOhcVoQh3xOVJ",
    ),
    Quiz(
      title: "Space Travel and Astronauts Quiz",
      id: "quiz_7",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "A spacesuit helps astronauts by:",
          options: ["Keeping them warm or cool and giving air", "Looking cool", "Jumping high", "Making music"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q2",
          question: "Which organization helps humans go to space?",
          options: ["NASA", "ESA", "JAXA", "All of the above"],
          answer_index: 3,
        ),
        QuizQuestion(
          id: "q3",
          question: "A common challenge in space is:",
          options: ["Too much gravity", "Microgravity effects on the body", "Very loud sound", "Bright sunlight all the time"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "A space shuttle is:",
          options: ["A one-time rocket", "A reusable spacecraft for people and cargo", "A space statue", "A satellite"],
          answer_index: 1,
        ),
      ],
    ),
    Lesson(
      id: "lesson_8",
      title: "Telescope and Space Tools",
      lesson_video: "https://youtu.be/hjbnnM1gRBY?si=56F0F6WWw_Zp2avt",
    ),
    Quiz(
      title: "Telescope and Space Tools Quiz",
      id: "quiz_8",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "What helps us see faraway things in the sky?",
          options: ["Telescope", "Microscope", "Telescope and binoculars", "Both A and C"],
          answer_index: 3,
        ),
        QuizQuestion(
          id: "q2",
          question: "Telescopes that use lenses are called:",
          options: ["Reflecting", "Refracting", "Radio", "Infrared"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "Binoculars are good for:",
          options: ["Deep-sky science", "Simple, portable viewing", "Launching rockets", "Measuring time"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "Space tools and missions often involve many countries because:",
          options: ["It costs more", "It takes more time", "It shares costs and knowledge", "It slows things down"],
          answer_index: 2,
        ),
      ],
    ),
    Quiz(
      id: "quiz_final",
      title: "Final Quiz",
      quiz: [
        QuizQuestion(
          id: "q1",
          question: "The Sun keeps planets in:",
          options: ["Orbits around it", "Random paths", "Fixed spots", "Different galaxies"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q2",
          question: "Which planet has rings?",
          options: ["Mars", "Saturn", "Venus", "Mercury"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q3",
          question: "The Moon’s phases come from:",
          options: ["Moon changing distance", "Sun–Moon–Earth geometry", "Moon’s speed", "Weather"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q4",
          question: "A meteorite is:",
          options: ["A meteor seen in the sky", "A rock from space that lands on Earth", "A small planet", "A comet fragment"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q5",
          question: "The tool to see distant things is:",
          options: ["Stove", "Telescope", "Ruler", "Compass"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q6",
          question: "A red giant is:",
          options: ["A young small star", "A very hot blue star", "A late-stage star that is big and cool", "A star that has run out of fuel"],
          answer_index: 2,
        ),
        QuizQuestion(
          id: "q7",
          question: "Difference between a planet and a star:",
          options: ["Planets glow; stars do not", "Stars glow from fusion; planets reflect light", "Planets are always bigger", "Stars orbit planets"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q8",
          question: "Which planet has the strongest winds in our solar system?",
          options: ["Neptune", "Jupiter", "Uranus", "Mars"],
          answer_index: 0,
        ),
        QuizQuestion(
          id: "q9",
          question: "A space shuttle is:",
          options: ["One-time rocket", "Reusable spacecraft for crew and cargo", "Ground telescope", "Landing module only"],
          answer_index: 1,
        ),
        QuizQuestion(
          id: "q10",
          question: "Which instrument helps classify stars by light?",
          options: ["Thermometer", "Spectroscope", "Magnetometer", "Hygrometer"],
          answer_index: 1,
        ),
      ],
    ),
  ],
);
