import 'package:get/get.dart';

class FaqController extends GetxController{
  // late final String? header;
  late final String question;
  late final String answer;
  // String question = data?["question"] as String? ?? 'No question';
  final Map<String, String> faqAnswers = {
    // Track-1 Module-1 Screen-3
    "How do thought traps really work?":
      "Thought traps, or cognitive distortions, develop because of the way our brains interpret past experiences, particularly negative ones. Over time, negative or stressful experiences can shape our core beliefs about ourselves, others, and the world around us. These core beliefs create a lens through which we view future situations. When faced with challenges, we often fall back on these distorted thinking patterns to make sense of things, even if those patterns aren’t entirely accurate. For example, if you’ve had past experiences where things didn’t go as planned, you might develop a belief that “I always fail,” leading you to always expect to fail at future events. Thought traps tend to reinforce these negative core beliefs, trapping us in cycles of worry, anxiety, or self-doubt.",
    "But what if what I'm thinking is actually really appropriate to the situation?":
      "It totally can be. There are factors that are often outside control- there might even be societal, systemic and cultural barriers in your way that you \"can't think your way out of\".  We aren't gonna ignore that. Point is that these techniques can still be helpful by allowing us to slow down, reflect on our thoughts and feelings, and consider what actions would be most beneficial. It’s useful to dig deeper and explore the meaning you’re attaching to the thought, feeling, or situation. What value judgments are you making about yourself, others, or the world based on that initial thought? By recognizing the meaning you’re assigning to the experience, you can better manage even accurate thoughts in challenging situations. for example, suppose, person A is discriminated against because of their skin color. The thought, “This is unfair, and I’m being treated unjustly,” is entirely appropriate and valid. The systemic nature of discrimination cannot be overlooked. However, by using cognitive reframing techniques, Person A can explore the deeper meaning of their thought. They might consider questions like: “What do I believe about myself or the world based on this experience?” or “How is this situation affecting my self-worth?”\nRecognizing the deeper meaning behind these thoughts allows Person A to challenge any negative judgments they might be placing on themselves (e.g., \"I’m powerless," "This is the way things will always be,\" etc.), and they can focus on empowering actions to navigate the situation—whether that's seeking support, advocating for change, or finding ways to protect their mental well-being.",
    "What do these look like in real life?":"Cognitive distortions can show up in various everyday situations: You may  predict that you’ll fail a presentation before even starting, causing unnecessary stress. You might assume that a friend is upset with you because they didn’t reply to your text, without actually asking them. You might focus only on the critical comments from your teacher and ignore any positive feedback.You might call yourself as “lazy” because you didn’t finish your to-do list, ignoring all the productive things you accomplished. we will learn more about this in the next activity.",

    //Track-1 Module-1 Screen-8
    "What is the cognitive triangle?":
    "Imagine you have a three-legged stool named “Life.” The three legs are:\n\n"
        "**Thoughts:** The ideas or interpretations in your mind.\n\n"
        "**Feelings:** The emotions or moods you experience (like happiness or sadness).\n\n"
        "**Behaviors:** The actions you take (or don’t take).\n\n"
        "Just like a stool needs all three legs to stand steady, your thoughts, feelings, "
        "and actions work together to shape how you experience the world. If one leg wobbles—"
        "say your thoughts become negative—it can throw off your feelings and behaviors, "
        "making the whole stool unstable. **Any Situation (that's stressful for you)** "
        "can affect any of these three in any order or combination.",
    "How are thoughts and feelings different from each other?":
    "**Thoughts** are mental processes that interpret or evaluate information (for example, "
        "“This situation is dangerous” or “I might fail this test”). Usually they are sentences running "
        "through your mind—for example, “I can’t do this” or “This is exciting.”\n\n"
        "**Feelings (or emotions)** are more about your internal emotional state and physical reactions "
        "often triggered by how you perceive a situation. They are usually just one word describing your "
        "emotional state—like “sad,” “scared,” or “happy.”",

    //Track-1 Module-2 Screen-2
    "What if I feel uncomfortable or more anxious while doing relaxation?":
        " It’s possible to feel restless, especially if your mind is racing when you first sit down to relax. If that happens, focus on smaller muscles (like your hands or feet) or shorten the tensing period. Gradually build up as you get more comfortable. If deep discomfort or anxiety persists, pause the exercise, take a few slow breaths, and consider trying again later.",
    "Are there any important cautions or risks I should be aware of before trying Muscle relaxation?":"• If you have existing muscle or joint issues, practice this gently or consult a healthcare professional to avoid strain.\n• Some individuals with a history of abuse/trauma may find focusing on bodily sensations triggering—if so, consider shorter sessions or seeking guidance from a therapist.",
    "How often should I practice Muscle Relaxation, and when can I expect to feel results?":" You can use Muscle Relaxation daily—some people do it in the morning to start the day calmly; others find it particularly helpful at night to wind down. Many people notice an immediate sense of relaxation during or right after a session. Over time, regular practice can build resilience against ongoing stress, helping you feel calmer and more in control in the face of depression or anxiety.",

    //Track-1 Module-3 Screen-2
    "What if I’m too busy to stop and challenge every negative thought?":" You don’t have to challenge every thought instantly. Consider picking one recurring negative thought a day to target. Later, when you have a few free minutes (like before bed or during a break), jot it down and walk through the evidence for and against it. Over time, you’ll naturally get faster and more automatic at reframing in the moment.",
    "How do I know if a thought needs reframing?":"Tune in to your feelings—especially strong negative emotions like anxiety, anger, or hopelessness. Often these are fueled by thoughts like “I can’t handle this” or “Nobody cares.” If you notice a spike in distress, ask yourself: “What just went through my mind?” That’s a good candidate for reframing.",
    "What if I don’t believe my more balanced thought?":" It’s completely understandable to feel skeptical when a thought pattern has been ingrained for a long time. One way to handle this is to **treat the balanced thought like a hypothesis rather than an absolute truth.** In other words, you’re not required to blindly accept the new perspective; you’re simply testing it out to see if it holds up in real life.""\nHere’s a step-by-step approach:\n""**1. Gather Small “Data Points.”** Actively look for small pieces of evidence that support the more balanced viewpoint—maybe a friend’s compliment or a minor success that contradicts the negative thought.\n""**2. Stay Curious, Not Convinced.** Remind yourself you’re in “research mode.” You don’t have to feel 100% on board yet; you’re simply curious about whether this new way of thinking might fit the facts better than the old, negative belief.\n""**3. Review Your Findings.** Over time, as you notice these supportive bits of evidence accumulate, it can become harder to claim that the negative thought is the full story.\n""**4. Adjust Gradually.** Even small realizations (“I guess I’m not awful at everything”) can chip away at long-held negative beliefs. Each time your real-world observations line up more with the balanced thought, you’ll find it easier to accept it as a genuine possibility.",

    //Track-1 Module-4 Screen-2
    "Why do I avoid situations that make me anxious?":"When something feels threatening or overwhelming, our natural fight-or-flight response can lead us to dodge it entirely. While avoidance may provide short-term relief, it often increases anxiety in the long run by reinforcing the belief that we can’t handle the situation.",
    "How does avoidance make my anxiety worse?":"Every time you avoid, you teach your brain that the situation is genuinely dangerous. As a result, the fear grows, and you end up feeling even less capable of handling it next time. Over time, your comfort zone narrows.",
    "Can avoidance ever be a good thing?":"Sometimes it makes sense to avoid genuinely harmful or dangerous situations. The issue arises when anxiety causes us to avoid things that aren’t truly dangerous. Learning to distinguish between healthy caution and anxiety-fueled avoidance is key.",

    //Track-1 Module-5 Screen-3
    "Does self-compassion mean lowering my standards or giving up on self-improvement?":" Not at all. In fact, by cutting yourself some slack, you’re more likely to stay motivated in the long run. When you’re kinder toward yourself, you bounce back faster from mistakes, which can actually improve your performance and personal growth.",
    "What if I’m worried that being self-compassionate will make me too self-focused?":"True compassion naturally extends beyond yourself. When you start being kinder to yourself, you’ll often feel more empathy and patience toward others, too. It’s like filling your own cup so you have enough to share with others.",
    "What about guilt or shame—can self-compassion help with those?":"Yes. Self-compassion involves acknowledging difficult emotions like guilt or shame without harsh self-judgment. By recognizing that mistakes and regrets are part of being human, you learn from them rather than feeling stuck in condemnation or embarrassment.",
    "What Are the “Inner Critic” and the “Experiencing Self”?":" The “inner critic” is an internal voice that judges and criticizes you—often highlighting your flaws, mistakes, or worries. It can stem from learned standards, past criticisms, or perfectionistic tendencies and, when harsh, can undermine your confidence. The “experiencing self,” on the other hand, is the part of you that lives in the present moment, directly sensing your surroundings and emotions as they unfold.",

    //Track-2 Module-1 Screen-2
    "How do I know if I’m in a vicious cycle?":"Common signs include consistently putting off important or enjoyable activities, feeling guilty or overwhelmed about your inactivity, and experiencing a downward shift in mood or motivation.",
    "What if my vicious cycles involve multiple areas at once (e.g., social avoidance, procrastination, and sleep issues)?":"Start by picking one area that feels most manageable or impactful. Small wins in one domain can build momentum and self-confidence, which then spills over into other areas. Simultaneously tackling everything can be overwhelming, so a single-focused approach often works better.",
    "How do I differentiate between a vicious cycle and a realistic protective mechanism?":" Ask yourself if the avoidance or withdrawal is genuinely safeguarding you (e.g., from physical harm or burnout) or if it’s an anxiety-driven pattern that leaves you feeling worse over time. If the latter, it’s likely a vicious cycle. If not, it may be a healthy boundary or limit.",

    //Track-2 Module-2 Screen-1
    "How do I keep up with activity monitoring when life is hectic?":"We will anyway give you reminders ( that is, if you turn it on.) If you miss some entries, don’t abandon the process. Imperfect tracking is still more informative than none at all.",
    "I’m noticing repetitive activities that I thought were “relaxing,” but they correlate with low mood. What should I do?":" This insight is gold. Try swapping those “relaxing” activities (like doomscrolling or passive TV watching) with alternatives that might boost mood or energy (like a short walk, active hobby, or social call). Monitor how the change affects your state—it might reveal more genuinely restorative options.",

    //Track-2 Module-3 Screen-9
    "I’ve been rating activities, but my scores don’t match how I feel. Why the disconnect?":"Sometimes immediate emotional states (fatigue, stress) overshadow your objective rating. Revisit your ratings a few hours or even a day later. You may realize certain activities have deeper value or enjoyment than you initially felt in the moment.",
    "What if my highest-rated activities don’t feel sustainable or realistic?":"See if you can **scale down** those activities rather than discard them. For instance, if you love painting but don’t have two hours daily, try 15-minute sketching sessions. Adjust the frequency or duration to maintain a sense of progress without burning out.",
    "I notice some tasks rank high on mastery but low on pleasure—should I keep doing them?":"Possibly, if they align with your longer-term goals or values. Activities high in mastery can build confidence and a sense of competence, even if they’re not immediately fun. Balance them with tasks that replenish you emotionally.",

    //Track-2 Module-4 Screen-1
    "I’ve tried “predicting enjoyment” and measuring afterward, but my mood doesn’t improve. What now?":"Look for subtle shifts—like feeling slightly more relaxed or experiencing fewer negative thoughts, even if overall mood is still low. Also experiment with **mini-variations** (different environments, shorter/longer durations, doing the activity with a friend) to find a formula that might spark genuine enjoyment.",
    "How do I handle discouragement when an activity I predicted would be fun ends up being neutral or unenjoyable?":" Don’t dismiss the process; each experiment yields valuable data. Ask, “What specifically made it unenjoyable?” Next time, adjust that aspect (time of day, location, company) or try a different activity. The “failed” experiment helps you refine your approach.",
    "Are there certain times I should avoid an enjoyment experiment?":" If you’re extremely distressed or triggered, you may need grounding or self-soothing methods first. Jumping straight into an enjoyment test under high stress can lead to skewed results. Stabilize your mood a bit, then proceed when you can evaluate the activity more clearly.",

    //Track-2 Module-5 Screen-2
    "My initial motivation always fades—how do I avoid falling back into old habits?":"Plan for your motivation dips in advance. Use “if-then” statements (e.g., “If I don’t feel like doing my scheduled task, then I’ll do five minutes of it anyway”). These micro-commitments help you push through inevitable slumps.",
    "What if I get bored doing the same strategies over time?":" Rotate or refresh your techniques. For instance, if journaling becomes stale, try voice notes or video logs. If short walks lose their spark, switch up the route or add music. Consistency doesn’t mean zero variety—it means reliably engaging in some constructive habit.",
    "How can I measure long-term success beyond daily mood improvements?":"Look for broader life changes—like improved relationships, increased resilience to stress, or taking on new challenges you once avoided. Emotional well-being isn’t just about feeling good day-to-day; it’s also about growing your capacity to handle adversity and find meaning.",
    "I’ve reached a good place; do I still need these strategies?":"Maintenance is part of success. While you might scale back the intensity, continuing some form of monitoring or scheduled positive activity keeps you from slipping back into old patterns. Think of it like routine car maintenance—less frequent, but still necessary to stay road-ready.",

    // remaining faq's from track-2 module-5 screen-5 case-a
    "Is it always appropriate to practice radical acceptance?": "No. some of these below situation may feel \"out of control\", but important to get out of these by seeking help.\n"
        "• If you are in an abusive relationship or someone is treating you poorly or with disrespect.\n"
        "• If you are being harassed, taken advantage of, or not treated fairly at work.\n"
        "• When you are intentionally not taking action out of fear.\n"
        "• When acceptance becomes an obstacle in actually improving your situation or standing up for yourself.",

    //Track-3 Module-2 Screen-3
    "How can I learn to notice the small signs that I'm getting close to my limit?":" It starts with paying attention to the little clues in your body and feelings. Instead of waiting until you feel completely overwhelmed, try to notice small changes—like a slight tightness in your chest, a change in your breathing, or a brief feeling of being overloaded. Keeping a simple journal or using a mood tracker can help you spot these early warning signs and see patterns over time.",
    "What are some ways to gently build up my tolerance for discomfort without getting overwhelmed?":" Try taking small steps that gently challenge you. For example, if speaking in public makes you nervous, start by speaking up in a small meeting or even recording yourself. Pair these small challenges with calming techniques—like taking slow, deep breaths or doing a quick grounding exercise—so you can slowly build your ability to handle discomfort without feeling overloaded.",
    "How do I tell the difference between a normal emotional spike and a sign that I'm really outside my comfort zone?":" A normal emotional spike is like a quick burst of feeling—it's noticeable, you can acknowledge it, and then it fades away. When you're really outside your comfort zone, you might experience ongoing symptoms like a racing heart or continuous muscle tension that makes it hard to think clearly. Checking in with yourself regularly can help you learn to tell the difference over time.",

    //Track-3 Module-4 Screen-1
    "Why does “sitting with my emotions” sometimes make them feel worse?":"Facing uncomfortable emotions can initially heighten them, much like shining a spotlight on a hidden mess. Over time, allowing those feelings space to exist (without judgment or immediate escape) helps them naturally peak and dissipate rather than remain stuck.",
    "Isn’t there a risk of ruminating if I just sit with painful feelings?":"There’s a difference between **mindful presence** and **circular rumination.** Rumination involves repetitive, unproductive thinking, often steeped in self-blame or “what if” loops. Sitting with emotions means acknowledging them without adding extra stories or judgments—like observing a wave rise and fall, rather than replaying it endlessly.",
    "What if my emotions are too overwhelming to simply “sit” with them?":"Try **graded exposure** to your emotional states. You might start by labeling the emotion (“I’m feeling fear”) and adding a simple self-compassion statement. If that’s still too much, pair emotional awareness with grounding techniques—like focusing on an external object or a calming scent—to keep you tethered in the present.",
    "Can I use creative outlets rather than pure stillness?":"Definitely. “Sitting with” doesn’t have to mean pure silence and no movement. You could journal, draw, or play music to give your feelings form. The key is staying present with the emotion rather than distracting yourself from it.",
    "What does progress look like when learning to sit with emotions?":"Over time, intense emotions may feel less threatening; you become more confident in your ability to handle waves of sadness, anger, or fear. You also start to notice that challenging emotions pass more quickly or exert less control over your actions.",

    //Track-3 Module-5 Screen-2
    "What’s the difference between acceptance and simply giving up or resigning myself?":"**Acceptance** acknowledges “This is what I’m feeling right now” without the added narrative of self-blame, denial, or needing immediate change. **Resignation** implies hopelessness—“It’ll never get better, so why bother?” True acceptance opens the door to adaptive change; resignation slams it shut.",
    "If I accept my emotions, doesn’t that mean I’m stuck with them forever?":"Actually, acceptance usually helps emotions flow more naturally. Resisting or suppressing feelings often makes them linger longer. Accepting them—“I’m anxious, and that’s okay for now”—tends to reduce the emotional charge, allowing them to evolve or fade.",
    "How do I accept an emotion that feels morally “wrong,” like rage, jealousy, or shame?":"Acceptance doesn’t mean endorsing harmful actions. It means acknowledging the emotion is present, without labeling yourself as “bad.” You can hold an uncomfortable emotion, investigate what it’s telling you, and still choose healthy responses.",
    "Can acceptance become a form of avoidance if I’m always just ‘accepting’ and not changing anything?":"True acceptance isn’t passive. It’s the first step toward meaningful action. Once you accept the reality of how you feel, you can make more informed, deliberate choices—like seeking therapy, setting boundaries, or problem-solving. Ignoring those steps while saying “I accept it” can indeed morph into avoidance.",


  };
  @override
  void onInit() {
    super.onInit();
    final data = Get.arguments as Map<String, dynamic>?;
    // header = data?["header"] as String? ?? "";
    question = data?["question"] as String? ?? 'No question';
    answer = faqAnswers[question] ?? 'Answer not available';
  }
}