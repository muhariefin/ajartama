// ============================================================================
// AJARTAMA — POST-PPG NEW TEACHER SIMULATION (English Edition)
// Supports 32 Subject Profiles (SD/SMP/SMA) × 5 School Regions (3T to Big City)
// Aligned with Martin Joos's 5 Speech Registers (Frozen..Intimate) &
// UU No. 14/2005 (Art. 8 & 10), Permendikbudristek No. 19/2024 (PPG),
// and Perdirjen GTK No. 2626/B/HK.04.01/2023 (Teacher Competency Model)
// ============================================================================

VAR current_slot = 1
VAR max_slots = 6

VAR nadia_part = 1
VAR rafi_part = 1
VAR zahra_part = 1
VAR rani_part = 1
VAR bagas_part = 1

VAR comp_personal = 3
VAR comp_professional = 3
VAR comp_pedagogical = 3
VAR comp_social = 3

VAR trust_nadia = 0
VAR trust_rafi = 0
VAR trust_zahra = 0
VAR trust_rani = 0
VAR trust_bagas = 0

VAR flag_talked_nadia = false
VAR flag_gave_dewi_lift = false
VAR flag_paired_rafi_bima = false
VAR flag_went_hangout_sinta = false
VAR flag_solar_models = false
VAR flag_pts_strategy = "riset"
VAR flag_asked_ratna_bk = false
VAR flag_skipped_friday = false
VAR flag_rani_cold_talk = false
VAR flag_register_wise = false
VAR flag_oath_reflected = false

VAR spine_week1_done = false
VAR spine_week2_done = false
VAR spine_week3_done = false
VAR spine_week4_done = false
VAR spine_week5_done = false

// --- Dynamic Teacher Gender, Level & Subject Variables (Injected from subjectDatabase.ts) ---
VAR teacher_gender = "male"
VAR t_call = "Pak"
VAR t_title = "Pak Guru"
VAR school_level = "SMP"
VAR subject_id = "ipa_smp"
VAR subject_rumpun = "mipa"
VAR subj_name = "Integrated Science (Junior High)"
VAR subj_school = "SMP Ajartama Junior High"
VAR subj_class = "Class VIII-B"
VAR subj_phase = "Phase D (Junior High)"
VAR subj_forum = "MGMP Subject Forum (Integrated Science)"
VAR subj_assessment = "Mid-Term Assessment (PTS)"
VAR subj_colleague = "fellow Integrated Science teacher"
VAR subj_issue_name = "abstract science misconceptions & lab procedure anxiety"
VAR subj_parent_concern = "Nadia freezes during lab setups and quickly feels overwhelmed by abstract scientific terms and formulas."
VAR subj_student_confession = "Honestly I’m terrified of breaking lab glassware or misreading measurements, so my hands freeze up..."

VAR subj_nadia_pain = "dense scientific passages and cramped chemical equations"
VAR subj_nadia_visual = "colour-coded concept maps, step-by-step lab cards, and labelled diagrams"
VAR subj_zahra_q = "How do enzymes speed up chemical reactions in our body, Zahra?"
VAR subj_zahra_analogy = "Enzymes lower activation energy — like a *Ring of Reduced Energy* in a strategy RPG!"
VAR subj_rani_sarcasm = "Wow, I'm sure knowing EVERYTHING about tadpole habitats will save my future career."
VAR subj_rani_topic = "ecosystems and organism adaptation"
VAR subj_bagas_claim = "I already labelled my endothermic and exothermic reactions, so what's the problem?"
VAR subj_bagas_review = "endothermic and exothermic reactions"
VAR subj_sup_bagas = "Electrolysis can have multiple meanings, so I'm not technically wrong!"
VAR subj_sup_dina = "It's still decomposing a substance with electrical current, Bagas..."
VAR subj_wifi_topic = "digital leaf-structure and photosynthesis lab reports"
VAR subj_unit_topic = "Solar System & Planetary Motion"
VAR subj_fact_nadia = "I had no idea Proxima Centauri is our nearest neighbouring star!"
VAR subj_fact_zahra = "And there's a dwarf planet called Gonggong!"
VAR subj_fact_bima = "No way a scientist actually named a planet Gonggong!"
VAR subj_project_noun = "miniature Solar System orbit models"
VAR subj_plag_topic = "heat transfer and energy"
VAR subj_plag_q = "Then explain what heat conduction means, Bagas."
VAR subj_plag_fumble = "It's when heat... um... absorbs... I..."
VAR subj_logic_focus = "Scientific inquiry, lab safety, and everyday science literacy"

// --- School Region & Speech Style Variables (Injected from regionDatabase.ts) ---
VAR school_region = "kabupaten"
VAR speech_style = "formal"
VAR reg_label = "Regency"
VAR reg_full_label = "Regency / Semi-Urban (Kabupaten)"
VAR reg_setting = "In a semi-urban regency school blending rural and town backgrounds, diverse learning paces and socioeconomic realities put differentiated teaching at the heart of every lesson."
VAR reg_parent_channel = "a lengthy WhatsApp message from Pak Hendra right after morning gate duty"
VAR reg_bully_ctx = "along the canteen corridor, pupils fight over Rafi’s phone and mock his profile picture"
VAR reg_commute = "My inter-district angkot and bus route was rerouted this week, leaving me stranded after school."
VAR reg_commute_fallback = "I’ll book an online ride from the school gate instead."
VAR reg_infra_intro = "school Wi-Fi slows to a crawl as multiple classes open online documents simultaneously"
VAR reg_infra_s1 = "School Wi-Fi is SO slow today!"
VAR reg_infra_s2 = "My document froze again! What if I lose everything?"
VAR reg_infra_fix = "Call the school IT operator to reset the network router"
VAR reg_infra_fix_result = "IT restarts the router after ten tense minutes and most student drafts recover cleanly."
VAR reg_sup_ctx = "mixed semi-urban student readiness calls for agile scaffolding and relatable examples"
VAR reg_travel = "Trains from the regency station to Yogyakarta only depart early morning or late at night"

-> intro_opening

// ============================================================================
// OPENING: EDUCATOR PLEDGE (FROZEN) & REGIONAL BRIEFING (CONSULTATIVE)
// ============================================================================
=== intro_opening ===
#bg:school_exterior:blur #char_clear #speaker:none #bgm:school_morning #register:frozen
"In the name of Almighty God, I solemnly pledge to uphold educator ethics and practice all four teacher competencies — pedagogical, personal, social, and professional — as mandated by Law No. 14/2005 (Articles 8 & 10) and Permendikbudristek No. 19/2024 on Teacher Professional Education (PPG)."

#speaker:none #register:formal #choice_side:right
Those ceremonial words stay with you as you step through the gates of {subj_school} in your {reg_full_label} placement. Today begins your first term teaching {subj_name} and guiding {subj_class} ({subj_phase}).
* {speech_style == "formal"} [I am prepared to uphold this educator mandate with professional discipline and integrity.]
    ~ flag_oath_reflected = true
    ~ comp_personal += 1
    #speaker:none #stat:personal:+1
    You straighten your teaching folder calmly, mindful that your words and poise set the tone for the entire school community.
    -> intro_mentor_brief
* {speech_style == "casual"} [Here we go — ready to jump in, listen closely, and build a warm classroom together!]
    ~ flag_oath_reflected = true
    ~ comp_social += 1
    #speaker:none #stat:social:+1
    You take a deep breath with a genuine smile, determined to make {subj_class} feel welcoming, lively, and safe.
    -> intro_mentor_brief
* [Let me first observe the real rhythm of the school and our learners in {reg_label}.]
    ~ comp_pedagogical += 1
    #speaker:none #stat:pedagogical:+1
    You decide to observe the school's lived context carefully before shaping your opening routine.
    -> intro_mentor_brief

=== intro_mentor_brief ===
#bg:classroom_empty:blur #char_left:none #char_right:jamie:happy #speaker:jamie #register:consultative
Welcome to the {subj_school} family, {t_title}! I'm Pak Arif, your school mentor. The first six weeks leading up to {subj_assessment} fly by fast.

#speaker:jamie
{reg_setting}

#speaker:jamie
{
- school_level == "SD":
    In primary school, teaching {subj_name} goes far beyond grades — you're building emotional safety, joyful curiosity, and core habits for {subj_class}. Be sure to share ideas in your {subj_forum}!
- school_level == "SMA":
    In senior high, {subj_class} students are already weighing university pathways and careers. Your mastery of {subj_name} and active exchange in {subj_forum} will anchor their growth!
- else:
    In junior high, {subj_class} teenage energy brings fresh surprises daily. Teaching {subj_name} while collaborating through {subj_forum} will sharpen your craft fast!
}

#speaker:jamie
Our coaching follows the National Teacher Competency Model (Perdirjen GTK No. 2626/B/HK.04.01/2023) — Pedagogical, Personal, Social, and Professional — including adapting your communication register across formal meetings, classroom dialogues, and informal chats. Your signature focus: {subj_logic_focus}.

#speaker:none #char_clear
Your spare time between lessons is limited. Who you check in with, how you speak, and how you respond will shape {subj_class}, your colleagues, and your growth as an educator.
#return_hub
-> END

=== post_episode_router ===
~ current_slot += 1
{
- not spine_week1_done and current_slot == 2:
    ~ spine_week1_done = true
    -> spine_week_1
- not spine_week2_done and current_slot == 3:
    ~ spine_week2_done = true
    -> spine_week_2
- not spine_week3_done and current_slot == 4:
    ~ spine_week3_done = true
    -> spine_week_3
- not spine_week4_done and current_slot == 5:
    ~ spine_week4_done = true
    -> spine_week_4
- not spine_week5_done and current_slot == 6:
    ~ spine_week5_done = true
    -> spine_week_5
- current_slot > max_slots:
    -> term_finale
- else:
    #return_hub
    -> END
}

// ============================================================================
// ARC 1: NADIA'S SUPPORT (Subject- & Phase-Specific Student Challenge)
// ============================================================================
=== nadia_support_1 ===
#bg:staffroom:blur #char_left:none #char_right:abby:worried #speaker:none #bgm:calm_indoor #register:formal
One morning at {subj_school} ({reg_label}), you receive {reg_parent_channel} from Pak Hendra Kusuma — father of Nadia in {subj_class}.

#char_clear #speaker:none #register:formal
"Respectfully, good morning, {t_title}. I am writing to share my concern regarding Nadia's {subj_issue_name} during {subj_name}."

#speaker:none
"{subj_parent_concern} Accordingly, I kindly request that all worksheets, visual slides, and assessments be adjusted so she is not overwhelmed by {subj_nadia_pain}."

#speaker:none #choice_side:right
A formal, detailed checklist follows. You've just drafted your teaching modules for {subj_name}, yet her father is visibly anxious about her progress.
* [Implement Pak Hendra's full checklist tonight]
    ~ comp_professional += 1
    ~ comp_pedagogical += 1
    ~ trust_nadia += 1
    #speaker:none #stat:professional:+1
    You spend the evening reformatting every {subj_name} slide and worksheet to match his list.
    -> nadia_1_class_talk
* [Align with the school's inclusive assessment guidelines]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    You consult the school counselling (BK) and curriculum team and adapt your {subj_name} modules using official inclusive education standards.
    -> nadia_1_class_talk
* {speech_style == "formal"} [Schedule a diagnostic check-in with Nadia to assess her learning needs directly]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    Following learner-centred diagnostic practice (Perdirjen GTK 2626/2023), you map Nadia's real needs before redesigning {subj_class} activities.
    -> nadia_1_class_talk
* {speech_style == "casual"} [Have a relaxed chat with Nadia first to hear what helps her most]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    You choose to check in warmly with Nadia so she feels safe sharing what actually helps before changing {subj_class} routines.
    -> nadia_1_class_talk
* {subject_rumpun == "sd_tematik" or subject_rumpun == "bahasa"} [Prepare scaffolded reading cards and audio-visual learning prompts]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    Drawing on your literacy expertise in {subj_name}, you prepare high-contrast scaffold cards and visual cues before meeting Nadia.
    -> nadia_1_class_talk

=== nadia_1_class_talk ===
#bg:classroom_empty:blur #char_left:none #char_right:abby:worried #speaker:abby #register:consultative
Did Dad send you a huge message? I asked him not to this morning...

#speaker:abby #choice_side:left
I'm sorry, he's super protective. Every time we get a new teacher he stresses about my {subj_issue_name}.
* [Is his advice actually helpful for you?]
    ~ comp_pedagogical += 1
    #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
    Some of it, yes... honestly in {subj_name} it feels like this: {subj_student_confession}
    -> nadia_1_wrap
* [What helps YOU feel most comfortable learning?]
    ~ trust_nadia += 2
    ~ comp_social += 1
    #char_right:abby:happy #speaker:abby #stat:social:+1
    It's not one big thing — more like small tweaks so anxiety doesn't kick in early...
    -> nadia_1_wrap
* [How has the school supported you so far?]
    ~ comp_professional += 1
    #char_right:abby:neutral #speaker:abby
    {
    - school_level == "SD":
        Our support teachers are super kind, though every grade teacher explains things differently.
    - else:
        The BK counsellor is really kind, though each subject teacher handles things differently.
    }
    -> nadia_1_wrap

=== nadia_1_wrap ===
#speaker:abby
Could we chat during lunch break sometime if you're free?

#char_clear #speaker:none
You review your PPG differentiated-instruction notes on {subj_issue_name} and plan a relaxed lunch chat with Nadia.
~ nadia_part = 2
#complete_arc:nadia:1
-> post_episode_router

=== nadia_support_2 ===
#bg:sports_field:blur #char_left:none #char_right:abby:neutral #speaker:none #bgm:outdoor_breeze #register:consultative #choice_side:right
Under the shady benches beside {subj_school}'s yard at lunch, you chat informally with Nadia.
* [How are you feeling in {subj_class}?]
    ~ trust_nadia += 1
    ~ comp_social += 1
    #char_right:abby:happy #speaker:abby #choice_side:left #stat:social:+1
    Pretty good! I like sitting outdoors here. Sometimes Rani joins me — she sketches designs and I build the crafts.
    ** [I've studied differentiated strategies for {subj_issue_name}...]
        ~ comp_pedagogical += 1
        #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
        You actually looked up strategies just for me? I was honestly worried I'd seem like extra trouble...
        -> nadia_2_details
    ** [Tell me directly what helps most in {subj_name}.]
        ~ trust_nadia += 1
        #char_right:abby:happy #speaker:abby
        I'm so glad you asked me directly! Most people just guess what I need without asking.
        -> nadia_2_details
* [I've studied differentiated strategies for {subj_issue_name}...]
    ~ comp_pedagogical += 1
    #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
    You actually looked up strategies just for me? I was honestly worried I'd seem like extra trouble...
    -> nadia_2_details
* [Tell me directly what helps most in {subj_name}.]
    ~ trust_nadia += 1
    #char_right:abby:happy #speaker:abby
    I'm so glad you asked me directly! Most people just guess what I need without asking.
    -> nadia_2_details

=== nadia_2_details ===
#char_right:abby:thoughtful #speaker:abby
Thanks for researching... every student's experience is different, so not every textbook tip fits me.

#speaker:abby
{subj_student_confession} Clear step-by-step instructions and a classroom where mistakes feel safe help me most.

#char_right:abby:happy #speaker:abby #choice_side:left
In {subj_name}, using {subj_nadia_visual} makes everything click! I learn far better through hands-on visual tasks than getting stuck on {subj_nadia_pain}.
* [That's great differentiated instruction for the whole class too!]
    ~ trust_nadia += 2
    ~ comp_pedagogical += 2
    #speaker:abby #stat:pedagogical:+1
    Right? Everyone in {subj_class} learns better with clear scaffolding and active projects!
    -> nadia_2_wrap
* [I'll weave that into next week's teaching modules.]
    ~ trust_nadia += 1
    ~ comp_professional += 1
    #speaker:abby #stat:professional:+1
    Thank you! Even small changes make {subj_name} feel way less intimidating.
    -> nadia_2_wrap
* [Thank you for sharing openly with me, Nadia.]
    ~ trust_nadia += 2
    ~ comp_social += 1
    #speaker:abby #stat:social:+1
    Of course! It means a lot when a teacher actually asks.
    -> nadia_2_wrap

=== nadia_2_wrap ===
#speaker:none
The afternoon bell rings and Nadia heads back to {subj_class} smiling with fresh confidence.
~ nadia_part = 3
#complete_arc:nadia:2
-> post_episode_router

=== nadia_support_3 ===
#bg:classroom_empty:blur #char_left:oscar:neutral #char_right:abby:worried #speaker:none #bgm:calm_indoor #register:formal
Your first Parent-Teacher Conference arrives at {subj_school}. As {subj_class} advisor, you welcome guardians formally — including Pak Hendra Kusuma, Nadia's father.

#speaker:oscar #choice_side:left
Good morning, {t_title}. It is a pleasure to meet in person. I have several formal points to review regarding Nadia's academic targets.
* {speech_style == "formal"} [Good morning, Pak Hendra. Thank you for attending — Nadia has shown clear progress in class.]
    ~ trust_nadia += 1
    ~ comp_social += 2
    ~ flag_register_wise = true
    #speaker:oscar #stat:social:+1
    I appreciate your structured update, though I still believe we can aim even higher.
    -> nadia_3_exchange
* {speech_style == "casual"} [Hi Pak Hendra, so glad to meet! Nadia has been gaining real confidence in class!]
    ~ trust_nadia += 1
    ~ comp_social += 1
    #speaker:oscar #stat:social:+1
    Glad to hear it — though I want to make sure her progress translates into objective scores.
    -> nadia_3_exchange
* [How have you been feeling in {subj_name} lately, Nadia?]
    ~ trust_nadia += 2
    ~ comp_pedagogical += 1
    #char_right:abby:happy #speaker:abby #stat:pedagogical:+1
    I understand {subj_name} so much better now, Dad!
    -> nadia_3_exchange
* [Please go ahead, Pak Hendra — I am listening carefully.]
    ~ comp_personal += 1
    #speaker:oscar #stat:personal:+1
    {
    - school_level == "SD":
        I appreciate your patience, though I worry her core foundation and {subj_name} marks need to be stronger before junior high.
    - school_level == "SMA":
        I appreciate your patience, though in {subj_class}, {subj_name} transcript scores directly affect university SNBP and UTBK pathways.
    - else:
        I appreciate your patience, though I worry her written {subj_name} marks still lag behind class average.
    }
    -> nadia_3_exchange

=== nadia_3_exchange ===
#char_right:abby:neutral #speaker:abby
Stop it, Dad! Sorry... I really love how class works now. Using {subj_nadia_visual} makes everything click.

#char_left:oscar:worried #speaker:oscar
Alright, but when {subj_assessment} arrives, is the school truly ready to help Nadia succeed?

#speaker:none #choice_side:right
Drawing on your PPG training, you combine empathy with concrete learning evidence.
* [Explain the BK & curriculum assessment accommodation plan]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    You walk him through the flexible-pacing and scaffolded assessment protocol for {subj_issue_name} agreed with the school curriculum and counselling team.
    #char_left:oscar:thoughtful #speaker:oscar
    Oh... so the school actually has a written protocol in place, not just verbal reassurance. That truly puts my mind at ease.
    -> nadia_3_soften
* [Highlight Nadia's creative strengths and progress in {subj_name}]
    ~ trust_nadia += 2
    ~ comp_social += 2
    #speaker:none #stat:social:+1
    You share Nadia's visual portfolio and remind Pak Hendra she shines creatively and isn't failing a single unit.
    #char_right:abby:happy #speaker:abby
    See, Dad? My project was even displayed at the front of class!
    -> nadia_3_soften
* [Show your differentiated visual review worksheets]
    ~ comp_pedagogical += 2
    #speaker:none #stat:pedagogical:+1
    You show him how {subj_nadia_visual} helps Nadia master {subj_name} without {subj_nadia_pain}.
    #char_left:oscar:thoughtful #speaker:oscar
    I didn't realise you went out of your way to craft visual guides this carefully just for her comfort.
    -> nadia_3_soften

=== nadia_3_soften ===
#char_left:oscar:thoughtful #speaker:oscar
Yes... that's true. I'm sorry, Nadia. It's not that creativity doesn't matter — I suppose I pushed you to mirror my own old school goals. You're your own person.

#char_clear #speaker:none
The rest of the parent conference goes warmly and smoothly.

#bg:staffroom:blur #char_left:none #char_right:jamie:neutral #speaker:jamie #register:consultative #choice_side:left
How did it go? Pak Darmawan mentioned Nadia's dad can be tough. Did today help?
* [Yes! Pak Hendra left feeling genuinely reassured.]
    ~ comp_social += 1
    ~ comp_personal += 1
    #char_right:jamie:happy #speaker:jamie #stat:social:+1
    Brilliant! Partnering with anxious parents through empathy and evidence is textbook Social Competency.
    -> nadia_3_end
* [Tense at first, but we reached real common ground.]
    ~ comp_personal += 1
    #speaker:jamie
    Keeping your calm in tough conversations shows strong Personal Competency!
    -> nadia_3_end
* [Hopefully communication stays open from here.]
    ~ comp_social += 1
    #speaker:jamie
    Absolutely — trust with parents is built step by step.
    -> nadia_3_end

=== nadia_3_end ===
#speaker:jamie
Well done finishing your very first parent conference!
~ nadia_part = 99
#complete_arc:nadia:3
-> post_episode_router

// ============================================================================
// ARC 2: RAFI'S BULLY (Anti-Bullying & Psychological Safety)
// ============================================================================
=== rafi_bully_1 ===
#bg:hallway_crowded:blur #char_left:connor:worried #char_right:rahul:amused #speaker:none #bgm:tension_soft #register:casual
During break at {subj_school} ({reg_label}), {reg_bully_ctx}.

#speaker:rahul
{
- school_level == "SD":
    Those stickers on your bag are totally babyish, seriously.
- school_level == "SMA":
    Your profile post is embarrassing — the whole cohort saw it in the chat!
- else:
    Your profile pic is embarrassing, seriously.
}

#speaker:connor
It's just my favourite local team and music—

#speaker:rahul
Yeah right, total try-hard.

#char_left:none #char_right:connor:annoyed #speaker:connor
Give my stuff back, Dito!

#char_right:rahul:amused #speaker:rahul
Here — wouldn't want to be seen holding it anyway.

#char_left:ethan:amused #char_right:rahul:amused #speaker:none #choice_side:right
As Dito tosses Rafi's things back with a shove, Bagas and a few classmates laugh and cheer him on.
* [Step in firmly and address the bullies]
    ~ comp_personal += 1
    ~ comp_pedagogical += 1
    ~ trust_rafi += 1
    #speaker:none #stat:personal:+1
    With calm authority, you break up the crowd and issue a firm anti-bullying warning to Dito and Bagas.
    -> rafi_1_talk
* [Check on Rafi's emotional safety first]
    ~ trust_rafi += 2
    ~ comp_social += 2
    #char_left:none #char_right:connor:worried #speaker:none #stat:social:+1
    Rafi hurries to pack his bag while hiding tears. You check in gently.
    -> rafi_1_talk

=== rafi_1_talk ===
#char_left:none #char_right:connor:worried #speaker:connor #register:consultative #choice_side:left
I'm fine... we were just arguing about football. I support our local club and they teased me...
* [You love football too, Rafi?]
    ~ trust_rafi += 2
    ~ comp_social += 1
    #char_right:connor:happy #speaker:connor #stat:social:+1
    Yeah! My grandad takes me to stadium matches whenever we can.
    -> rafi_1_reassure
* [Are you really okay? You can talk honestly with me.]
    ~ trust_rafi += 1
    ~ comp_personal += 1
    #speaker:connor
    It's okay, maybe I should just keep it hidden. I should head to the canteen...
    -> rafi_1_reassure
* [Take a breather — I'm here whenever you want to talk.]
    #char_right:connor:worried #speaker:connor
    Thanks for checking in... I'll head to the canteen now.
    #char_clear #speaker:none
    Rafi walks away with tense shoulders. You catch a flicker of uncertainty in his eyes — as if he was hoping to hear firmly that he wasn't at fault and would be kept safe.
    -> rafi_1_strategy

=== rafi_1_reassure ===
#char_clear #speaker:none
{
- speech_style == "formal":
    "Bullying in any form is completely unacceptable, Rafi. You did nothing wrong, and the staffroom door is always open whenever you need support."
- else:
    "Teasing and shoving like that is totally not okay, Rafi. You didn't do a thing wrong — drop by the staffroom anytime you want to talk, alright?"
}
-> rafi_1_strategy

=== rafi_1_strategy ===
#char_left:none #char_right:connor:neutral #speaker:none #choice_side:right
Watching students stream into the canteen, you plan how to protect and support Rafi.
* [Log the incident and monitor corridor blind spots]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    You document the incident in your {subj_class} log and coordinate corridor monitoring with duty teachers.
    -> rafi_1_end
* [Pair Rafi in {subj_name} group work with a fellow football fan]
    ~ flag_paired_rafi_bima = true
    ~ trust_rafi += 2
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_left:steven:happy #char_right:connor:happy #speaker:none #stat:pedagogical:+1
    You learn Bima collects football cards and thoughtfully pair them as partners in {subj_name}.
    -> rafi_1_end
* [Create chances to praise Rafi's strengths in class]
    ~ trust_rafi += 1
    ~ comp_pedagogical += 1
    #speaker:none #stat:pedagogical:+1
    You plan low-pressure discussion spots in {subj_name} to highlight Rafi's thoughtful ideas.
    -> rafi_1_end

=== rafi_1_end ===
~ rafi_part = 2
#complete_arc:rafi:1
-> post_episode_router

=== rafi_bully_2 ===
#bg:hallway_empty:blur #char_left:steven:worried #char_right:connor:worried #speaker:steven #bgm:tension_soft #register:casual
Are you seriously going to do it? Jumping down those steps is way too dangerous!

#speaker:connor
{
- school_level == "SD":
    The sixth-graders dared me! Five steps is easy, what's a couple more?
- school_level == "SMA":
    The Grade XII seniors dared me in front of everyone so I wouldn't look weak!
- else:
    The ninth-graders dared me! Six steps is easy, what's four more?
}

#speaker:steven
As your desk partner, I'm telling you that's a terrible idea!

#speaker:none #choice_side:right
As you walk up, both boys freeze mid-whisper.
* [Jumping the stairs breaks safety rules and risks serious injury.]
    ~ comp_professional += 1
    #char_right:connor:worried #speaker:connor #stat:professional:+1
    Okay, okay... I wasn't actually going to do it yet.
    #speaker:none
    Rafi stares down stiffly. He understands the rules, yet the fear of being mocked as a coward by older pupils clearly still weighs on him.
    -> rafi_2_after
* [Saying no to peer pressure takes real courage, Rafi.]
    ~ trust_rafi += 2
    ~ comp_personal += 2
    #char_right:connor:thoughtful #speaker:connor #stat:personal:+1
    What am I supposed to say to them?
    #speaker:steven
    Just ignore them — dares like that are ridiculous anyway!
    -> rafi_2_after
* [Who dared you to jump?]
    ~ comp_social += 1
    #char_right:connor:worried #speaker:connor
    {
    - school_level == "SD":
        Just some Grade VI kids by the stairwell. Doesn't matter...
    - school_level == "SMA":
        Just some Grade XII seniors by the stairwell. Doesn't matter...
    - else:
        Just some Grade IX kids by the stairwell. Doesn't matter...
    }
    #char_left:steven:worried #speaker:steven
    Please don't tell them Rafi snitched... we're scared they'll wait for us outside the gate after school.
    -> rafi_2_after

=== rafi_2_after ===
#char_clear #speaker:none #choice_side:right
The bell rings and {subj_class} fills up. You must start teaching {subj_name}, yet Rafi's safety stays on your mind.
* [Ask duty staff to watch the stairwell]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    You alert the corridor duty teacher to keep an eye near the stairs.
    -> rafi_2_end
* [Message Pak Rian (Student Affairs)]
    ~ comp_social += 2
    ~ trust_rafi += 1
    #speaker:none #stat:social:+1
    You send Pak Rian a quick alert so Student Affairs can intervene proactively.
    -> rafi_2_end
* [Try talking with Rafi one more time]
    ~ trust_rafi += 1
    #char_left:none #char_right:connor:worried #speaker:connor
    ...
    #speaker:none
    Rafi only nods quietly. You hope your encouragement and Bima's friendship hold firm.
    -> rafi_2_end

=== rafi_2_end ===
~ rafi_part = 3
#complete_arc:rafi:2
-> post_episode_router

=== rafi_bully_3 ===
#bg:staffroom:blur #char_left:none #char_right:kyle:worried #speaker:kyle #bgm:tension_soft #register:consultative
Glad I caught you. There was a loud shouting match in the stairwell involving Rafi.

#speaker:kyle
Bu Dewi and I brought everyone involved into an empty classroom to cool down.

#bg:classroom_empty:blur #char_left:maria:annoyed #char_right:connor:worried #speaker:none
After dismissal, the hallways are quiet. Inside sit Rafi, Bima, and three older pupils.

#speaker:maria
{
- flag_gave_dewi_lift:
    My advisory students dared Rafi to jump. I'm taking them to BK counselling — could you stay with Rafi and Bima? And thanks again — our ride-home chats really made teaming up easier!
- spine_week1_done:
    My advisory students dared Rafi to jump. I'm taking them to BK counselling — could you stay with Rafi and Bima?
    #char_left:maria:neutral #speaker:maria
    Thanks for coming right away. Sorry for putting you on the spot about a ride home the other day — I've sorted out my commute now.
- else:
    My advisory students dared Rafi to jump. I'm taking them to BK counselling — could you stay with Rafi and Bima?
}

#char_left:steven:neutral #char_right:connor:neutral #speaker:none
The older students shuffle quietly after Bu Dewi. {subj_school}'s anti-bullying stance is unmistakable.

#speaker:connor #choice_side:left
I didn't jump! Bima stood right beside me when they started yelling.
* [I'm so proud of both of you for looking out for each other!]
    ~ trust_rafi += 2
    ~ comp_social += 2
    ~ comp_personal += 1
    #char_left:steven:happy #char_right:connor:happy #speaker:connor #stat:social:+1
    Thanks! It actually felt great not letting them push me around.
    -> rafi_3_end
* [Glad you're safe — next time alert a duty teacher immediately.]
    ~ comp_pedagogical += 1
    ~ trust_rafi += 1
    #speaker:steven #stat:pedagogical:+1
    Will do! Just glad nobody got hurt!
    -> rafi_3_end

=== rafi_3_end ===
~ rafi_part = 99
#complete_arc:rafi:3
-> post_episode_router

// ============================================================================
// ARC 3: ZAHRA'S POTENTIAL (Enrichment & P5 Showcase)
// ============================================================================
=== zahra_boredom_1 ===
{
- subject_id == "pjok_sd" or subject_id == "pjok_smp" or subject_id == "pjok_sma":
    #bg:sports_field:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    School records at {subj_school} describe Zahra as a sharp top achiever and natural leader...
- subject_id == "seni_sd" or subject_id == "seni_smp" or subject_id == "seni_sma":
    #bg:debate_hall:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    School records at {subj_school} describe Zahra as a sharp top achiever and creative club chair...
- subject_rumpun == "mipa" or subject_rumpun == "tik":
    #bg:science_lab:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    School records at {subj_school} describe Zahra as a top achiever and Debate Club chair...
- else:
    #bg:classroom_students:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    School records at {subj_school} describe Zahra as a top achiever and Debate Club chair...
}

#speaker:none #choice_side:right
Yet during your {subj_name} explanation, her eyes are glued to a hand-drawn videogame strategy chart.
* [Engage playfully: "{subj_zahra_q}"]
    ~ trust_zahra += 1
    ~ comp_pedagogical += 2
    #char_right:zoe:amused #speaker:zoe #stat:pedagogical:+1
    Huh? ...{subj_zahra_analogy}
    #speaker:none
    She's spot-on and gets a laugh from {subj_class}, though she soon slips back into doodling.
    -> zahra_1_reflect
* [Carry on without interrupting]
    #speaker:none
    You keep moving through {subj_name}, noticing Zahra finishes the entire worksheet in three minutes flat before gazing wistfully out the window.
    #char_right:zoe:thoughtful #speaker:none
    She lets out a quiet sigh, as if hoping for a deeper challenge so class wouldn't feel so repetitive.
    -> zahra_1_reflect
* [Confiscate her notebook in front of class]
    ~ trust_zahra -= 1
    ~ comp_personal -= 1
    #char_right:zoe:annoyed #speaker:zoe
    Seriously? I already finished every question on the {subj_name} worksheet.
    #speaker:zoe
    I was just sketching quietly while waiting for everyone else — I wasn't bothering anyone...
    #speaker:none
    Zahra hands over her notebook with a tight jaw as nearby classmates glance awkwardly away. The room stays chilly for the rest of the period.
    -> zahra_1_reflect

=== zahra_1_reflect ===
#bg:staffroom:blur #char_clear #speaker:none #choice_side:right
In the staffroom, you recall PPG Kurikulum Merdeka modules on enrichment for fast learners.
* [Design HOTS stretch challenges for early finishers]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    ~ trust_zahra += 2
    #speaker:none #stat:pedagogical:+1
    You craft real-world {subj_name} case questions to channel Zahra's curiosity productively.
    -> zahra_1_end
* {subject_rumpun == "mipa" or subject_rumpun == "tik"} [Challenge Zahra to design an independent mini-experiment or prototype]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    ~ trust_zahra += 2
    #speaker:none #stat:professional:+1
    Tailored to {subj_name}, your open-ended lab challenge sparks Zahra's deepest curiosity.
    -> zahra_1_end
* {subject_rumpun == "sosial" or subject_rumpun == "bahasa"} [Invite Zahra to lead a critical case debate and reflective essay]
    ~ comp_pedagogical += 2
    ~ comp_social += 2
    ~ trust_zahra += 2
    #speaker:none #stat:pedagogical:+1
    You empower Zahra to co-facilitate real-world {subj_name} discussions so her insights lift the whole room.
    -> zahra_1_end
* [Give Zahra space while monitoring her engagement]
    ~ comp_personal += 1
    #speaker:none
    Her grades are strong and she isn't disruptive — you decide to observe first.
    -> zahra_1_end
* [Consult Bu Sinta on differentiated enrichment]
    ~ comp_social += 1
    ~ trust_zahra += 1
    #speaker:none #stat:social:+1
    Bu Sinta shares peer-tutoring and enrichment ideas that keep advanced students inspired.
    -> zahra_1_end

=== zahra_1_end ===
~ zahra_part = 2
#complete_arc:zahra:1
-> post_episode_router

=== zahra_boredom_2 ===
#bg:sports_field:blur #char_left:anandita:neutral #char_right:zoe:annoyed #speaker:anandita #bgm:outdoor_breeze #register:casual
Zah, if you tried trendier shoes or switched up your look, you'd look way cooler...

#speaker:zoe
No thanks, Rani. I like how I look.

#speaker:anandita
Come on, at least switch up your style once in a while—

#speaker:zoe
Seriously, stop with the unsolicited style advice.

#speaker:none #choice_side:right
You've noticed this friction on {subj_school}'s grounds before — Zahra looks genuinely fed up.
* [Check in and affirm Zahra's boundaries]
    ~ trust_zahra += 2
    ~ comp_social += 1
    #char_left:none #char_right:zoe:neutral #speaker:zoe #stat:social:+1
    Thanks for stepping in. I know Rani doesn't mean harm, it just gets exhausting.
    -> zahra_2_end
* [Have a calm talk with Rani about respecting differences]
    ~ trust_rani += 1
    ~ trust_zahra += 1
    ~ comp_social += 2
    #char_left:none #char_right:anandita:neutral #speaker:anandita #choice_side:left #stat:social:+1
    You saw that, right? Don't you think Zahra would look amazing with a makeover?
    ** [How she dresses is Zahra's own choice.]
        #char_right:anandita:annoyed #speaker:anandita
        I know it's her choice... I just thought a tiny tweak would brighten up her style.
        -> zahra_2_rani_reply
    ** [Everyone has their own comfort zone.]
        #char_right:anandita:thoughtful #speaker:anandita
        Hmm, I suppose Zahra and I really do have totally different tastes...
        -> zahra_2_rani_reply
    ** [Do YOU enjoy being told how to look?]
        ~ trust_rani += 1
        ~ comp_personal += 1
        #char_right:anandita:worried #speaker:anandita
        Whoa... obviously I'd hate people nitpicking my look every single day.
        -> zahra_2_rani_reply

=== zahra_2_rani_reply ===
#char_right:anandita:thoughtful #speaker:anandita #choice_side:left
I guess not... I was just trying to help a friend!
* [Good intentions still need to respect personal boundaries.]
    ~ comp_personal += 1
    #speaker:anandita
    True... once she said she wasn't comfortable, I should've dropped it immediately.
    -> zahra_2_rani_close
* [Try asking first if she wants advice.]
    ~ comp_social += 1
    #speaker:anandita
    Oh! Asking first definitely feels way less pushy.
    -> zahra_2_rani_close
* [Picture how it feels from Zahra's side.]
    ~ comp_social += 1
    #speaker:anandita
    Yeah... it must get exhausting having every chat turn into a style critique.
    -> zahra_2_rani_close

=== zahra_2_rani_close ===
#speaker:anandita
Fair enough... okay, I'll lay off the style tips.
-> zahra_2_end

=== zahra_2_end ===
~ zahra_part = 3
#complete_arc:zahra:2
-> post_episode_router

=== zahra_boredom_3 ===
#bg:classroom_empty:blur #char_left:none #char_right:zoe:happy #speaker:none #bgm:calm_indoor #register:consultative
After {subj_name}, Zahra walks up to your desk looking both excited and slightly nervous.

#speaker:zoe
{
- school_level == "SD":
    Tomorrow our school hosts the P5 Showcase on "Friendly & Inclusive Schools" — teachers and parents are attending.
- school_level == "SMA":
    Tomorrow the Student Council & Youth Research Club host a debate on "Inclusive Schools & Digital Ethics" — teachers and committee members are attending.
- else:
    Tomorrow the Debate Club hosts our P5 Showcase on "Inclusive & Bully-Free Schools" — teachers and parent committee members are attending.
}

#char_right:zoe:worried #speaker:zoe
I plan to raise tough points about student diversity and stereotypes. Not sure how everyone will react...

#speaker:zoe #choice_side:left
Would you come tomorrow? You don't have to, just... you're our {subj_class} teacher.
* [Awesome topic! What's your main argument?]
    ~ trust_zahra += 1
    ~ comp_pedagogical += 1
    #speaker:zoe #stat:pedagogical:+1
    That inclusive classrooms let every learner — quiet, creative, or outspoken — belong without fear.
    -> zahra_3_debate
* [I'd love to be there and support your voice!]
    ~ trust_zahra += 2
    ~ comp_social += 2
    #char_right:zoe:happy #speaker:zoe #stat:social:+1
    Thank you so much! Just having you in the room listening means everything.
    -> zahra_3_debate
* [You'll crush it even without me there.]
    ~ comp_personal += 1
    ~ trust_zahra -= 1
    #char_right:zoe:worried #speaker:zoe
    Oh... I see. Honestly, I was really hoping my own homeroom teacher would be in the audience listening.
    #speaker:zoe
    It's alright though, I know teachers are super busy. See you in class tomorrow.
    #char_clear #speaker:none
    Zahra's eager smile fades as she turns away from your desk. You realise that for a nervous student stepping onto a stage, simply showing up speaks far louder than compliments.
    -> zahra_3_end

=== zahra_3_debate ===
#bg:debate_hall:blur #char_clear #speaker:none #bgm:school_morning #register:formal
The next day, {subj_school}'s assembly hall is packed. Pak Arif moderates as Zahra and Bagas take the podiums.

#char_left:ethan:neutral #char_right:zoe:happy #speaker:zoe
{subj_school} stands for courage, empathy, and mutual respect. True inclusion means supporting every learning style instead of forcing one mould...

#speaker:zoe
...so every pupil can grow without being labelled or sidelined!

#speaker:ethan
Our rules already aim to be fair — any change has to stay practical and keep shared discipline strong...

#speaker:none
The showcase concludes with a respectful handshake and thunderous applause across the hall.

#char_left:none #char_right:anandita:happy #speaker:anandita
That was incredible! I didn't realise Zahra cared so deeply about everyone feeling safe at school.

#speaker:anandita
Now I totally get why she got annoyed with me earlier.

#speaker:anandita #choice_side:left
Makes me want to join a school club myself.
* [Debate club or the P5 poster design team?]
    ~ trust_rani += 1
    ~ comp_pedagogical += 1
    #char_right:anandita:happy #speaker:anandita
    The P5 poster design team sounds right up my alley — maybe Nadia will join too!
    -> zahra_3_rani_bye
* [What activities excite you most?]
    ~ trust_rani += 1
    #char_right:anandita:happy #speaker:anandita
    Anything with visual design, sketching, and working alongside cool teammates!
    -> zahra_3_rani_bye
* [That's wonderful, Rani!]
    ~ comp_social += 1
    #char_right:anandita:happy #speaker:anandita
    Hehe, thanks for cheering me on!
    -> zahra_3_rani_bye

=== zahra_3_rani_bye ===
#speaker:anandita
I'm going to congratulate Zahra right now — see you in class!
-> zahra_3_end

=== zahra_3_end ===
~ zahra_part = 99
#complete_arc:zahra:3
-> post_episode_router

// ============================================================================
// ARC 4: REACHING RANI
// ============================================================================
=== rani_help_1 ===
#bg:staffroom:blur #char_left:none #char_right:natalie:happy #speaker:natalie #bgm:calm_indoor #register:casual #choice_side:left
Fellow PPG grads have to stick together! Reaching pupils like Rani in {subj_class} — what feels trickiest right now?
* [Building genuine rapport with students...]
    ~ comp_social += 2
    #speaker:natalie #stat:social:+1
    {
    - school_level == "SD":
        Just be warm and genuine. Upper-primary kids instantly sense who truly cares versus who's rigid like... Pak Suryo.
    - school_level == "SMA":
        Be authentic and respect their voice. Senior high students spot lecturing versus real mentorship immediately — unlike Pak Suryo.
    - else:
        Just be authentic. Junior high kids instantly tell who's genuine versus overly rigid like... Pak Suryo.
    }
    #speaker:natalie #choice_side:left
    Seriously though, they test your patience. Lose your cool and they'll keep pushing.
    ** [Share a laugh with Bu Sinta]
        ~ comp_social += 1
        #speaker:none
        The lighthearted banter eases the morning stress before the bell.
        -> rani_1_end
    ** [How did you navigate your first term after PPG?]
        ~ comp_personal += 1
        #speaker:natalie #stat:personal:+1
        Picked my battles and saved sensitive talks for one-on-one moments!
        -> rani_1_end
* [Earning respect without raising your voice...]
    ~ comp_personal += 2
    #speaker:natalie #stat:personal:+1
    Consistency beats shouting every time. Stay fair, follow through, and remember their interests.
    -> rani_1_end
* [De-escalating classroom friction gracefully...]
    ~ comp_pedagogical += 1
    ~ comp_social += 1
    #char_right:natalie:thoughtful #speaker:natalie #stat:pedagogical:+1
    Defuse tension before it turns into a public showdown. Light humour helps, followed by calm boundaries.
    -> rani_1_end

=== rani_1_end ===
#speaker:none
Bu Sinta shares a few more practical pointers before the bell rings.
~ rani_part = 2
#complete_arc:rani:1
-> post_episode_router

=== rani_help_2 ===
#bg:classroom_empty:blur #char_left:none #char_right:anandita:annoyed #speaker:none #bgm:calm_indoor #register:consultative
Rani's sarcasm in {subj_name} has grown sharper all week.

#char_right:natalie:neutral #speaker:none #choice_side:right
Before {subj_name} begins, you ask Bu Sinta for a quick tip outside the room.
* [She's constantly making sarcastic remarks...]
    #char_right:natalie:thoughtful #speaker:natalie
    Classic shield when a student wants to look tough in front of peers.
    -> rani_2_advice
* [She pouts and avoids group worksheets...]
    #char_right:natalie:thoughtful #speaker:natalie
    Usually that signals she's feeling left out or quietly falling behind.
    -> rani_2_advice
* [How can I pull her back into learning?]
    ~ comp_pedagogical += 1
    #char_right:natalie:happy #speaker:natalie
    Love that framing — start by restoring safety rather than demanding silence.
    -> rani_2_advice

=== rani_2_advice ===
#speaker:natalie
Defensiveness often hides insecurity. Don't feed an emotional audience in front of class — stay steady first.

#speaker:none
Students stream into {subj_class}. Bu Sinta waves encouragingly.

#bg:classroom_students:blur #char_clear #speaker:none
Sure enough, midway through {subj_rani_topic}...

#char_right:anandita:annoyed #speaker:anandita #choice_side:left
{subj_rani_sarcasm}
* [Walk over gently: "Need a hand starting, Rani?"]
    ~ trust_rani += 2
    ~ comp_personal += 1
    ~ comp_pedagogical += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:personal:+1
    ...I'm fine. Just don't see why this worksheet matters.
    -> rani_2_end
* {subject_rumpun == "bahasa" or subject_rumpun == "sosial" or subject_rumpun == "karakter"} [Connect {subj_rani_topic} straight to Rani's design interests and real life]
    ~ trust_rani += 2
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:pedagogical:+1
    Wait — that actually ties into creative design projects? Okay, I didn't see it that way before.
    -> rani_2_end
* [Stay calm and keep guiding the next table]
    ~ comp_personal += 2
    #speaker:none #stat:personal:+1
    Without a public reaction, Rani mutters quietly and opens her workbook.
    -> rani_2_end
* [Snap back: "Since you know it all, here's an extra sheet."]
    ~ trust_rani -= 1
    ~ comp_personal -= 1
    #speaker:anandita
    Just what I wanted. More busywork.
    #speaker:none #choice_side:right
    She glances around looking for laughs from classmates.
    ** [Leave her to work while resetting your calm]
        #char_right:anandita:annoyed #speaker:none
        Rani drops her pen loudly onto her desk and stares out the window. You realise trading sarcasm in front of the whole class only widened the gap between you.
        -> rani_2_end
    ** [Reprimand sharply: "Eyes front, Rani!"]
        #char_right:anandita:annoyed #speaker:none
        Rani glares and mimics your tone under her breath. The tension lingers across the room.
        -> rani_2_end

=== rani_2_end ===
~ rani_part = 3
#complete_arc:rani:2
-> post_episode_router

=== rani_help_3 ===
#bg:classroom_students:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
While supervising lunch break, you tell Bu Sinta how yesterday's lesson went with Rani.

#char_right:natalie:thoughtful #speaker:natalie
Pull her aside privately — not to scold, just to listen with genuine empathy.

#char_clear #speaker:none
Before break ends, you invite Rani for a quiet chat in the hallway.

#bg:hallway_crowded:blur #char_right:anandita:annoyed #speaker:anandita #choice_side:left
What's SO urgent it couldn't wait for class?
* [This sarcastic attitude has to stop.]
    #speaker:anandita
    What attitude? That's just who I am.
    -> rani_3_deeper
* [I've been worried about you lately, Rani.]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:social:+1
    Why? My grades aren't even failing.
    -> rani_3_deeper
* [Tell me honestly — what's been going on?]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:social:+1
    Nothing's going on...
    -> rani_3_deeper

=== rani_3_deeper ===
#speaker:anandita #choice_side:left
Believe whatever you want.
* [Why copy Bagas and Bima's disruptive habits?]
    ~ trust_rani += 1
    #char_right:anandita:worried #speaker:anandita
    I'm not copying them! I just... hate looking like the odd one out in class.
    -> rani_3_reveal
* [Do you feel comfortable with friendships in {subj_class}?]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:worried #speaker:anandita
    ...Honestly, not really lately.
    -> rani_3_reveal

=== rani_3_reveal ===
#char_right:anandita:worried #speaker:anandita #register:intimate
{
- school_level == "SD":
    Everyone likes Bagas and Bima. In Grade IV we used to play together every day... now they completely ignore me.
- school_level == "SMA":
    Everyone hangs out with Bagas and Bima. In Grade X we were inseparable... since moving into {subj_class}, they completely ignore me.
- else:
    Everyone likes Bagas and Bima. In Grade VII we used to be best friends... now they completely ignore me.
}

#speaker:anandita #choice_side:left
I just don't understand what changed.
* [Imitating troublemaking won't help you feel better.]
    ~ trust_rani += 1
    ~ comp_personal += 1
    #char_right:anandita:thoughtful #speaker:anandita
    Yeah... honestly, pretending to be tough every day just to hide feeling lonely is exhausting.
    -> rani_3_wrap
* [Friendships shift over time, and you have real talents of your own.]
    ~ trust_rani += 2
    ~ comp_social += 2
    #char_right:anandita:happy #speaker:anandita #stat:social:+1
    Really? Almost no teacher remembers my design sketches... people only notice when I snap.
    -> rani_3_wrap
* [Acting out only hurts your own progress.]
    ~ flag_rani_cold_talk = true
    ~ trust_rani -= 1
    #char_right:anandita:annoyed #speaker:anandita
    Yeah, yeah, got it — grades again. I tried opening up for once... fine, I won't disrupt class anymore.
    -> rani_3_wrap

=== rani_3_wrap ===
#speaker:none
{
- flag_rani_cold_talk:
    Rani nods stiffly and promises to stay quiet, yet her guard slams shut again. You feel the talk stayed on the surface before truly reaching her heart.
- else:
    For the first time, Rani softens and listens. Talking openly about friendship and her design talent breaks the ice between you.
}

#bg:staffroom:blur #char_right:natalie:happy #speaker:natalie #register:casual
{
- flag_rani_cold_talk:
    Rani was much quieter in class today — no sarcasm at least, though she still seems a bit guarded.
- else:
    Rani was super engaged in class today — total mood shift!
}

#speaker:natalie #choice_side:left
Still, Rani, Bagas, Nadia, and a few others are lagging before {subj_assessment}. What's your plan?
* [Offer 1-on-1 after-school tutoring.]
    ~ comp_pedagogical += 1
    ~ comp_personal -= 1
    #char_right:natalie:worried #speaker:natalie
    That's super dedicated — though tutoring one by one every afternoon will keep you here past sunset!
    -> rani_3_balance
* [Run small drop-in study clinics at lunch.]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    #char_right:natalie:happy #speaker:natalie #stat:pedagogical:+1
    Smart! Students help one another in small groups and your own schedule stays sustainable.
    -> rani_3_balance
* [Extend homework deadlines slightly.]
    ~ comp_personal += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Helpful to ease their stress — just pair it with a quick check-in so tasks don't pile up last minute.
    -> rani_3_balance

=== rani_3_balance ===
#speaker:natalie #choice_side:left
{
- spine_week2_done and flag_went_hangout_sinta:
    Nadia will really appreciate that. Remember what we laughed about at dinner — don't burn yourself out trying to carry everything alone!
- spine_week2_done and not flag_went_hangout_sinta:
    Nadia will really appreciate that. Especially after you skipped our dinner to stay late grading — please don't burn yourself out carrying everything alone!
- else:
    Great plan! Just remember what our PPG lecturers warned — don't burn yourself out trying to carry everything alone.
}
* [How can I structure group clinics efficiently?]
    ~ comp_professional += 1
    #char_right:natalie:happy #speaker:natalie
    Focus each 20-minute clinic on one tricky topic and invite strong peers like Zahra as co-coaches!
    -> rani_3_close
* [I don't mind giving extra time if they succeed.]
    ~ comp_social += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Your heart is in the right place — just remember, if you run on empty, your students lose their anchor too.
    -> rani_3_close
* [True — protecting work-life balance keeps me sustainable.]
    ~ comp_personal += 2
    #char_right:natalie:happy #speaker:natalie #stat:personal:+1
    Exactly! Healthy teachers build healthy classrooms.
    -> rani_3_close

=== rani_3_close ===
#char_clear #speaker:none
Your staffroom chat wraps up warmly as dismissal approaches.
~ rani_part = 99
#complete_arc:rani:3
-> post_episode_router

// ============================================================================
// ARC 5: BAGAS'S OUTBURST (Empathy, BK & Grief Support)
// ============================================================================
=== bagas_grief_1 ===
#bg:classroom_students:blur #char_left:none #char_right:ethan:annoyed #speaker:ethan #bgm:tension_soft #register:casual #choice_side:left
{subj_bagas_claim}
* [They're all wrong, Bagas.]
    ~ trust_bagas -= 1
    #speaker:ethan
    Easy for you to call everything wrong in front of the whole room!
    -> bagas_1_clash
* [Class isn't over yet — please stay focused.]
    ~ comp_professional += 1
    #speaker:ethan
    I was only asking a question, why tell me to shut up?!
    -> bagas_1_clash
* [You're distracting classmates who are trying to concentrate.]
    ~ comp_pedagogical += 1
    #speaker:ethan
    And YOU'RE bothering ME, so we're even!
    -> bagas_1_clash

=== bagas_1_clash ===
#char_left:zoe:annoyed #char_right:ethan:annoyed #speaker:zoe
Cut it out, Bagas, you're making class miserable!

#speaker:ethan
Stay out of it, Zahra!

#char_left:none #char_right:ethan:annoyed #speaker:none
You ask Bagas to stay briefly after {subj_name}. He's visibly tense and snaps in front of the class.

#bg:hallway_crowded:blur #char_right:ethan:annoyed #speaker:ethan #choice_side:left
What punishment is it this time?
* [What's really going on, Bagas?]
    ~ trust_bagas += 2
    ~ comp_social += 1
    #char_right:ethan:worried #speaker:ethan #stat:social:+1
    Nothing! Why does everyone at school need to know what happens at home?!
    -> bagas_1_outburst
* [I'm genuinely worried — this isn't like you.]
    ~ trust_bagas += 2
    ~ comp_personal += 1
    #char_right:ethan:worried #speaker:ethan #stat:personal:+1
    Don't pretend to worry... I'm totally fine!
    -> bagas_1_outburst
* [You have to stop disrupting lessons.]
    ~ trust_bagas -= 1
    #char_right:ethan:annoyed #speaker:ethan
    See?! You hear one second of noise and immediately jump to blaming me!
    -> bagas_1_outburst

=== bagas_1_outburst ===
#speaker:ethan
My attitude sucks — right? Give me demerits, call my parents, suspend me! I don't care!

#speaker:none
Bagas grabs his backpack and storms off before you can say another word.
~ bagas_part = 2
#complete_arc:bagas:1
-> post_episode_router

=== bagas_grief_2 ===
#bg:staffroom:blur #char_left:none #char_right:natalie:worried #speaker:natalie #bgm:calm_indoor #register:consultative
Hey, you okay? You've barely touched your lunch.

#speaker:none
You explain Bagas's sudden outburst in {subj_name} and the corridor.

#speaker:natalie
Bagas can be cheeky, sure, but he's never lashed out like that.

#char_right:julia:thoughtful #speaker:julia
His grandmother passed away a few days ago. That's why he was absent three days last week.

#char_left:julia:thoughtful #char_right:natalie:worried #speaker:natalie
Oh no, Bu Ratna, I had no idea... No wonder his emotions are raw — maybe he just needs patience and empathy.

#char_left:natalie:worried #char_right:julia:thoughtful #speaker:julia #choice_side:left
{
- school_level == "SD":
    Every child processes grief differently, so our care has to be gentle and thoughtful.
- else:
    Every teenager processes grief differently, so our care has to be thoughtful.
}
* [Ask Bu Sinta for gentle classroom strategies]
    ~ comp_pedagogical += 1
    ~ comp_social += 1
    ~ trust_bagas += 1
    #char_left:none #char_right:natalie:happy #speaker:natalie #stat:pedagogical:+1
    Give him quiet space without putting him on the spot publicly, and let him know support is always open.
    -> bagas_2_end
* [Ask Bu Ratna (BK Counsellor) for grief-support guidance]
    ~ comp_social += 2
    ~ comp_personal += 1
    ~ trust_bagas += 2
    #char_left:none #char_right:julia:thoughtful #speaker:julia #stat:social:+1
    {
    - flag_asked_ratna_bk:
        I'm glad we're partnering again after our pastoral session together. Let's support Bagas gently alongside the BK team — and look after your own emotional wellbeing too.
    - else:
        Let's support Bagas gently alongside the BK team. And as a new teacher, look after your own emotional wellbeing too.
    }
    -> bagas_2_end

=== bagas_2_end ===
~ bagas_part = 3
#complete_arc:bagas:2
-> post_episode_router

=== bagas_grief_3 ===
#bg:classroom_empty:blur #char_left:none #char_right:ethan:worried #speaker:none #bgm:calm_indoor #register:intimate
After {subj_name}, Bagas lingers behind once his classmates head to the canteen.

#speaker:ethan #choice_side:left
{
- trust_bagas >= 2:
    About last week in the corridor... you asked so kindly and I still shouted at you. I'm really sorry.
- else:
    About last week in the corridor... I honestly expected a formal parent summons, and I'm sorry I shouted like that.
}
* {speech_style == "formal"} [Please accept my deepest condolences on your grandmother's passing, Bagas.]
    ~ trust_bagas += 2
    ~ comp_social += 2
    #char_right:ethan:thoughtful #speaker:ethan #stat:social:+1
    ...Thank you. Eyang always quizzed me on {subj_name} before exams. Home just feels so quiet now.
    -> bagas_3_close
* {speech_style == "casual"} [I'm really sorry about your grandma, Bagas... losing someone that close is so tough.]
    ~ trust_bagas += 2
    ~ comp_social += 2
    #char_right:ethan:thoughtful #speaker:ethan #stat:social:+1
    ...Thanks for getting it. Eyang always used to quiz me on {subj_name} before tests. House still feels super quiet without her.
    -> bagas_3_close
* [Thank you for apologising. Let's make a fresh start.]
    ~ trust_bagas += 2
    ~ comp_personal += 2
    #char_right:ethan:neutral #speaker:ethan #stat:personal:+1
    Yeah... could we review {subj_bagas_review} before {subj_assessment} next week?
    -> bagas_3_close
* [Let's agree on a quiet signal whenever class feels overwhelming.]
    ~ trust_bagas += 3
    ~ comp_pedagogical += 2
    #char_right:ethan:happy #speaker:ethan #stat:pedagogical:+1
    Really? Not having to explain in front of everyone would help so much.
    -> bagas_3_close

=== bagas_3_close ===
#speaker:none
You spend ten peaceful minutes walking through {subj_bagas_review} together. For the first time this term, Bagas leaves your room smiling.
~ bagas_part = 99
#complete_arc:bagas:3
-> post_episode_router

// ============================================================================
// WEEKLY SCHOOL SPINE EVENTS (SPINE 1–5)
// ============================================================================
=== spine_week_1 ===
#bg:sports_field:blur #char_left:none #char_right:maria:neutral #speaker:maria #bgm:outdoor_breeze #register:casual
Oh, glad I caught you! {reg_commute}

#speaker:maria #choice_side:left
Would you mind giving me a lift a few days? I know it's a small detour from your place.
* [Sorry Bu Dewi, I need to head straight back to prep my teaching modules]
    ~ comp_personal += 1
    #char_right:maria:worried #speaker:maria
    Oh... I see. Honestly, I was really hoping we could ride home together and swap stories about the school.
    #char_right:maria:neutral #speaker:maria
    Still, I totally understand — first-term prep is intense! {reg_commute_fallback}
    #char_clear #speaker:none
    You catch a quiet flicker of disappointment on Bu Dewi's face as she heads toward the gate. Protecting your prep time matters, even when setting boundaries with colleagues feels awkward.
    -> spine_w1_arif
* [Sure! We can split petrol each week so it's easy for both of us]
    ~ comp_social += 1
    ~ comp_personal += 1
    ~ flag_gave_dewi_lift = true
    #char_right:maria:happy #speaker:maria #stat:personal:+1
    Oh, that's so fair! Splitting petrol makes me feel way less guilty about asking. Thank you so much!
    #speaker:none
    Balancing warmth with clear boundaries makes the commute feel easy and genuinely friendly.
    -> spine_w1_arif
* [Not a problem at all, Bu Dewi — happy for the company!]
    ~ comp_social += 2
    ~ flag_gave_dewi_lift = true
    #char_right:maria:happy #speaker:maria #stat:social:+1
    You're a lifesaver!
    #speaker:none
    It adds a little time to your commute, yet chatting with Bu Dewi teaches you plenty about {subj_school}'s culture.
    -> spine_w1_arif

=== spine_w1_arif ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
Each week ends with a mentor reflection session with Pak Arif aligned to the National Teacher Competency Model (Perdirjen GTK No. 2626/B/HK.04.01/2023).

#char_right:jamie:happy #speaker:jamie
{
- flag_talked_nadia:
    I heard you spoke directly with Nadia about her {subj_issue_name} in {subj_name} — textbook learner-centred Pedagogical Competency!
- flag_paired_rafi_bima:
    Students mentioned how thoughtfully you paired {subj_name} groups. Great proactive care in week one!
- else:
    Navigating {subj_class} energy in a {reg_label} school during your first week is always exciting — you're adapting fast!
}

#speaker:jamie
Keep up your daily reflections. See you at supervision!
#return_hub
-> END

=== spine_week_2 ===
#bg:classroom_students:blur #char_left:none #char_right:steven:annoyed #speaker:steven #bgm:tension_soft #register:casual
{reg_infra_s1}

#char_right:zoe:annoyed #speaker:zoe
{reg_infra_s2}

#char_clear #speaker:none #register:consultative #choice_side:right
{subj_class} is working on {subj_wifi_topic}, yet in this {reg_label} setting {reg_infra_intro}.
* {school_region == "3t" or school_region == "desa"} [Pivot to local natural materials, printed cards, and chalkboard teamwork with zero power/internet]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    #speaker:none #stat:pedagogical:+1
    Your resourcefulness with everyday local materials keeps {subj_class} fully engaged even without electricity or signal!
    -> spine_w2_sinta
* {subject_rumpun == "tik"} [Switch smoothly to *Unplugged Coding* with logic cards and zero internet]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    Your unplugged-computing agility keeps algorithmic thinking sharp without needing internet at all!
    -> spine_w2_sinta
* {subject_rumpun == "karakter" or subject_rumpun == "sd_tematik"} [Pivot to hands-on practical exercises and live role-play off-screen]
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #speaker:none #stat:pedagogical:+1
    Students dive right into interactive activity — the room lights up even when digital tools fail!
    -> spine_w2_sinta
* [{reg_infra_fix}]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    {reg_infra_fix_result}
    -> spine_w2_sinta
* [Hand out paper for handwritten work]
    #char_right:connor:worried #speaker:connor
    My handwriting is rough — I do much better typing...
    {flag_talked_nadia:
        #char_right:abby:worried #speaker:abby #choice_side:left
        Long handwritten essays tire my eyes out fast.
        ** [You still have to write it out — adults write by hand too]
            ~ trust_nadia -= 1
            #char_left:abby:worried #char_right:connor:worried #speaker:none
            Nadia and Rafi try their best, though both look frustrated.
            -> spine_w2_sinta
        ** [You can use {subj_nadia_visual} instead!]
            ~ trust_nadia += 2
            ~ comp_pedagogical += 2
            #char_right:abby:happy #speaker:abby #stat:pedagogical:+1
            Visual guides like that? That makes it way clearer!
            -> spine_w2_sinta
    - else:
        #char_left:abby:worried #char_right:connor:worried #speaker:none
        Nadia and Rafi struggle through, visibly frustrated.
        -> spine_w2_sinta
    }
* [Pivot smoothly to a lively whiteboard quiz and move digital work to next session]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    #speaker:none #stat:pedagogical:+1
    Calm pedagogical agility turns a tech breakdown into an energetic lesson.
    -> spine_w2_sinta

=== spine_w2_sinta ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:casual
Bu Sinta — a fellow PPG alumna a year ahead of you — sits beside your desk with tea.

#char_right:natalie:happy #speaker:natalie #choice_side:left
Looking super focused! What are you tackling before break?
* [Grading worksheets and polishing {subj_name} modules.]
    ~ comp_professional += 1
    #speaker:natalie
    Teacher paperwork really is endless!
    -> spine_w2_invite
* [Planning how to make {subj_class} fall in love with {subj_name}.]
    ~ comp_social += 1
    #speaker:natalie
    Love that ambition — count me in!
    -> spine_w2_invite
* [Taking a five-minute mental breather.]
    ~ comp_personal += 1
    #speaker:natalie
    Smart — your brain deserves a reset!
    -> spine_w2_invite

=== spine_w2_invite ===
#speaker:natalie #choice_side:left
Tonight a few young teachers are grabbing dinner and catching a movie. Join us! You can't grade worksheets all evening.
* [Thanks, though I really should hand these back tomorrow.]
    ~ comp_professional += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Aw... I was really hoping you'd come unwind with the rest of us. You've been working late nonstop all week.
    #char_right:natalie:neutral #speaker:natalie
    Still, I get it — unfinished grading sits heavy on your mind. Promise you'll take a breather with us next week!
    #char_clear #speaker:none
    You finish grading every sheet neatly on time that night, though a quiet wave of fatigue hits when photos of the group's dinner pop up in the staff chat.
    -> spine_w2_solar
* [Sounds great — stepping away prevents burnout.]
    ~ flag_went_hangout_sinta = true
    ~ comp_personal += 2
    ~ comp_social += 1
    #char_right:natalie:happy #speaker:natalie #stat:personal:+1
    Exactly! Happy teachers build happy classrooms.
    #bg:home_living:blur #char_clear #speaker:none
    An evening out with fellow young educators recharges your spirit, though you pace your grading tightly over lunch the next day.
    -> spine_w2_solar

=== spine_w2_solar ===
#bg:classroom_students:blur #char_clear #speaker:none #bgm:school_morning #choice_side:right
This week {subj_class} explores {subj_unit_topic} in {subj_name}. Which pedagogical approach will you lead with?
* [Passionate interactive lesson with real-world stories of {subj_unit_topic}]
    ~ comp_professional += 2
    #char_right:abby:happy #speaker:abby #stat:professional:+1
    {subj_fact_nadia}
    #char_right:zoe:happy #speaker:zoe
    {subj_fact_zahra}
    #char_right:steven:amused #speaker:steven
    {subj_fact_bima}
    #char_clear #speaker:none
    Your subject mastery captivates many students, though hands-on learners crave activity.
    #return_hub
    -> END
* [Group project building {subj_project_noun}]
    ~ flag_solar_models = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_left:grace:happy #char_right:zoe:happy #speaker:none #stat:pedagogical:+1
    Zahra and Dina build {subj_project_noun} that look clean, creative, and insightful.
    #char_left:rahul:amused #char_right:ethan:amused #speaker:none
    Meanwhile Bagas and Dito construct a chaotic glue-scented creation.
    #char_clear #speaker:none #choice_side:right
    Seeing the contrast, how do you close the formative assessment?
    ** [Celebrate Zahra and Dina's creativity in front of class]
        #char_right:grace:happy #speaker:grace
        Thank you! Doing hands-on {subj_name} this week was so much fun!
        #return_hub
        -> END
    ** [Note constructive feedback and ask Pak Arif how to coach Bagas's group]
        ~ comp_pedagogical += 1
        ~ comp_professional += 1
        #speaker:none #stat:professional:+1
        Rather than embarrassing Bagas and Dito publicly, you jot down clear formative pointers and consult Pak Arif on coaching collaborative group roles.
        #return_hub
        -> END
* [Let pupils choose their product format: poster, talk, or {subj_project_noun}]
    ~ comp_pedagogical += 2
    #speaker:none #stat:pedagogical:+1
    Student agency lights up engagement across the whole room.
    #return_hub
    -> END

=== spine_week_3 ===
{
- subject_id == "pjok_sd" or subject_id == "pjok_smp" or subject_id == "pjok_sma":
    #bg:sports_field:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Classroom supervision day arrives. Pak Arif watches from the sidelines with the Perdirjen GTK 2626/2023 rubric during {subj_name}... and a debate heats up quickly.
- subject_id == "seni_sd" or subject_id == "seni_smp" or subject_id == "seni_sma":
    #bg:debate_hall:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Classroom supervision day arrives. Pak Arif watches from the back of the studio hall with the Perdirjen GTK 2626/2023 rubric during {subj_name}... and a debate heats up quickly.
- subject_rumpun == "mipa" or subject_rumpun == "tik":
    #bg:science_lab:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Classroom supervision day arrives. Pak Arif observes from the back of the lab with the Perdirjen GTK 2626/2023 rubric during {subj_name}... and a debate heats up quickly.
- else:
    #bg:classroom_students:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Classroom supervision day arrives. Pak Arif observes from the back of {subj_class} with the Perdirjen GTK 2626/2023 rubric during {subj_name}... and a debate heats up quickly.
}

#char_right:ethan:annoyed #speaker:ethan
{subj_sup_bagas}

#char_right:grace:neutral #speaker:grace
{subj_sup_dina}

#char_right:zoe:annoyed #speaker:zoe
Stop going off on tangents so we can finish the activity!

#bg:classroom_empty:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
Pak Arif smiles as you clarify {subj_name} accurately — especially in this {reg_label} context where {reg_sup_ctx}.

#char_right:jamie:happy #speaker:jamie #choice_side:left
Your class feels genuinely safe voicing ideas! Let's debrief your {subj_name} session just like PPG teaching practice...
* [Sorry Pak, they got a bit noisy.]
    ~ comp_personal += 1
    #speaker:jamie
    Don't be hard on yourself — lively dialogue means students are thinking!
    -> spine_w3_q2
* [Which pedagogical step should I sharpen most, Pak?]
    ~ comp_professional += 2
    #speaker:jamie #stat:professional:+1
    Love that reflective mindset! Your grip on {subj_logic_focus} is already showing; tighten your discussion transitions next.
    -> spine_w3_q2
* [They're sharp kids — just needed a bit of steering.]
    ~ comp_pedagogical += 1
    #speaker:jamie
    Spot on — classic {subj_class} energy!
    -> spine_w3_q2

=== spine_w3_q2 ===
#speaker:jamie #choice_side:left
{
- flag_solar_models:
    Especially after running the {subj_project_noun} project last week, your classroom energy is really alive. What classroom management tactic works best for you when noise spikes?
- else:
    What classroom management tactic works best for you when energy spikes?
}
* [Adjusting seating for chatty pairs.]
    ~ comp_pedagogical += 1
    #char_right:jamie:neutral #speaker:jamie
    Effective for quick resets — just deliver it calmly so students don't feel singled out as punishment.
    -> spine_w3_q3
* [Drawing noisy pupils in with targeted inquiry questions.]
    ~ comp_pedagogical += 2
    #char_right:jamie:happy #speaker:jamie #stat:pedagogical:+1
    Brilliant! Channeling restless energy straight into active inquiry is top-tier Pedagogical Competency.
    -> spine_w3_q3
* [Sending them out to stand in the corridor.]
    ~ comp_social -= 1
    #char_right:jamie:thoughtful #speaker:jamie
    Careful with that approach — putting students out in the hallway often shames them while cutting off their learning time. Positive discipline works best when we de-escalate without excluding them.
    -> spine_w3_q3

=== spine_w3_q3 ===
#char_right:jamie:neutral #speaker:jamie #choice_side:left
Reading what drives behaviour is always the key. And when students arrive drained in the afternoon, what keeps them engaged?
* [Quick low-pressure checks for understanding]
    ~ comp_pedagogical += 2
    #speaker:jamie #stat:pedagogical:+1
    Exactly — light formative checks keep minds awake without stress.
    -> spine_w3_register
* [Breaking tasks into short mini-steps with clear criteria]
    ~ comp_pedagogical += 1
    ~ comp_professional += 1
    #speaker:jamie
    Smart chunking — clear success criteria keep them grounded.
    -> spine_w3_register
* [Connecting {subj_name} directly to everyday Indonesian life]
    ~ comp_professional += 1
    ~ comp_social += 1
    #speaker:jamie
    Contextual learning wakes up even the sleepiest afternoon class!
    -> spine_w3_register

=== spine_w3_register ===
#char_right:jamie:thoughtful #speaker:jamie #register:consultative #choice_side:left
One last Social & Personal check: every day we shift audiences — from the Principal and parents, to classroom dialogue, to staffroom chats. How do you manage your speech register?
* [Match the register: Formal for meetings/parents, Consultative in class, and warm Casual with young colleagues.]
    ~ flag_register_wise = true
    ~ comp_social += 2
    ~ comp_personal += 1
    #char_right:jamie:happy #speaker:jamie #stat:social:+1
    Spot on! In Martin Joos's five registers, shifting smoothly shows true educator poise — respected in formal settings and genuinely approachable in class!
    -> spine_w3_bk
* [Keep strictly formal, textbook language everywhere so teacher authority never slips.]
    ~ comp_professional += 1
    #char_right:jamie:thoughtful #speaker:jamie
    Formal clarity shines in official forums, though sounding overly stiff at break or counselling can keep students from opening up.
    -> spine_w3_bk
* [Use casual slang everywhere, including formal meetings, so everyone feels relaxed.]
    ~ comp_social -= 1
    #char_right:jamie:worried #speaker:jamie
    Careful there — casual warmth works with peers, yet sounding overly informal with anxious parents or the Principal can undercut professional trust.
    -> spine_w3_bk

=== spine_w3_bk ===
#bg:staffroom:blur #char_clear #speaker:none #register:consultative
{
- school_level == "SD":
    As {subj_class} advisor, this week you also lead a pastoral session on naming feelings, personal safety, and asking trusted adults for help.
- school_level == "SMA":
    As {subj_class} homeroom teacher, this week you also lead a pastoral guidance session on exam stress, youth mental health, and self-harm prevention.
- else:
    As {subj_class} homeroom teacher, this week you also lead a pastoral guidance session on teen mental health and self-harm prevention.
}

#speaker:none #choice_side:right
It's a delicate topic and you want to handle it safely and responsibly.
* [Co-plan the session with Bu Ratna (BK Counsellor)]
    ~ flag_asked_ratna_bk = true
    ~ comp_social += 2
    ~ comp_professional += 1
    #char_right:julia:thoughtful #speaker:julia #stat:social:+1
    Always glad to partner up — teachers and BK belong together on sensitive wellbeing topics.
    #speaker:none
    You thank Bu Ratna for walking you through safe referral steps.
    #return_hub
    -> END
* [Study official student wellbeing and safeguarding guidelines]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    You carefully review national student wellbeing protocols so you know your exact boundaries.
    #return_hub
    -> END
* [Tell Pak Arif honestly that you'd like support]
    ~ comp_personal += 1
    ~ comp_social += 1
    #char_right:jamie:neutral #speaker:jamie
    Knowing when to ask for backup is real maturity — let's invite Bu Ratna to co-design it with you.
    #return_hub
    -> END

=== spine_week_4 ===
#bg:school_exterior:blur #char_clear #speaker:none #bgm:outdoor_breeze #register:intimate
Walking out {subj_school}'s gate after dismissal, someone shouts your old college nickname with unmistakable excitement.

#char_right:anais:happy #speaker:anais
Hey, my midnight PPG-assignment survival buddy! Almost didn't recognise you looking so official!

#speaker:none
It's Laras — your closest friend from freshman year all the way through late-night UKPPPG prep.

#speaker:anais #choice_side:left
Did my Yogyakarta wedding invite arrive? Don't you dare miss it — your seat in the best-friends row already has your name on it!
* {speech_style == "casual"} [Got it, Ras! The design is gorgeous — Raka made it himself, didn't he?]
    #speaker:anais
    You know us too well! Raka designed it himself! Let me know if you can make Friday's pre-wedding family evening!
    -> spine_w4_dilemma
* {speech_style == "formal"} [I received it warmly, Laras. The design is exquisite — wishing you smooth preparations.]
    #speaker:anais
    Haha, still in formal faculty-meeting mode! Thank you — having you there truly means everything!
    -> spine_w4_dilemma
* [Yes! How are wedding preparations going?]
    #speaker:anais
    Thrilling and chaotic! Having you there would mean so much.
    -> spine_w4_dilemma

=== spine_w4_dilemma ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:formal #choice_side:right
The next morning you check travel routes to Yogyakarta. {reg_travel}. Without taking Friday off, you won't arrive until late at night.
* [Submit a polished Formal request: "Respectfully, Pak Principal, I wish to request official leave..."]
    ~ comp_professional += 2
    ~ comp_social += 1
    #char_right:mark:neutral #speaker:mark #stat:professional:+1
    Thank you for approaching me with such clear, formal professionalism, {t_title}. Congratulations to your friend, yet because Friday is not an immediate-family ceremony and notice is short, I cannot approve official leave.
    -> spine_w4_friday_choice
* [Ask casually: "Come on Pak, cut me some slack — can I duck out early Friday?"]
    ~ comp_professional -= 1
    #char_right:mark:worried #speaker:mark
    {t_title}, I appreciate how excited you are for your friend, yet official administrative requests call for formal register. Furthermore, since notice is short and it isn't an immediate-family ceremony, I cannot approve leave.
    -> spine_w4_friday_choice
* [Ask Pak Suryo and Pak Rian how leave policy works]
    #char_right:gregory:neutral #speaker:gregory
    Non-family pre-wedding travel rarely gets leave — classroom duty comes first.
    #char_right:kyle:neutral #speaker:kyle
    Finding substitute cover for four {subj_name} periods on short notice is tough.
    -> spine_w4_friday_choice

=== spine_w4_friday_choice ===
#bg:hallway_empty:blur #char_clear #speaker:none #choice_side:right
You understand the policy, yet hate letting your close friend down. Your **Personal Competency** and professional ethics are tested.
* [Call in sick on Friday to travel early]
    ~ flag_skipped_friday = true
    ~ comp_personal -= 2
    ~ comp_professional -= 1
    #speaker:none
    {
    - school_region == "3t":
        That Friday morning the staffroom scrambles when your brief SMS finally comes through on weak signal: Pak Rian and Bu Sinta rush to cover four {subj_class} periods at the last second.
    - else:
        That Friday morning the staff chat buzzes nonstop: Pak Rian and Bu Sinta scramble to find last-minute cover for four {subj_class} periods.
    }
    #speaker:none
    Laras is thrilled you arrived early, though guilt lingers over inconveniencing colleagues and bending your professional integrity.
    #return_hub
    -> END
* [Teach all Friday lessons fully, then catch the earliest evening departure]
    ~ comp_personal += 2
    ~ comp_professional += 2
    #speaker:none #stat:personal:+1
    {
    - school_region == "3t":
        You honour every {subj_class} lesson on Friday and race straight to the earliest regency transit connection to fly to Yogyakarta.
    - school_region == "desa":
        You honour every {subj_class} lesson on Friday and catch the overnight intercity bus from the nearest terminal to Yogyakarta.
    - else:
        You honour every {subj_class} lesson on Friday and catch the overnight train straight to Yogyakarta.
    }
    #char_right:anais:happy #speaker:anais #register:intimate
    You really came right after teaching a full day?! Thank you so much — I admire your dedication as a teacher even more!
    #return_hub
    -> END

=== spine_week_5 ===
#bg:classroom_students:blur #char_clear #speaker:none #bgm:school_morning #register:consultative #choice_side:right
Final week before {subj_assessment}! How do you prepare {subj_class} for {subj_name}?
* [Guide pupils through real-world {subj_name} case studies]
    ~ flag_pts_strategy = "riset"
    ~ comp_professional += 2
    #bg:staffroom:blur #char_right:gregory:neutral #speaker:gregory #stat:professional:+1
    Good — keep standards high. Too many assume fresh PPG grads go soft on students.
    #char_right:jamie:happy #speaker:jamie
    Pak Arif nods proudly. "Strong academic rigour — just make sure nobody falls behind."
    -> spine_w5_plagiarism
* [Collaborative summary posters to revise key topics]
    ~ flag_pts_strategy = "poster"
    ~ comp_pedagogical += 2
    #speaker:none #choice_side:right #stat:pedagogical:+1
    {
    - school_level == "SD" or school_region == "3t":
        Groups revise at their own pace — though Rani and Nadia whisper and pass comic doodles under the desk.
    - else:
        Groups revise at their own pace — though Rani and Nadia sneak onto their phones.
    }
    ** [Remind the room calmly to refocus on the posters]
        ~ comp_personal += 1
        #speaker:none
        After brief grumbles, both put the distractions away and rejoin their posters.
        -> spine_w5_plagiarism
    ** [Turn the last 10 minutes into a fast team quiz]
        ~ comp_pedagogical += 2
        ~ comp_social += 1
        #speaker:none #stat:pedagogical:+1
        Friendly team competition clears every distraction off the desks immediately!
        -> spine_w5_plagiarism
* [Push ahead beyond the assessment syllabus]
    ~ flag_pts_strategy = "lanjut"
    ~ comp_pedagogical -= 1
    #speaker:none
    Zahra loves the challenge, though several classmates feel anxious about {subj_assessment} next week.
    -> spine_w5_plagiarism

=== spine_w5_plagiarism ===
#bg:classroom_empty:blur #char_clear #speaker:none #bgm:tension_soft
Last night you spent three hours grading {subj_name} assignments on {subj_plag_topic}... and three submissions were word-for-word identical.

#speaker:none #choice_side:right
You invite Fajar, Bagas, and Bima to your desk with all three papers laid out. Complete silence.
* [Ask Fajar first]
    #speaker:none
    Fajar explains every step effortlessly — clearly the original author.
    -> spine_w5_bagas
* [Ask Bima first]
    #char_left:steven:worried #char_right:ethan:neutral #speaker:none
    Bima looks guilty and admits they panicked over {subj_plag_topic}.
    -> spine_w5_bagas
* [Ask Bagas first]
    #char_left:none #char_right:ethan:annoyed #speaker:none
    You look straight at Bagas and tap the three identical papers spread across your desk. His expression immediately hardens.
    -> spine_w5_bagas

=== spine_w5_bagas ===
#char_left:none #char_right:ethan:annoyed #speaker:ethan #choice_side:left
Why ask me? Clearly one of them copied my work!
* [Check conceptual mastery: "{subj_plag_q}"]
    ~ comp_professional += 2
    #char_right:ethan:worried #speaker:ethan #stat:professional:+1
    {subj_plag_fumble}
    -> spine_w5_confess
* [Show objective contrast against past assignments]
    ~ comp_professional += 2
    ~ comp_personal += 1
    #speaker:none #stat:professional:+1
    You calmly lay out his prior work. Bagas realises the copy is unmistakable.
    -> spine_w5_confess
* {subject_rumpun == "tik" or school_level == "SMA"} [Discuss citation integrity and copy-paste/AI ethics honestly]
    ~ trust_bagas += 2
    ~ comp_professional += 2
    ~ comp_personal += 2
    #char_right:ethan:thoughtful #speaker:none #stat:professional:+1
    You address digital citation and AI-era originality firmly yet constructively — Bagas listens with genuine reflection.
    -> spine_w5_confess
* [Uphold integrity with care: "Copying won't help you learn — let me teach you."]
    ~ trust_bagas += 2
    ~ comp_personal += 2
    ~ comp_pedagogical += 1
    #char_right:ethan:thoughtful #speaker:none #stat:personal:+1
    Bagas's tension eases — he didn't expect firm boundaries paired with genuine care.
    -> spine_w5_confess

=== spine_w5_confess ===
#speaker:none
Bagas apologises and admits they copied Fajar's work because they felt lost. You uphold academic honesty and schedule a short remedial review.

#bg:staffroom:blur #char_right:jamie:happy #speaker:jamie #bgm:calm_indoor
Final mentor check-in before {subj_assessment}!
{
- flag_pts_strategy == "riset":
    Great work anchoring revision in real {subj_name} cases — strong Professional Competency!
- flag_pts_strategy == "poster":
    Collaborative revision posters worked well for differentiated learners — keep up that balance!
- else:
    Ambitious enrichment week — keep checking that every student feels ready for {subj_assessment}.
}

#speaker:none
Conversation winds down into plans for assessment week.
-> term_finale

// ============================================================================
// MID-TERM EVALUATION: 4 TEACHER COMPETENCIES + FAREWELL
// ============================================================================
=== term_finale ===
#bg:school_exterior:blur #char_left:none #char_right:jamie:happy #speaker:jamie #bgm:school_morning #register:formal #choice_side:left
You've reached the midpoint of your first post-PPG term at {subj_school} ({reg_full_label}), {t_title}! How does teaching {subj_name} in real school life feel?
* {speech_style == "formal"} [Thank you sincerely for your guidance and mentoring over these six weeks, Pak Arif.]
    #speaker:jamie
    Not at all, {t_title} — every breakthrough in {subj_class} came from your own dedication!
    -> finale_eval
* {speech_style == "casual"} [Huge thanks for having my back these six weeks, Pak Arif — flew by so fast!]
    #speaker:jamie
    Not at all — every breakthrough in {subj_class} came from your own dedication!
    -> finale_eval
* [Way more dynamic than PPG theory classes!]
    #speaker:jamie
    Real schools always are — and you met every challenge head-on!
    -> finale_eval
* [I'm even more certain teaching is my calling.]
    #speaker:jamie
    Wonderful to hear! Let me share your 4-Competency reflection summary.
    -> finale_eval

=== finale_eval ===
#speaker:jamie #register:formal
Guided by Law No. 14/2005 (Articles 8 & 10), Permendikbudristek No. 19/2024 on PPG, and the Teacher Competency Model (Perdirjen GTK No. 2626/B/HK.04.01/2023), here is your four-competency midpoint reflection at {subj_school}:

#speaker:jamie #register:consultative
{
- flag_skipped_friday:
    Personal Competency: your care for pupils is genuine, yet one honest reminder — regarding that sudden Friday sick leave, trust and integrity with colleagues are the bedrock of our profession.
- comp_personal >= 6:
    Personal Competency: your integrity, emotional poise, and role-modelling in {subj_class} shine clearly — while keeping your own wellbeing grounded.
- else:
    Personal Competency: your care is sincere — keep strengthening emotional steadiness, ethical boundaries, and rest!
}

#speaker:jamie
{comp_professional >= 6:
    Professional Competency: your mastery of {subj_name}, Kurikulum Merdeka modules, and focus on {subj_logic_focus} stand out strongly.
- else:
    Professional Competency: your foundation in {subj_name} is solid — keep sharpening lesson planning and stay active in {subj_forum}.
}

#speaker:jamie
{comp_pedagogical >= 6:
    Pedagogical Competency: your differentiated response to {subj_issue_name}, {subj_project_noun} projects, and adaptability in a {reg_label} school truly impressed everyone!
- else:
    Pedagogical Competency: you're finding your classroom rhythm in {reg_label} — keep expanding how you reach diverse learners in {subj_class}.
}

#speaker:jamie
{
- comp_social >= 6 and flag_register_wise and flag_asked_ratna_bk:
    Social Competency: your empathetic rapport, poised Martin Joos register switching, partnership with Bu Ratna (BK) and {subj_colleague}, and parent collaboration are already remarkably mature!
- comp_social >= 6 and flag_asked_ratna_bk:
    Social Competency: your empathetic student rapport, active partnership with Bu Ratna (BK) and {subj_colleague}, and parent collaboration are already remarkably mature!
- comp_social >= 6:
    Social Competency: your empathetic student rapport, collaboration with colleagues and {subj_colleague}, and parent partnerships are already remarkably mature!
- else:
    Social Competency: students and colleagues are warming to you — keep deepening collaboration through {subj_forum}, BK, and families.
}

#speaker:jamie
Best of luck for {subj_assessment} — welcome fully into this noble profession!

#char_clear #speaker:none #register:casual
As you walk out of {subj_school}'s gate, a familiar pupil jogs up to catch you...

{
- rafi_part == 99 or trust_rafi >= 3:
    #char_right:connor:happy #speaker:connor
    Thank you for always standing up for me these past few weeks!
    #speaker:connor #choice_side:left
    Have a great weekend — maybe see you at the stadium match?
    * [Maybe! Keep shining, Rafi!]
        #speaker:connor
        Will do! See you Monday!
        -> finale_end_trigger
- nadia_part == 99 or trust_nadia >= 3:
    #char_right:abby:happy #speaker:abby
    Thanks for listening to how I learn in {subj_name} — even Dad is way more relaxed now!
    #speaker:abby #choice_side:left
    Have a wonderful weekend!
    * [You too, Nadia — keep creating!]
        #speaker:abby
        I definitely will — bye!
        -> finale_end_trigger
- zahra_part == 99 or trust_zahra >= 3:
    #char_right:zoe:happy #speaker:zoe
    Thanks for supporting the school showcase and stretching our minds in {subj_name}!
    #speaker:zoe #choice_side:left
    See you at mid-terms!
    * [Keep leading, Zahra — have a great break!]
        #speaker:zoe
        Thank you — see you next week!
        -> finale_end_trigger
- rani_part == 99 or trust_rani >= 3:
    #char_right:anandita:happy #speaker:anandita
    Thanks for not giving up on me when I was being difficult...
    #speaker:anandita #choice_side:left
    Have a great weekend!
    * [Keep that bright energy, Rani!]
        #speaker:anandita
        Hehe, promise! Bye!
        -> finale_end_trigger
- bagas_part == 99 or trust_bagas >= 2:
    #char_right:ethan:happy #speaker:ethan
    Thank you for sticking by me and believing in me this term. Truly.
    #speaker:ethan #choice_side:left
    See you next week!
    * [Take care, Bagas — you've got this!]
        #speaker:ethan
        Thanks so much — I won't forget it!
        -> finale_end_trigger
- else:
    #char_right:ethan:neutral #speaker:ethan
    Excuse me... thank you for guiding {subj_class} these past six weeks. Have a good weekend!
    #speaker:ethan #choice_side:left
    See you during assessment week!
    * [Have a restful weekend too, Bagas — keep going!]
        #speaker:ethan
        Will do — see you Monday!
        -> finale_end_trigger
}

=== finale_end_trigger ===
#end_term
-> END
