"""🧠 AI Riddle Challenge Game"""

import from byllm.llm { Model }

# Initialize the global LLM (you can switch between Gemini or GPT)
glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

# Define a function that uses the LLM to create riddles dynamically
def generate_riddle() -> dict by llm("""
Create a short, fun riddle in JSON format with two fields:
{
  "riddle": "the question text",
  "answer": "the correct answer"
}
Keep the riddle simple and less than 20 words.
# """);

# Define a function to respond when the guess is wrong
def give_feedback(user_answer: str, correct_answer: str) -> str by llm("""
If the player's answer is wrong, respond playfully or encouragingly
without revealing the real answer yet.
Mention the guess and hint that they should think differently.
""");

# Game walker definition
walker RiddleGame {
    has answer: str;
    can start with root entry;
    can guess with riddle entry;
}

# Node that holds the riddle and its correct answer
node riddle {
    has question: str;
    has correct_answer: str;
}

# What happens when the game starts
impl RiddleGame.start {
    riddle_data = generate_riddle();
    next = root ++> riddle(riddle_data["riddle"], riddle_data["answer"]);
    print("🤖 Here's your riddle:");
    print(riddle_data["riddle"]);
    visit next;
}

# What happens when the player guesses
impl RiddleGame.guess {
    if self.answer.lower().strip() == here.correct_answer.lower().strip() {
        print("🎉 Correct! You solved the riddle!");
        disengage;
    } else {
        print(give_feedback(self.answer, here.correct_answer));
    }
}

with entry {
    RiddleGame(answer="Hello") spawn root;
}