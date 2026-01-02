import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:booksappusinglibrivox/screens/quiz_question_screen.dart';

class TriviaScreen extends StatelessWidget {
  final Map<String, List<Map<String, dynamic>>> genres = {
    'Fantasy': [
      {
        'title': 'Harry Potter',
        'questions': [
          {
            'question': 'Who is the main villain?',
            'options': ['Dumbledore', 'Snape', 'Voldemort', 'Hagrid'],
            'answer': 'Voldemort',
          },
          {
            'question': 'What house is Harry in?',
            'options': ['Gryffindor', 'Hufflepuff', 'Ravenclaw', 'Slytherin'],
            'answer': 'Gryffindor',
          },
          {
            'question': 'What is the name of Harry Potter\'s pet owl?',
            'options': ['Hedwig', 'Errol', 'Pigwidgeon', 'Snowy'],
            'answer': 'Hedwig',
          },
          {
            'question': 'What is the name of the magical currency used in the wizarding world?',
            'options': ['Galleons', 'Shillings', 'Knuts', 'All of the above'],
            'answer': 'All of the above',
          },
          {
            'question': 'Who is the Half-Blood Prince?',
            'options': ['Severus Snape', 'Draco Malfoy', 'Tom Riddle', 'Harry Potter'],
            'answer': 'Severus Snape',
          },

        ],
      },
      {
        'title': 'Lord of the Rings',
        'questions': [
          {
            'question': 'What is the name of the powerful ring that the Fellowship must destroy?',
            'options': ['The One Ring', 'The Ring of Power', 'The Dark Lord\'s ring', 'The Ringwraith\'s Ring'],
            'answer': 'The One Ring',
          },
          {
            "question": "What is the name of the wise wizard who guides the Fellowship?",
            "options": [ "Saruman the White", "Radagast the Brown","Gandalf the Grey", "Elrond the Half-elven"],
            "answer": "Gandalf the Grey"
          },
          {
            "question": "What is the name of the hidden city where the Elves dwell?",
            "options": [ "Lothlórien", "Mirkwood", "Gondor","Rivendell"],
            "answer": "Rivendell"
          },
          {
            "question": "What is the name of the dwarf who joins the Fellowship?",
            "options": [ "Balin", "Gimli", "Dori", "Thorin Oakenshield"],
            "answer": "Gimli"
          },
          {
            "question": "What is the name of the language spoken by the Elves?",
            "options": ["Elvish", "Sindarin", "Quenya", "Entish"],
            "answer": "Quenya"
          }

        ],
      },
      {
        'title': 'Six Of Crows',
        'questions': [
          {
            "question": "What is the name of the notorious criminal gang assembled for a dangerous heist?",
            "options": ["The Dregs", "The Crows", "The Ravens", "The Thieves' Guild"],
            "answer": "The Dregs"
          },
          {
            "question": "Who is the charismatic and cunning leader of the Dregs?",
            "options": ["Kaz Brekker", "Inej Ghafa", "Jesper Fahey", "Nina Zenik"],
            "answer": "Kaz Brekker"
          },
          {
            "question": "Who is the skilled and deadly sharpshooter of the Dregs?",
            "options": ["Jesper Fahey", "Inej Ghafa", "Nina Zenik", "Kaz Brekker"],
            "answer": "Jesper Fahey"
          },
          {
            "question": "Who is the skilled spy and acrobat of the Dregs?",
            "options": ["Inej Ghafa", "Jesper Fahey", "Nina Zenik", "Kaz Brekker"],
            "answer": "Inej Ghafa"
          },
          {
            "question": "What is the name of the powerful drug that is the target of the Dregs' heist?",
            "options": ["Jurda Parem", "Surovi Krysna", "Zylphinium", "Merzost"],
            "answer": "Jurda Parem"
          }
        ],
      },
    ],
    'Classics': [
      {
        'title': 'Little Woman',
        'questions': [
          {
            "question": "What is the name of the four March sisters?",
            "options": ["Amy, Beth, Meg, and Jo", "Jane, Elizabeth, Mary, and Kitty", "Cathy, Heathcliff, Edgar, and Isabella", "Scarlett, Melanie, Rhett, and Ashley"],
            "answer": "Amy, Beth, Meg, and Jo"
          },
          {
            "question": "What is the name of the boy next door who is a close friend of the March sisters?",
            "options": ["Laurie Laurence", "Willoughby", "Bingley", "Darcy"],
            "answer": "Laurie Laurence"
          },
          {
            "question": "Which March sister is known for her artistic talent and rebellious spirit?",
            "options": ["Amy", "Beth", "Meg", "Jo"],
            "answer": "Jo"
          },
          {
            "question": "Which March sister is the youngest and often seen as the delicate one?",
            "options": ["Amy", "Beth", "Meg", "Jo"],
            "answer": "Beth"
          },
          {
            "question": "What is the name of the wealthy family that the March sisters often visit?",
            "options": ["The Kings", "The Gardiners", "The Bennetts", "The Humleys"],
            "answer": "The Kings"
          }
        ],
      },
      {
        'title': 'The Picture of Dorian Gray',
        'questions': [
          {
            "question": "Who is the author of The Picture of Dorian Gray?",
            "options": ["Oscar Wilde", "Bram Stoker", "Mary Shelley", "H.G. Wells"],
            "answer": "Oscar Wilde"
          },
          {
            "question": "What is the name of the portrait that ages instead of its subject?",
            "options": ["The Portrait of Dorian Gray", "The Picture of the Soul", "The Image of Eternity", "The Reflection of Time"],
            "answer": "The Portrait of Dorian Gray"
          },
          {
            "question": "What is the name of the young, handsome protagonist of the novel?",
            "options": ["Dorian Gray", "Basil Hallward", "Lord Henry Wotton", "James Vane"],
            "answer": "Dorian Gray"
          },
          {
            "question": "Who is the cynical and influential aristocrat who corrupts Dorian Gray?",
            "options": ["Lord Henry Wotton", "Basil Hallward", "James Vane", "Sibyl Vane"],
            "answer": "Lord Henry Wotton"
          },
          {
            "question": "What happens to the portrait as Dorian Gray ages and becomes more corrupt?",
            "options": ["It becomes more beautiful", "It remains unchanged", "It becomes more hideous", "It disappears"],
            "answer": "It becomes more hideous"
          },
          {
            "question": "What is the tragic fate of Dorian Gray at the end of the novel?",
            "options": ["He lives a long and happy life", "He becomes a successful artist", "He is killed by James Vane", "He destroys the portrait and dies"],
            "answer": "He destroys the portrait and dies"
          }
        ],
      },
      {
        'title': 'Crime and Punishment',
        'questions': [
          {
            "question": "What is the name of the impoverished ex-student who commits a murder?",
            "options": ["Raskolnikov", "Porfiry Petrovich", "Svidrigailov", "Razumikhin"],
            "answer": "Raskolnikov"
          },
          {
            "question": "What theory does Raskolnikov develop to justify his crime?",
            "options": ["The theory of the extraordinary man", "The theory of nihilism", "The theory of utilitarianism", "The theory of existentialism"],
            "answer": "The theory of the extraordinary man"
          },
          {
            "question": "Who is the intelligent detective investigating Raskolnikov's crime?",
            "options": ["Porfiry Petrovich", "Svidrigailov", "Razumikhin", "Sonia Marmeladova"],
            "answer": "Porfiry Petrovich"
          },
          {
            "question": "What is the name of the impoverished prostitute who becomes a spiritual guide to Raskolnikov?",
            "options": ["Sonia Marmeladova", "Dunia Razumikhina", "Pulcheria Alexandrovna", "Avdotya Romanovna"],
            "answer": "Sonia Marmeladova"
          },
          {
            "question": "What is the final fate of Raskolnikov?",
            "options": ["He is executed for his crime", "He is acquitted and lives a normal life", "He is exiled to Siberia", "He commits suicide"],
            "answer": "He is exiled to Siberia"
          }
        ],
      },

    ],
    'Mystery': [
      {
        'title': 'The Silent Patient',
        'questions': [

          {
            "question": "What is the name of the renowned painter who has not spoken in five years?",
            "options": ["Alicia Berenson", "Theo Faber", "Cathy Lewis", "Vincent Cooper"],
            "answer": "Alicia Berenson"
          },
          {
            "question": "Who is the forensic psychotherapist determined to uncover the truth behind Alicia's silence?",
            "options": ["Theo Faber", "Alicia Berenson", "Cathy Lewis", "Vincent Cooper"],
            "answer": "Theo Faber"
          },
          {
            "question": "What is the tragic event that led to Alicia's silence?",
            "options": ["A car accident", "A family tragedy", "A romantic heartbreak", "A violent crime"],
            "answer": "A violent crime"
          },
          {
            "question": "What is the name of the detective who initially investigated Alicia's case?",
            "options": ["Vincent Cooper", "Theo Faber", "Cathy Lewis", "Detective Sergeant Knight"],
            "answer": "Vincent Cooper"
          },
          {
            "question": "What is the central mystery that Theo Faber seeks to unravel?",
            "options": ["The identity of a serial killer", "A missing person case", "A cold case murder", "The motive behind Alicia's silence"],
            "answer": "The motive behind Alicia's silence"
          }
        ],
      },
      {
        'title': 'And Then There Were None',
        'questions': [
          {
            "question": "What is the setting of the novel?",
            "options": ["A remote island", "A secluded manor house", "A bustling city", "A train compartment"],
            "answer": "A remote island"
          },
          {
            "question": "How many guests are invited to the island?",
            "options": ["6", "8", "10", "12"],
            "answer": "10"
          },
          {
            "question": "What mysterious figure is believed to be the killer?",
            "options": ["The Old Woman", "The Soldier", "The Judge", "The General"],
            "answer": "The Old Woman"
          },
          {
            "question": "What is the method used to kill the guests one by one?",
            "options": ["Poisoning", "Drowning", "Shooting", "A combination of methods"],
            "answer": "A combination of methods"
          },
          {
            "question": "Who is the final survivor of the mystery?",
            "options": ["Vera Claythorne", "Philip Lombard", "William Blore", "Anthony Marston"],
            "answer": "Vera Claythorne"
          }
        ],
      },
      {
        'title': 'The Secret History',
        'questions': [
          {
            "question": "What is the name of the prestigious New England college attended by the main characters?",
            "options": ["Hampden College", "Bennington College", "Harvard University", "Yale University"],
            "answer": "Hampden College"
          },
          {
            "question": "Who is the charismatic and enigmatic leader of the group of friends?",
            "options": ["Henry Winter", "Richard Papen", "Francis Abernathy", "Cameron Duke"],
            "answer": "Henry Winter"
          },
          {
            "question": "What is the name of the isolated farmhouse where the group spends their weekends?",
            "options": ["The Glass House", "The Stone House", "The Red House", "The White House"],
            "answer": "The Glass House"
          },
          {
            "question": "What tragic event occurs that changes the course of the characters' lives?",
            "options": ["A car accident", "A murder", "A suicide", "A natural disaster"],
            "answer": "A murder"
          },
          {
            "question": "What is the central theme of the novel?",
            "options": ["The power of friendship", "The dangers of obsession", "The corrupting influence of wealth", "The search for meaning in life"],
            "answer": "The dangers of obsession"
          }
        ],
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Trivia Section',
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.black87],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      backgroundColor: Colors.black26,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Trivia Time: Can You Nail the Book?',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height - 100,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                itemCount: genres.keys.length,
                itemBuilder: (context, index) {
                  final genre = genres.keys.elementAt(index);
                  final books = genres[genre] ?? [];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: GenreTile(
                      genre: genre,
                      books: books,
                      onTap: (selectedBook) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TriviaQuestionScreen(
                              bookTitle: selectedBook['title'],
                              questions: selectedBook['questions'],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GenreTile extends StatelessWidget {
  final String genre;
  final List<Map<String, dynamic>> books;
  final Function(Map<String, dynamic>) onTap;

  const GenreTile({
    Key? key,
    required this.genre,
    required this.books,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Color(0xFF81E6D9), Color(0xFF319795)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ExpansionTile(
        title: Text(
          genre,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        children: [
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () => onTap(book),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            offset: Offset(0, 2),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.quiz,
                            size: 40,
                            color: Color(0xFF319795),
                          ),
                          SizedBox(height: 8),
                          Text(
                            book['title'],
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}