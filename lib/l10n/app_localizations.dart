import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Overthink Breaker'**
  String get appTitle;

  /// No description provided for @aiSuggest.
  ///
  /// In en, this message translates to:
  /// **'✨ AI Suggestion'**
  String get aiSuggest;

  /// No description provided for @lvlSeed.
  ///
  /// In en, this message translates to:
  /// **'Seedling'**
  String get lvlSeed;

  /// No description provided for @lvlSprout.
  ///
  /// In en, this message translates to:
  /// **'Sprout'**
  String get lvlSprout;

  /// No description provided for @lvlExplorer.
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get lvlExplorer;

  /// No description provided for @lvlMindful.
  ///
  /// In en, this message translates to:
  /// **'Mindful'**
  String get lvlMindful;

  /// No description provided for @lvlMaster.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get lvlMaster;

  /// No description provided for @lvlLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get lvlLegend;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @speak.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get speak;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @whatsOnYourMind.
  ///
  /// In en, this message translates to:
  /// **'What\'s on your mind right now?'**
  String get whatsOnYourMind;

  /// No description provided for @pickOneOption.
  ///
  /// In en, this message translates to:
  /// **'Pick one to start breaking the loop.'**
  String get pickOneOption;

  /// No description provided for @flowDecisionTitle.
  ///
  /// In en, this message translates to:
  /// **'I\'m stuck on a decision'**
  String get flowDecisionTitle;

  /// No description provided for @flowDecisionDesc.
  ///
  /// In en, this message translates to:
  /// **'Untangle choices and find one small next step.'**
  String get flowDecisionDesc;

  /// No description provided for @flowLoopingTitle.
  ///
  /// In en, this message translates to:
  /// **'I\'m looping a past situation'**
  String get flowLoopingTitle;

  /// No description provided for @flowLoopingDesc.
  ///
  /// In en, this message translates to:
  /// **'Process what happened and let it rest.'**
  String get flowLoopingDesc;

  /// No description provided for @flowWorstCaseTitle.
  ///
  /// In en, this message translates to:
  /// **'I\'m imagining worst-case scenarios'**
  String get flowWorstCaseTitle;

  /// No description provided for @flowWorstCaseDesc.
  ///
  /// In en, this message translates to:
  /// **'Reality-check your fears and prepare calmly.'**
  String get flowWorstCaseDesc;

  /// No description provided for @flowOverwhelmedTitle.
  ///
  /// In en, this message translates to:
  /// **'I\'m just overwhelmed'**
  String get flowOverwhelmedTitle;

  /// No description provided for @flowOverwhelmedDesc.
  ///
  /// In en, this message translates to:
  /// **'Brain-dump and focus on one small step.'**
  String get flowOverwhelmedDesc;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get goodMorning;

  /// No description provided for @insights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insights;

  /// No description provided for @sessionHistory.
  ///
  /// In en, this message translates to:
  /// **'Session History'**
  String get sessionHistory;

  /// No description provided for @yourDailyPlan.
  ///
  /// In en, this message translates to:
  /// **'Your Daily Plan'**
  String get yourDailyPlan;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @todaysTimeline.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Timeline'**
  String get todaysTimeline;

  /// No description provided for @yourGoals.
  ///
  /// In en, this message translates to:
  /// **'Your Goals'**
  String get yourGoals;

  /// No description provided for @buildHealthierHabits.
  ///
  /// In en, this message translates to:
  /// **'Build healthier mental habits'**
  String get buildHealthierHabits;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'No goals yet. Add one to start tracking!'**
  String get noGoalsYet;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// No description provided for @voiceJournal.
  ///
  /// In en, this message translates to:
  /// **'Voice Journal'**
  String get voiceJournal;

  /// No description provided for @speakSubheading.
  ///
  /// In en, this message translates to:
  /// **'Record your thoughts to clear your mind.'**
  String get speakSubheading;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap to Speak'**
  String get tapToSpeak;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening... (Pause to stop)'**
  String get listening;

  /// No description provided for @saveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save Entry'**
  String get saveEntry;

  /// No description provided for @saySomething.
  ///
  /// In en, this message translates to:
  /// **'Say something...'**
  String get saySomething;

  /// No description provided for @topicVent.
  ///
  /// In en, this message translates to:
  /// **'Vent'**
  String get topicVent;

  /// No description provided for @topicGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get topicGratitude;

  /// No description provided for @topicIdea.
  ///
  /// In en, this message translates to:
  /// **'Idea'**
  String get topicIdea;

  /// No description provided for @topicDream.
  ///
  /// In en, this message translates to:
  /// **'Dream'**
  String get topicDream;

  /// No description provided for @topicWorry.
  ///
  /// In en, this message translates to:
  /// **'Worry'**
  String get topicWorry;

  /// No description provided for @topicReflection.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get topicReflection;

  /// No description provided for @todaysFocus.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Focus'**
  String get todaysFocus;

  /// No description provided for @oneSmallStep.
  ///
  /// In en, this message translates to:
  /// **'One small step at a time.'**
  String get oneSmallStep;

  /// No description provided for @logMoment.
  ///
  /// In en, this message translates to:
  /// **'Log Moment'**
  String get logMoment;

  /// No description provided for @calmReset.
  ///
  /// In en, this message translates to:
  /// **'Calm Reset'**
  String get calmReset;

  /// No description provided for @noEntriesYet.
  ///
  /// In en, this message translates to:
  /// **'No entries yet today.'**
  String get noEntriesYet;

  /// No description provided for @newHabit.
  ///
  /// In en, this message translates to:
  /// **'New Habit'**
  String get newHabit;

  /// No description provided for @whatToAchieve.
  ///
  /// In en, this message translates to:
  /// **'What do you want to achieve?'**
  String get whatToAchieve;

  /// No description provided for @goalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Drink water, Read pages...'**
  String get goalHint;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @targetHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3'**
  String get targetHint;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @frequencyHint.
  ///
  /// In en, this message translates to:
  /// **'times/week'**
  String get frequencyHint;

  /// No description provided for @createGoal.
  ///
  /// In en, this message translates to:
  /// **'Create Goal'**
  String get createGoal;

  /// No description provided for @markProgress.
  ///
  /// In en, this message translates to:
  /// **'Marked progress for'**
  String get markProgress;

  /// No description provided for @yourInsights.
  ///
  /// In en, this message translates to:
  /// **'Your Insights'**
  String get yourInsights;

  /// No description provided for @aboutInsights.
  ///
  /// In en, this message translates to:
  /// **'About Insights'**
  String get aboutInsights;

  /// No description provided for @aboutInsightsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track your emotional patterns, flow usage, and progress over time. These insights help you understand your mental wellness journey.'**
  String get aboutInsightsDesc;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @noInsightsYet.
  ///
  /// In en, this message translates to:
  /// **'No insights yet'**
  String get noInsightsYet;

  /// No description provided for @completeFlowsHint.
  ///
  /// In en, this message translates to:
  /// **'Complete some flows to see your patterns'**
  String get completeFlowsHint;

  /// No description provided for @emotionPatterns.
  ///
  /// In en, this message translates to:
  /// **'Emotion Patterns'**
  String get emotionPatterns;

  /// No description provided for @flowUsage.
  ///
  /// In en, this message translates to:
  /// **'Flow Usage'**
  String get flowUsage;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History?'**
  String get clearHistory;

  /// No description provided for @clearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will delete all your session history. This cannot be undone.'**
  String get clearHistoryConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @noSessionsYet.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get noSessionsYet;

  /// No description provided for @completeFlowHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Complete a flow to see your history'**
  String get completeFlowHistoryHint;

  /// No description provided for @loopTitle1.
  ///
  /// In en, this message translates to:
  /// **'What keeps pulling you back?'**
  String get loopTitle1;

  /// No description provided for @loopTitle2.
  ///
  /// In en, this message translates to:
  /// **'What are you replaying?'**
  String get loopTitle2;

  /// No description provided for @loopTitle3.
  ///
  /// In en, this message translates to:
  /// **'Which moment hurts the most?'**
  String get loopTitle3;

  /// No description provided for @loopTitle4.
  ///
  /// In en, this message translates to:
  /// **'What story is your mind telling?'**
  String get loopTitle4;

  /// No description provided for @loopTitle5.
  ///
  /// In en, this message translates to:
  /// **'Let\'s check the evidence'**
  String get loopTitle5;

  /// No description provided for @loopTitle6.
  ///
  /// In en, this message translates to:
  /// **'A kinder version of this story'**
  String get loopTitle6;

  /// No description provided for @loopBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., chest, jaw, shoulders, stomach...'**
  String get loopBodyHint;

  /// No description provided for @loopBodyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Where does the loop live in your body?'**
  String get loopBodyPrompt;

  /// No description provided for @loopEmotionPrompt.
  ///
  /// In en, this message translates to:
  /// **'What emotion is present?'**
  String get loopEmotionPrompt;

  /// No description provided for @loopSentencePrompt.
  ///
  /// In en, this message translates to:
  /// **'Complete this sentence:'**
  String get loopSentencePrompt;

  /// No description provided for @loopSentenceHint.
  ///
  /// In en, this message translates to:
  /// **'I keep replaying this because...'**
  String get loopSentenceHint;

  /// No description provided for @loopResponsibilityPrompt.
  ///
  /// In en, this message translates to:
  /// **'Is this about what YOU did or what SOMEONE ELSE did?'**
  String get loopResponsibilityPrompt;

  /// No description provided for @loopChoiceMe.
  ///
  /// In en, this message translates to:
  /// **'What I did'**
  String get loopChoiceMe;

  /// No description provided for @loopChoiceThem.
  ///
  /// In en, this message translates to:
  /// **'What they did'**
  String get loopChoiceThem;

  /// No description provided for @loopEventHint.
  ///
  /// In en, this message translates to:
  /// **'Example: The presentation I did yesterday...'**
  String get loopEventHint;

  /// No description provided for @loopPainHint.
  ///
  /// In en, this message translates to:
  /// **'Write the line or moment that keeps coming back...'**
  String get loopPainHint;

  /// No description provided for @loopStoryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. \'They think I\'m incompetent\''**
  String get loopStoryHint;

  /// No description provided for @evidenceFor.
  ///
  /// In en, this message translates to:
  /// **'Evidence FOR this story'**
  String get evidenceFor;

  /// No description provided for @evidenceAgainst.
  ///
  /// In en, this message translates to:
  /// **'Evidence AGAINST this story'**
  String get evidenceAgainst;

  /// No description provided for @kindStoryPrompt.
  ///
  /// In en, this message translates to:
  /// **'You\'re allowed to hold a kinder explanation.'**
  String get kindStoryPrompt;

  /// No description provided for @kindStoryHint.
  ///
  /// In en, this message translates to:
  /// **'Write one kinder explanation...'**
  String get kindStoryHint;

  /// No description provided for @actionIdea.
  ///
  /// In en, this message translates to:
  /// **'Action idea:'**
  String get actionIdea;

  /// No description provided for @loopActionPreset.
  ///
  /// In en, this message translates to:
  /// **'Remind yourself of this kinder story once today if the loop comes back.'**
  String get loopActionPreset;

  /// No description provided for @loopFinishSnack.
  ///
  /// In en, this message translates to:
  /// **'Loop Interrupted! Great job. ✨'**
  String get loopFinishSnack;

  /// No description provided for @decisionTitle1.
  ///
  /// In en, this message translates to:
  /// **'What\'s creating the stuck feeling?'**
  String get decisionTitle1;

  /// No description provided for @decisionTitle2.
  ///
  /// In en, this message translates to:
  /// **'What decision are you stuck on?'**
  String get decisionTitle2;

  /// No description provided for @decisionTitle3.
  ///
  /// In en, this message translates to:
  /// **'How much will this matter in 1 year?'**
  String get decisionTitle3;

  /// No description provided for @decisionTitle4.
  ///
  /// In en, this message translates to:
  /// **'What are you afraid will happen?'**
  String get decisionTitle4;

  /// No description provided for @decisionTitle5.
  ///
  /// In en, this message translates to:
  /// **'If a friend had this exact problem...'**
  String get decisionTitle5;

  /// No description provided for @decisionTitle6.
  ///
  /// In en, this message translates to:
  /// **'Let\'s pick one small next step'**
  String get decisionTitle6;

  /// No description provided for @decisionBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., chest, stomach, head, throat...'**
  String get decisionBodyHint;

  /// No description provided for @decisionStuckPrompt.
  ///
  /// In en, this message translates to:
  /// **'Where do you feel the stuck-ness?'**
  String get decisionStuckPrompt;

  /// No description provided for @decisionSentenceHint.
  ///
  /// In en, this message translates to:
  /// **'I can\'t decide because...'**
  String get decisionSentenceHint;

  /// No description provided for @decisionTypePrompt.
  ///
  /// In en, this message translates to:
  /// **'Are you afraid of the WRONG choice or of MAKING a choice?'**
  String get decisionTypePrompt;

  /// No description provided for @decisionTypeWrong.
  ///
  /// In en, this message translates to:
  /// **'WRONG choice'**
  String get decisionTypeWrong;

  /// No description provided for @decisionTypeMaking.
  ///
  /// In en, this message translates to:
  /// **'MAKING choice'**
  String get decisionTypeMaking;

  /// No description provided for @decisionInputHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Should I accept this job offer?'**
  String get decisionInputHint;

  /// No description provided for @decisionStrategyBtn.
  ///
  /// In en, this message translates to:
  /// **'I\'m stuck - Give me a strategy'**
  String get decisionStrategyBtn;

  /// No description provided for @decisionScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get decisionScore;

  /// No description provided for @decisionScoreLow.
  ///
  /// In en, this message translates to:
  /// **'1 = Forget it'**
  String get decisionScoreLow;

  /// No description provided for @decisionScoreHigh.
  ///
  /// In en, this message translates to:
  /// **'10 = Life-changing'**
  String get decisionScoreHigh;

  /// No description provided for @decisionLowStakesTitle.
  ///
  /// In en, this message translates to:
  /// **'Low stakes? Skip the analysis!'**
  String get decisionLowStakesTitle;

  /// No description provided for @decisionFlipCoin.
  ///
  /// In en, this message translates to:
  /// **'Flip Coin'**
  String get decisionFlipCoin;

  /// No description provided for @decisionTimer.
  ///
  /// In en, this message translates to:
  /// **'2-Min Timer'**
  String get decisionTimer;

  /// No description provided for @decisionFearHint.
  ///
  /// In en, this message translates to:
  /// **'Write your main fear here...'**
  String get decisionFearHint;

  /// No description provided for @decisionFriendPrompt.
  ///
  /// In en, this message translates to:
  /// **'If your close friend told you this story, what would you tell them?'**
  String get decisionFriendPrompt;

  /// No description provided for @decisionFriendHint.
  ///
  /// In en, this message translates to:
  /// **'I\'d tell them...'**
  String get decisionFriendHint;

  /// No description provided for @decisionMicroAction.
  ///
  /// In en, this message translates to:
  /// **'Suggested Micro-Action:'**
  String get decisionMicroAction;

  /// No description provided for @decisionLowStakesProposal.
  ///
  /// In en, this message translates to:
  /// **'This seems relatively low stakes. Try making a choice within the next 24 hours and see how it feels.'**
  String get decisionLowStakesProposal;

  /// No description provided for @decisionHighStakesProposal.
  ///
  /// In en, this message translates to:
  /// **'Set a decision deadline (e.g., tomorrow evening at 8pm).'**
  String get decisionHighStakesProposal;

  /// No description provided for @strategyTitle.
  ///
  /// In en, this message translates to:
  /// **'Try this perspective'**
  String get strategyTitle;

  /// No description provided for @emotionRegretful.
  ///
  /// In en, this message translates to:
  /// **'Regretful'**
  String get emotionRegretful;

  /// No description provided for @emotionAshamed.
  ///
  /// In en, this message translates to:
  /// **'Ashamed'**
  String get emotionAshamed;

  /// No description provided for @emotionAngry.
  ///
  /// In en, this message translates to:
  /// **'Angry'**
  String get emotionAngry;

  /// No description provided for @emotionHurt.
  ///
  /// In en, this message translates to:
  /// **'Hurt'**
  String get emotionHurt;

  /// No description provided for @emotionEmbarrassed.
  ///
  /// In en, this message translates to:
  /// **'Embarrassed'**
  String get emotionEmbarrassed;

  /// No description provided for @emotionConfused.
  ///
  /// In en, this message translates to:
  /// **'Confused'**
  String get emotionConfused;

  /// No description provided for @emotionTorn.
  ///
  /// In en, this message translates to:
  /// **'Torn'**
  String get emotionTorn;

  /// No description provided for @emotionPressured.
  ///
  /// In en, this message translates to:
  /// **'Pressured'**
  String get emotionPressured;

  /// No description provided for @emotionAfraid.
  ///
  /// In en, this message translates to:
  /// **'Afraid'**
  String get emotionAfraid;

  /// No description provided for @emotionParalyzed.
  ///
  /// In en, this message translates to:
  /// **'Paralyzed'**
  String get emotionParalyzed;

  /// No description provided for @strategy1.
  ///
  /// In en, this message translates to:
  /// **'If you had to decide in 5 seconds, what would you pick?'**
  String get strategy1;

  /// No description provided for @strategy2.
  ///
  /// In en, this message translates to:
  /// **'Flip a coin. If you\'re disappointed with the result, choose the other one.'**
  String get strategy2;

  /// No description provided for @strategy3.
  ///
  /// In en, this message translates to:
  /// **'What would the most courageous version of yourself do?'**
  String get strategy3;

  /// No description provided for @strategy4.
  ///
  /// In en, this message translates to:
  /// **'Sleep on it. If it\'s still unclear tomorrow morning, choose the path of least resistance.'**
  String get strategy4;

  /// No description provided for @strategy5.
  ///
  /// In en, this message translates to:
  /// **'Ask a friend who usually disagrees with you.'**
  String get strategy5;

  /// No description provided for @strategy6.
  ///
  /// In en, this message translates to:
  /// **'Pretend you\'ve already made the decision. How does your body feel?'**
  String get strategy6;

  /// No description provided for @strategy7.
  ///
  /// In en, this message translates to:
  /// **'What is the cost of doing nothing?'**
  String get strategy7;

  /// No description provided for @quickToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Decision Tools'**
  String get quickToolsTitle;

  /// No description provided for @tabCoinFlip.
  ///
  /// In en, this message translates to:
  /// **'Coin Flip'**
  String get tabCoinFlip;

  /// No description provided for @tabTimer.
  ///
  /// In en, this message translates to:
  /// **'2-Min Think'**
  String get tabTimer;

  /// No description provided for @coinHeads.
  ///
  /// In en, this message translates to:
  /// **'HEADS'**
  String get coinHeads;

  /// No description provided for @coinTails.
  ///
  /// In en, this message translates to:
  /// **'TAILS'**
  String get coinTails;

  /// No description provided for @tapToFlip.
  ///
  /// In en, this message translates to:
  /// **'Tap to flip'**
  String get tapToFlip;

  /// No description provided for @flipCoinBtn.
  ///
  /// In en, this message translates to:
  /// **'Flip Coin'**
  String get flipCoinBtn;

  /// No description provided for @timerInstruction.
  ///
  /// In en, this message translates to:
  /// **'Take 2 minutes to think clearly.\nNo rushing.'**
  String get timerInstruction;

  /// No description provided for @overwhelmedTitle1.
  ///
  /// In en, this message translates to:
  /// **'Let\'s find what\'s weighing on you'**
  String get overwhelmedTitle1;

  /// No description provided for @overwhelmedBodyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Where do you feel this in your body?'**
  String get overwhelmedBodyPrompt;

  /// No description provided for @overwhelmedBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., chest, stomach, head, shoulders...'**
  String get overwhelmedBodyHint;

  /// No description provided for @overwhelmedSentenceHint.
  ///
  /// In en, this message translates to:
  /// **'I feel overwhelmed because...'**
  String get overwhelmedSentenceHint;

  /// No description provided for @overwhelmedTypePrompt.
  ///
  /// In en, this message translates to:
  /// **'Is this about something you need to DO or something you\'re WORRIED about?'**
  String get overwhelmedTypePrompt;

  /// No description provided for @overwhelmedTypeDo.
  ///
  /// In en, this message translates to:
  /// **'DO'**
  String get overwhelmedTypeDo;

  /// No description provided for @overwhelmedTypeWorry.
  ///
  /// In en, this message translates to:
  /// **'WORRIED'**
  String get overwhelmedTypeWorry;

  /// No description provided for @overwhelmedTitle2.
  ///
  /// In en, this message translates to:
  /// **'Put everything on your mind here'**
  String get overwhelmedTitle2;

  /// No description provided for @overwhelmedDumpHint.
  ///
  /// In en, this message translates to:
  /// **'Finish report\nReply to Alex\nMoney worries...'**
  String get overwhelmedDumpHint;

  /// No description provided for @overwhelmedTitle3.
  ///
  /// In en, this message translates to:
  /// **'Let\'s sort this mess a bit'**
  String get overwhelmedTitle3;

  /// No description provided for @overwhelmedSortToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get overwhelmedSortToday;

  /// No description provided for @overwhelmedSortLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get overwhelmedSortLater;

  /// No description provided for @overwhelmedSortControl.
  ///
  /// In en, this message translates to:
  /// **'No Control'**
  String get overwhelmedSortControl;

  /// No description provided for @overwhelmedTitle4.
  ///
  /// In en, this message translates to:
  /// **'If you could only do one thing today...'**
  String get overwhelmedTitle4;

  /// No description provided for @overwhelmedNoTasks.
  ///
  /// In en, this message translates to:
  /// **'You have a light day! Skip to next.'**
  String get overwhelmedNoTasks;

  /// No description provided for @overwhelmedTitle5.
  ///
  /// In en, this message translates to:
  /// **'Shrink it down'**
  String get overwhelmedTitle5;

  /// No description provided for @overwhelmedTinyHint.
  ///
  /// In en, this message translates to:
  /// **'What is the tiniest version (10-15 mins)?'**
  String get overwhelmedTinyHint;

  /// No description provided for @overwhelmedTitle6.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your focus for now'**
  String get overwhelmedTitle6;

  /// No description provided for @overwhelmedRecapFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get overwhelmedRecapFocus;

  /// No description provided for @overwhelmedRecapTiny.
  ///
  /// In en, this message translates to:
  /// **'Tiny Version'**
  String get overwhelmedRecapTiny;

  /// No description provided for @overwhelmedAction.
  ///
  /// In en, this message translates to:
  /// **'Action:'**
  String get overwhelmedAction;

  /// No description provided for @overwhelmedSnack.
  ///
  /// In en, this message translates to:
  /// **'One thing at a time. 💜'**
  String get overwhelmedSnack;

  /// No description provided for @overwhelmedTinyAction.
  ///
  /// In en, this message translates to:
  /// **'Try the tiny version of this task for 10 minutes. You can stop after that.'**
  String get overwhelmedTinyAction;

  /// No description provided for @worstCaseTitle1.
  ///
  /// In en, this message translates to:
  /// **'What fear is running the show?'**
  String get worstCaseTitle1;

  /// No description provided for @worstCaseBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., chest, stomach, throat, everywhere...'**
  String get worstCaseBodyHint;

  /// No description provided for @worstCaseSentenceHint.
  ///
  /// In en, this message translates to:
  /// **'What I\'m most afraid of is...'**
  String get worstCaseSentenceHint;

  /// No description provided for @worstCaseTypePrompt.
  ///
  /// In en, this message translates to:
  /// **'Is this fear about SOMETHING SPECIFIC or is it FREE-FLOATING?'**
  String get worstCaseTypePrompt;

  /// No description provided for @worstCaseTypeSpecific.
  ///
  /// In en, this message translates to:
  /// **'SPECIFIC'**
  String get worstCaseTypeSpecific;

  /// No description provided for @worstCaseTypeFloating.
  ///
  /// In en, this message translates to:
  /// **'FREE-FLOATING'**
  String get worstCaseTypeFloating;

  /// No description provided for @worstCaseTitle2.
  ///
  /// In en, this message translates to:
  /// **'What situation are you worried about?'**
  String get worstCaseTitle2;

  /// No description provided for @worstCaseSitHint.
  ///
  /// In en, this message translates to:
  /// **'Example: A big meeting next week...'**
  String get worstCaseSitHint;

  /// No description provided for @worstCaseTitle3.
  ///
  /// In en, this message translates to:
  /// **'What\'s the worst-case you\'re imagining?'**
  String get worstCaseTitle3;

  /// No description provided for @worstCaseHint.
  ///
  /// In en, this message translates to:
  /// **'The version your anxiety keeps replaying...'**
  String get worstCaseHint;

  /// No description provided for @worstCaseTitle4.
  ///
  /// In en, this message translates to:
  /// **'How likely + Coping Plan'**
  String get worstCaseTitle4;

  /// No description provided for @worstCaseLikelyPrompt.
  ///
  /// In en, this message translates to:
  /// **'How likely is that worst-case?'**
  String get worstCaseLikelyPrompt;

  /// No description provided for @worstCaseCopingHint.
  ///
  /// In en, this message translates to:
  /// **'If it DID happen, how would you handle it?'**
  String get worstCaseCopingHint;

  /// No description provided for @worstCaseTitle5.
  ///
  /// In en, this message translates to:
  /// **'What\'s a more realistic outcome?'**
  String get worstCaseTitle5;

  /// No description provided for @worstCaseRealHint.
  ///
  /// In en, this message translates to:
  /// **'What usually happens?'**
  String get worstCaseRealHint;

  /// No description provided for @worstCaseTitle6.
  ///
  /// In en, this message translates to:
  /// **'A small step to feel more prepared'**
  String get worstCaseTitle6;

  /// No description provided for @worstCaseTodayHint.
  ///
  /// In en, this message translates to:
  /// **'One tiny thing you can do today...'**
  String get worstCaseTodayHint;

  /// No description provided for @worstCaseRecap.
  ///
  /// In en, this message translates to:
  /// **'Recap:'**
  String get worstCaseRecap;

  /// No description provided for @worstCaseRecapReal.
  ///
  /// In en, this message translates to:
  /// **'Realistic:'**
  String get worstCaseRecapReal;

  /// No description provided for @worstCaseRecapCoping.
  ///
  /// In en, this message translates to:
  /// **'Coping:'**
  String get worstCaseRecapCoping;

  /// No description provided for @worstCaseSnack.
  ///
  /// In en, this message translates to:
  /// **'You are prepared! ✨'**
  String get worstCaseSnack;

  /// No description provided for @onboardingStep0.
  ///
  /// In en, this message translates to:
  /// **'Hi there.'**
  String get onboardingStep0;

  /// No description provided for @onboardingStep0Sub.
  ///
  /// In en, this message translates to:
  /// **'I\'m here to help you untangle your thoughts and find clarity.'**
  String get onboardingStep0Sub;

  /// No description provided for @onboardingStep1.
  ///
  /// In en, this message translates to:
  /// **'What should I call you?'**
  String get onboardingStep1;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingStep2.
  ///
  /// In en, this message translates to:
  /// **'How are things lately?'**
  String get onboardingStep2;

  /// No description provided for @onboardingVibeGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get onboardingVibeGood;

  /// No description provided for @onboardingVibeStressed.
  ///
  /// In en, this message translates to:
  /// **'Stressed'**
  String get onboardingVibeStressed;

  /// No description provided for @onboardingVibeOverwhelmed.
  ///
  /// In en, this message translates to:
  /// **'Overwhelmed'**
  String get onboardingVibeOverwhelmed;

  /// No description provided for @onboardingVibeNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get onboardingVibeNeutral;

  /// No description provided for @onboardingBtnContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingBtnContinue;

  /// No description provided for @onboardingBtnGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Go'**
  String get onboardingBtnGo;

  /// No description provided for @calmResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Calm Reset'**
  String get calmResetTitle;

  /// No description provided for @calmResetInstruction.
  ///
  /// In en, this message translates to:
  /// **'Focus on your breath while you listen.\nInhale deeply, exhale slowly.'**
  String get calmResetInstruction;

  /// No description provided for @calmResetBreathe.
  ///
  /// In en, this message translates to:
  /// **'Breathe...'**
  String get calmResetBreathe;

  /// No description provided for @calmResetPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get calmResetPaused;

  /// No description provided for @calmResetSnack.
  ///
  /// In en, this message translates to:
  /// **'Session Complete. Namaste. 🙏'**
  String get calmResetSnack;

  /// No description provided for @logMomentTitle.
  ///
  /// In en, this message translates to:
  /// **'Log a Moment'**
  String get logMomentTitle;

  /// No description provided for @logMomentFeeling.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get logMomentFeeling;

  /// No description provided for @logMomentHappening.
  ///
  /// In en, this message translates to:
  /// **'What\'s happening?'**
  String get logMomentHappening;

  /// No description provided for @logMomentHint.
  ///
  /// In en, this message translates to:
  /// **'Briefly note down what\'s on your mind...'**
  String get logMomentHint;

  /// No description provided for @logMomentSave.
  ///
  /// In en, this message translates to:
  /// **'Save Entry'**
  String get logMomentSave;

  /// No description provided for @logMomentSnack.
  ///
  /// In en, this message translates to:
  /// **'Moment logged. 📝'**
  String get logMomentSnack;

  /// No description provided for @moodGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get moodGreat;

  /// No description provided for @moodNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get moodNeutral;

  /// No description provided for @moodAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get moodAnxious;

  /// No description provided for @moodTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get moodTired;

  /// No description provided for @moodAngry.
  ///
  /// In en, this message translates to:
  /// **'Angry'**
  String get moodAngry;

  /// No description provided for @sosTitle.
  ///
  /// In en, this message translates to:
  /// **'SOS • Step {step} of {total}'**
  String sosTitle(Object step, Object total);

  /// No description provided for @sosDiscoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s check in first'**
  String get sosDiscoveryTitle;

  /// No description provided for @sosBodyPrompt.
  ///
  /// In en, this message translates to:
  /// **'What sensations do you notice?'**
  String get sosBodyPrompt;

  /// No description provided for @sosBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., racing heart, tight chest, shaking, numb...'**
  String get sosBodyHint;

  /// No description provided for @sosIntensityPrompt.
  ///
  /// In en, this message translates to:
  /// **'How intense is this feeling right now?'**
  String get sosIntensityPrompt;

  /// No description provided for @sosIntensityMild.
  ///
  /// In en, this message translates to:
  /// **'1 = Mild'**
  String get sosIntensityMild;

  /// No description provided for @sosIntensityExtreme.
  ///
  /// In en, this message translates to:
  /// **'10 = Extreme'**
  String get sosIntensityExtreme;

  /// No description provided for @sosEmotionPrompt.
  ///
  /// In en, this message translates to:
  /// **'What emotion is present?'**
  String get sosEmotionPrompt;

  /// No description provided for @sosTriggerPrompt.
  ///
  /// In en, this message translates to:
  /// **'Can you name ONE thing that triggered this, or did it come out of nowhere?'**
  String get sosTriggerPrompt;

  /// No description provided for @sosTriggerHint.
  ///
  /// In en, this message translates to:
  /// **'Optional - or just write \'nowhere\''**
  String get sosTriggerHint;

  /// No description provided for @sosBreathTitle.
  ///
  /// In en, this message translates to:
  /// **'Let’s breathe together'**
  String get sosBreathTitle;

  /// No description provided for @sosBreathInstruct.
  ///
  /// In en, this message translates to:
  /// **'Follow the circle to center your mind.'**
  String get sosBreathInstruct;

  /// No description provided for @sosBreathSub.
  ///
  /// In en, this message translates to:
  /// **'Try at least 3 slow breaths before continuing.'**
  String get sosBreathSub;

  /// No description provided for @sosGroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Look around for a moment'**
  String get sosGroundTitle;

  /// No description provided for @sosGroundInstruct.
  ///
  /// In en, this message translates to:
  /// **'Name what your senses notice. You can just think it, or type it if that helps.'**
  String get sosGroundInstruct;

  /// No description provided for @sosGroundSee.
  ///
  /// In en, this message translates to:
  /// **'3 things you can see'**
  String get sosGroundSee;

  /// No description provided for @sosGroundSeeHint.
  ///
  /// In en, this message translates to:
  /// **'Optional – e.g. the wall, your hands, a plant...'**
  String get sosGroundSeeHint;

  /// No description provided for @sosGroundFeel.
  ///
  /// In en, this message translates to:
  /// **'2 things you can feel'**
  String get sosGroundFeel;

  /// No description provided for @sosGroundFeelHint.
  ///
  /// In en, this message translates to:
  /// **'Optional – e.g. feet on floor, fabric...'**
  String get sosGroundFeelHint;

  /// No description provided for @sosGroundHear.
  ///
  /// In en, this message translates to:
  /// **'1 thing you can hear'**
  String get sosGroundHear;

  /// No description provided for @sosGroundHearHint.
  ///
  /// In en, this message translates to:
  /// **'Optional – e.g. fan, traffic...'**
  String get sosGroundHearHint;

  /// No description provided for @sosAnchorTitle.
  ///
  /// In en, this message translates to:
  /// **'You’re allowed to slow down'**
  String get sosAnchorTitle;

  /// No description provided for @sosAnchorText.
  ///
  /// In en, this message translates to:
  /// **'You’ve had thoughts like this before, and you’re still here.\nIt makes sense that your mind is loud right now.'**
  String get sosAnchorText;

  /// No description provided for @sosAnchorQuote.
  ///
  /// In en, this message translates to:
  /// **'You don’t have to solve everything in this moment.\nThe goal is just to feel a little safer and clearer than a minute ago.'**
  String get sosAnchorQuote;

  /// No description provided for @sosNextPrompt.
  ///
  /// In en, this message translates to:
  /// **'What would you like to do next?'**
  String get sosNextPrompt;

  /// No description provided for @sosChoiceHome.
  ///
  /// In en, this message translates to:
  /// **'I’m okay for now – take me home'**
  String get sosChoiceHome;

  /// No description provided for @sosChoiceProcess.
  ///
  /// In en, this message translates to:
  /// **'I want to process what’s on my mind'**
  String get sosChoiceProcess;

  /// No description provided for @btnSkipBreath.
  ///
  /// In en, this message translates to:
  /// **'Skip to breathing'**
  String get btnSkipBreath;

  /// No description provided for @emergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Support'**
  String get emergencyTitle;

  /// No description provided for @emergencyWarning.
  ///
  /// In en, this message translates to:
  /// **'If you are in immediate danger, please call emergency services immediately.'**
  String get emergencyWarning;

  /// No description provided for @emergencyServices.
  ///
  /// In en, this message translates to:
  /// **'Emergency Services'**
  String get emergencyServices;

  /// No description provided for @emergencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Immediate help'**
  String get emergencyHelp;

  /// No description provided for @emergencySuicide.
  ///
  /// In en, this message translates to:
  /// **'Suicide & Crisis Lifeline'**
  String get emergencySuicide;

  /// No description provided for @emergencyConfidential.
  ///
  /// In en, this message translates to:
  /// **'Confidential support 24/7'**
  String get emergencyConfidential;

  /// No description provided for @emergencyCrisisText.
  ///
  /// In en, this message translates to:
  /// **'Crisis Text Line'**
  String get emergencyCrisisText;

  /// No description provided for @emergencyTextSupport.
  ///
  /// In en, this message translates to:
  /// **'Text-based support'**
  String get emergencyTextSupport;

  /// No description provided for @btnClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get btnClose;

  /// No description provided for @sosMoodPanicked.
  ///
  /// In en, this message translates to:
  /// **'Panicked'**
  String get sosMoodPanicked;

  /// No description provided for @sosMoodOverwhelmed.
  ///
  /// In en, this message translates to:
  /// **'Overwhelmed'**
  String get sosMoodOverwhelmed;

  /// No description provided for @sosMoodNumb.
  ///
  /// In en, this message translates to:
  /// **'Numb'**
  String get sosMoodNumb;

  /// No description provided for @sosMoodSpiraling.
  ///
  /// In en, this message translates to:
  /// **'Spiraling'**
  String get sosMoodSpiraling;

  /// No description provided for @sosMoodCantBreathe.
  ///
  /// In en, this message translates to:
  /// **'Can\'t breathe'**
  String get sosMoodCantBreathe;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @homeScoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Overall Score'**
  String get homeScoreTitle;

  /// No description provided for @homeScoreGreat.
  ///
  /// In en, this message translates to:
  /// **'You are doing Great!'**
  String get homeScoreGreat;

  /// No description provided for @breathInhale.
  ///
  /// In en, this message translates to:
  /// **'Inhale'**
  String get breathInhale;

  /// No description provided for @breathHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get breathHold;

  /// No description provided for @breathExhale.
  ///
  /// In en, this message translates to:
  /// **'Exhale'**
  String get breathExhale;

  /// No description provided for @breathPatternBox.
  ///
  /// In en, this message translates to:
  /// **'Box (4-4-4-4)'**
  String get breathPatternBox;

  /// No description provided for @breathPatternRelax.
  ///
  /// In en, this message translates to:
  /// **'Relax (4-7-8)'**
  String get breathPatternRelax;

  /// No description provided for @breathPatternBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance (4-4)'**
  String get breathPatternBalance;

  /// No description provided for @breathWhiteNoiseOn.
  ///
  /// In en, this message translates to:
  /// **'White Noise On'**
  String get breathWhiteNoiseOn;

  /// No description provided for @breathWhiteNoiseAdd.
  ///
  /// In en, this message translates to:
  /// **'Add White Noise'**
  String get breathWhiteNoiseAdd;

  /// No description provided for @goalRunFlow.
  ///
  /// In en, this message translates to:
  /// **'Run flow instead of doomscrolling'**
  String get goalRunFlow;

  /// No description provided for @goalCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in after work'**
  String get goalCheckIn;

  /// No description provided for @goalBeKinder.
  ///
  /// In en, this message translates to:
  /// **'Be kinder to myself'**
  String get goalBeKinder;

  /// No description provided for @taskDrinkWater.
  ///
  /// In en, this message translates to:
  /// **'Drink a glass of water'**
  String get taskDrinkWater;

  /// No description provided for @taskDeepBreath.
  ///
  /// In en, this message translates to:
  /// **'Take 3 deep breaths'**
  String get taskDeepBreath;

  /// No description provided for @taskOutside.
  ///
  /// In en, this message translates to:
  /// **'Step outside for fresh air'**
  String get taskOutside;

  /// No description provided for @taskStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch for 2 minutes'**
  String get taskStretch;

  /// No description provided for @taskGratitude.
  ///
  /// In en, this message translates to:
  /// **'Write down one gratitude'**
  String get taskGratitude;

  /// No description provided for @taskPhoneAway.
  ///
  /// In en, this message translates to:
  /// **'Put phone away for 15 mins'**
  String get taskPhoneAway;

  /// No description provided for @taskSong.
  ///
  /// In en, this message translates to:
  /// **'Listen to a favorite song'**
  String get taskSong;

  /// No description provided for @taskTidy.
  ///
  /// In en, this message translates to:
  /// **'Tidy one small surface'**
  String get taskTidy;

  /// No description provided for @taskCompliment.
  ///
  /// In en, this message translates to:
  /// **'Compliment yourself'**
  String get taskCompliment;

  /// No description provided for @taskWindow.
  ///
  /// In en, this message translates to:
  /// **'Look out the window'**
  String get taskWindow;

  /// No description provided for @target3xWeek.
  ///
  /// In en, this message translates to:
  /// **'3x / week'**
  String get target3xWeek;

  /// No description provided for @target5xWeek.
  ///
  /// In en, this message translates to:
  /// **'5x / week'**
  String get target5xWeek;

  /// No description provided for @targetDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get targetDaily;

  /// No description provided for @heatmapConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get heatmapConsistency;

  /// No description provided for @heatmapLast4Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 4 Weeks'**
  String get heatmapLast4Weeks;

  /// No description provided for @decisionSituationTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s set the stage'**
  String get decisionSituationTitle;

  /// No description provided for @decisionSituationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Describe the situation or trigger event.'**
  String get decisionSituationPrompt;

  /// No description provided for @decisionSituationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., I received a criticizing email...'**
  String get decisionSituationHint;

  /// No description provided for @decisionEmotionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Emotional Mind'**
  String get decisionEmotionalTitle;

  /// No description provided for @decisionEmotionalPrompt.
  ///
  /// In en, this message translates to:
  /// **'Driven by feelings, wants, and mood.'**
  String get decisionEmotionalPrompt;

  /// No description provided for @decisionEmotionalExample.
  ///
  /// In en, this message translates to:
  /// **'Example: \"I want to reply instantly and tell them they are wrong!\"'**
  String get decisionEmotionalExample;

  /// No description provided for @decisionEmotionalHint.
  ///
  /// In en, this message translates to:
  /// **'What is your heart pushing you to do?'**
  String get decisionEmotionalHint;

  /// No description provided for @decisionLogicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Rational Mind'**
  String get decisionLogicalTitle;

  /// No description provided for @decisionLogicalPrompt.
  ///
  /// In en, this message translates to:
  /// **'Driven by facts, logic, and pragmatism.'**
  String get decisionLogicalPrompt;

  /// No description provided for @decisionLogicalExample.
  ///
  /// In en, this message translates to:
  /// **'Example: \"If I reply angrily, I might lose my job. I need this income.\"'**
  String get decisionLogicalExample;

  /// No description provided for @decisionLogicalHint.
  ///
  /// In en, this message translates to:
  /// **'What does the cold hard logic say?'**
  String get decisionLogicalHint;

  /// No description provided for @decisionWiseTitle.
  ///
  /// In en, this message translates to:
  /// **'Wise Mind'**
  String get decisionWiseTitle;

  /// No description provided for @decisionWisePrompt.
  ///
  /// In en, this message translates to:
  /// **'The balance between Head and Heart.'**
  String get decisionWisePrompt;

  /// No description provided for @decisionWiseExample.
  ///
  /// In en, this message translates to:
  /// **'Example: \"I will write a draft to vent, sleep on it, and send a professional reply tomorrow.\"'**
  String get decisionWiseExample;

  /// No description provided for @decisionWiseHint.
  ///
  /// In en, this message translates to:
  /// **'What is the balanced way forward?'**
  String get decisionWiseHint;

  /// No description provided for @decisionHeadCheckPrompt.
  ///
  /// In en, this message translates to:
  /// **'What\'s going inside your head right now? And about what?'**
  String get decisionHeadCheckPrompt;

  /// No description provided for @decisionHeadCheckHint.
  ///
  /// In en, this message translates to:
  /// **'I\'m thinking about...'**
  String get decisionHeadCheckHint;

  /// No description provided for @safetyTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Plan'**
  String get safetyTitle;

  /// No description provided for @safetyWarningSigns.
  ///
  /// In en, this message translates to:
  /// **'1. Warning Signs'**
  String get safetyWarningSigns;

  /// No description provided for @safetyWarningContent.
  ///
  /// In en, this message translates to:
  /// **'What indicates a crisis may be developing?'**
  String get safetyWarningContent;

  /// No description provided for @safetyCopingStrategies.
  ///
  /// In en, this message translates to:
  /// **'2. Internal Coping Strategies'**
  String get safetyCopingStrategies;

  /// No description provided for @safetyCopingContent.
  ///
  /// In en, this message translates to:
  /// **'Things to accept for distraction without contacting others.'**
  String get safetyCopingContent;

  /// No description provided for @safetySocialSettings.
  ///
  /// In en, this message translates to:
  /// **'3. People & Social Settings'**
  String get safetySocialSettings;

  /// No description provided for @safetySocialContent.
  ///
  /// In en, this message translates to:
  /// **'Distractions created by being around others.'**
  String get safetySocialContent;

  /// No description provided for @safetyPeopleHelp.
  ///
  /// In en, this message translates to:
  /// **'4. People for Help'**
  String get safetyPeopleHelp;

  /// No description provided for @safetyPeopleContent.
  ///
  /// In en, this message translates to:
  /// **'People I can ask for help during a crisis.'**
  String get safetyPeopleContent;

  /// No description provided for @safetyProfessionals.
  ///
  /// In en, this message translates to:
  /// **'5. Professionals / Agencies'**
  String get safetyProfessionals;

  /// No description provided for @safetyProfessionalsContent.
  ///
  /// In en, this message translates to:
  /// **'Professional resources available 24/7.'**
  String get safetyProfessionalsContent;

  /// No description provided for @safetyEnvironment.
  ///
  /// In en, this message translates to:
  /// **'6. Making Environmental Safe'**
  String get safetyEnvironment;

  /// No description provided for @safetyEnvironmentContent.
  ///
  /// In en, this message translates to:
  /// **'Steps to remove hazards.'**
  String get safetyEnvironmentContent;

  /// No description provided for @safetySuggRacing.
  ///
  /// In en, this message translates to:
  /// **'Racing thoughts or inability to focus'**
  String get safetySuggRacing;

  /// No description provided for @safetySuggAngry.
  ///
  /// In en, this message translates to:
  /// **'Extreme irritability or anger'**
  String get safetySuggAngry;

  /// No description provided for @safetySuggIsolate.
  ///
  /// In en, this message translates to:
  /// **'Urge to isolate or withdraw'**
  String get safetySuggIsolate;

  /// No description provided for @safetySuggSleep.
  ///
  /// In en, this message translates to:
  /// **'Changes in sleep or appetite'**
  String get safetySuggSleep;

  /// No description provided for @safetySuggHopeless.
  ///
  /// In en, this message translates to:
  /// **'Feeling hopeless or trapped'**
  String get safetySuggHopeless;

  /// No description provided for @safetySuggBreathing.
  ///
  /// In en, this message translates to:
  /// **'Practice 4-7-8 breathing'**
  String get safetySuggBreathing;

  /// No description provided for @safetySuggWater.
  ///
  /// In en, this message translates to:
  /// **'Splash cold water on face (T.I.P skill)'**
  String get safetySuggWater;

  /// No description provided for @safetySuggMusic.
  ///
  /// In en, this message translates to:
  /// **'Listen to calming music or nature sounds'**
  String get safetySuggMusic;

  /// No description provided for @safetySuggWalk.
  ///
  /// In en, this message translates to:
  /// **'Go for a walk or do intense exercise'**
  String get safetySuggWalk;

  /// No description provided for @safetySuggGame.
  ///
  /// In en, this message translates to:
  /// **'Play a game (Bubble Pop, Word Search)'**
  String get safetySuggGame;

  /// No description provided for @safetySuggCoffee.
  ///
  /// In en, this message translates to:
  /// **'Go to a coffee shop or park'**
  String get safetySuggCoffee;

  /// No description provided for @safetySuggLibrary.
  ///
  /// In en, this message translates to:
  /// **'Visit a library or bookstore'**
  String get safetySuggLibrary;

  /// No description provided for @safetySuggFamily.
  ///
  /// In en, this message translates to:
  /// **'Call a family member just to chat'**
  String get safetySuggFamily;

  /// No description provided for @safetySuggPublic.
  ///
  /// In en, this message translates to:
  /// **'Sit in a public place with people'**
  String get safetySuggPublic;

  /// No description provided for @safetySuggPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner / Spouse'**
  String get safetySuggPartner;

  /// No description provided for @safetySuggFriend.
  ///
  /// In en, this message translates to:
  /// **'Best Friend'**
  String get safetySuggFriend;

  /// No description provided for @safetySuggParent.
  ///
  /// In en, this message translates to:
  /// **'Parent or Sibling'**
  String get safetySuggParent;

  /// No description provided for @safetySuggColleague.
  ///
  /// In en, this message translates to:
  /// **'Trusted Colleague'**
  String get safetySuggColleague;

  /// No description provided for @safetySuggGroup.
  ///
  /// In en, this message translates to:
  /// **'Support Group Member'**
  String get safetySuggGroup;

  /// No description provided for @safetySuggTherapist.
  ///
  /// In en, this message translates to:
  /// **'Therapist / Psychiatrist'**
  String get safetySuggTherapist;

  /// No description provided for @safetySuggER.
  ///
  /// In en, this message translates to:
  /// **'Local Emergency Room'**
  String get safetySuggER;

  /// No description provided for @safetySuggHotline.
  ///
  /// In en, this message translates to:
  /// **'Crisis Hotline (988)'**
  String get safetySuggHotline;

  /// No description provided for @safetySuggEMS.
  ///
  /// In en, this message translates to:
  /// **'Emergency Services (911/999)'**
  String get safetySuggEMS;

  /// No description provided for @safetySuggSharp.
  ///
  /// In en, this message translates to:
  /// **'Remove sharp objects'**
  String get safetySuggSharp;

  /// No description provided for @safetySuggMeds.
  ///
  /// In en, this message translates to:
  /// **'Lock away medications'**
  String get safetySuggMeds;

  /// No description provided for @safetySuggKeys.
  ///
  /// In en, this message translates to:
  /// **'Give car keys to a friend'**
  String get safetySuggKeys;

  /// No description provided for @safetySuggDrugs.
  ///
  /// In en, this message translates to:
  /// **'Avoid alcohol and drugs'**
  String get safetySuggDrugs;

  /// No description provided for @distressTitle.
  ///
  /// In en, this message translates to:
  /// **'Distress Management'**
  String get distressTitle;

  /// No description provided for @distressHeader.
  ///
  /// In en, this message translates to:
  /// **'Immediate Steps for High Distress'**
  String get distressHeader;

  /// No description provided for @tipSkills.
  ///
  /// In en, this message translates to:
  /// **'T.I.P. Skills'**
  String get tipSkills;

  /// No description provided for @tipTemp.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get tipTemp;

  /// No description provided for @tipTempContent.
  ///
  /// In en, this message translates to:
  /// **'Change your body temperature. Splash cold water on your face or hold an ice cube to shock your system into a calmer state.'**
  String get tipTempContent;

  /// No description provided for @tipExercise.
  ///
  /// In en, this message translates to:
  /// **'Intense Exercise'**
  String get tipExercise;

  /// No description provided for @tipExerciseContent.
  ///
  /// In en, this message translates to:
  /// **'Expel the energy. Do jumping jacks, run in place, or push-ups for 60 seconds to burn off cortisol.'**
  String get tipExerciseContent;

  /// No description provided for @tipPacedBreath.
  ///
  /// In en, this message translates to:
  /// **'Paced Breathing'**
  String get tipPacedBreath;

  /// No description provided for @tipPacedBreathContent.
  ///
  /// In en, this message translates to:
  /// **'Slow it down. Breathe in for 4 seconds, hold for 4, and breathe out for 6 seconds.'**
  String get tipPacedBreathContent;

  /// No description provided for @selfSoothe.
  ///
  /// In en, this message translates to:
  /// **'Self-Soothe (5 Senses)'**
  String get selfSoothe;

  /// No description provided for @selfSootheGrounding.
  ///
  /// In en, this message translates to:
  /// **'Grounding'**
  String get selfSootheGrounding;

  /// No description provided for @selfSootheContent.
  ///
  /// In en, this message translates to:
  /// **'Find 5 things you can see, 4 you can touch, 3 you can hear, 2 you can smell, and 1 you can taste.'**
  String get selfSootheContent;

  /// No description provided for @stopSkill.
  ///
  /// In en, this message translates to:
  /// **'The STOP Skill'**
  String get stopSkill;

  /// No description provided for @stopS.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopS;

  /// No description provided for @stopSDesc.
  ///
  /// In en, this message translates to:
  /// **'Don\'t react. Freeze. Do not move a muscle.'**
  String get stopSDesc;

  /// No description provided for @stopT.
  ///
  /// In en, this message translates to:
  /// **'Take a step back'**
  String get stopT;

  /// No description provided for @stopTDesc.
  ///
  /// In en, this message translates to:
  /// **'Take a deep breath. Detach from the situation.'**
  String get stopTDesc;

  /// No description provided for @stopO.
  ///
  /// In en, this message translates to:
  /// **'Observe'**
  String get stopO;

  /// No description provided for @stopODesc.
  ///
  /// In en, this message translates to:
  /// **'Notice what is going on inside and outside of you.'**
  String get stopODesc;

  /// No description provided for @stopP.
  ///
  /// In en, this message translates to:
  /// **'Proceed Mindfully'**
  String get stopP;

  /// No description provided for @stopPDesc.
  ///
  /// In en, this message translates to:
  /// **'Act with awareness. Ask: what is effective right now?'**
  String get stopPDesc;

  /// No description provided for @gameWordSearch.
  ///
  /// In en, this message translates to:
  /// **'Word Search'**
  String get gameWordSearch;

  /// No description provided for @gameBubblePop.
  ///
  /// In en, this message translates to:
  /// **'Bubble Pop'**
  String get gameBubblePop;

  /// No description provided for @gameMaze.
  ///
  /// In en, this message translates to:
  /// **'Maze'**
  String get gameMaze;

  /// No description provided for @gameSudoku.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get gameSudoku;

  /// No description provided for @gameIQPuzzle.
  ///
  /// In en, this message translates to:
  /// **'IQ Puzzle'**
  String get gameIQPuzzle;

  /// No description provided for @gameColoring.
  ///
  /// In en, this message translates to:
  /// **'Zen Coloring'**
  String get gameColoring;

  /// No description provided for @gamePointsEarned.
  ///
  /// In en, this message translates to:
  /// **'+{points} Brain Points 🧠'**
  String gamePointsEarned(Object points);

  /// No description provided for @gameWonTitle.
  ///
  /// In en, this message translates to:
  /// **'You Won!'**
  String get gameWonTitle;

  /// No description provided for @gameWonContent.
  ///
  /// In en, this message translates to:
  /// **'Great job completing the challenge.'**
  String get gameWonContent;

  /// No description provided for @gameFindAllWords.
  ///
  /// In en, this message translates to:
  /// **'You found all the words.'**
  String get gameFindAllWords;

  /// No description provided for @gamePoppedAll.
  ///
  /// In en, this message translates to:
  /// **'Popped \'em all!'**
  String get gamePoppedAll;

  /// No description provided for @gameEscaped.
  ///
  /// In en, this message translates to:
  /// **'You Escaped!'**
  String get gameEscaped;

  /// No description provided for @gameMazeContent.
  ///
  /// In en, this message translates to:
  /// **'Great focus. Take a deep breath.'**
  String get gameMazeContent;

  /// No description provided for @gameSudokuSolved.
  ///
  /// In en, this message translates to:
  /// **'Sudoku Solved!'**
  String get gameSudokuSolved;

  /// No description provided for @gameSudokuContent.
  ///
  /// In en, this message translates to:
  /// **'Great logic!'**
  String get gameSudokuContent;

  /// No description provided for @gameBeautifulArt.
  ///
  /// In en, this message translates to:
  /// **'Beautiful art!'**
  String get gameBeautifulArt;

  /// No description provided for @gameSelectPiece.
  ///
  /// In en, this message translates to:
  /// **'Select the missing piece:'**
  String get gameSelectPiece;

  /// No description provided for @gameIQPuzzleQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which piece completes the pattern?'**
  String get gameIQPuzzleQuestion;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Not quite. Try again.'**
  String get tryAgain;

  /// No description provided for @gameMazeInstruct.
  ///
  /// In en, this message translates to:
  /// **'Guide the dot to the exit.'**
  String get gameMazeInstruct;

  /// No description provided for @gameFoundWord.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get gameFoundWord;

  /// No description provided for @gameAwesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome'**
  String get gameAwesome;

  /// No description provided for @chatHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get chatHeaderTitle;

  /// No description provided for @chatHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the path that fits your current state.'**
  String get chatHeaderSubtitle;

  /// No description provided for @optionStuckTitle.
  ///
  /// In en, this message translates to:
  /// **'Stuck on Something'**
  String get optionStuckTitle;

  /// No description provided for @optionStuckSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Break free from loops and decisions'**
  String get optionStuckSubtitle;

  /// No description provided for @optionEmotionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Emotional Regulation'**
  String get optionEmotionalTitle;

  /// No description provided for @optionEmotionalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calm your mind and find balance'**
  String get optionEmotionalSubtitle;

  /// No description provided for @optionDistressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Immediate steps to de-escalate crisis'**
  String get optionDistressSubtitle;

  /// No description provided for @chatSafetyLink.
  ///
  /// In en, this message translates to:
  /// **'Having Active Thoughts?'**
  String get chatSafetyLink;

  /// No description provided for @activitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activitiesTitle;

  /// No description provided for @activitiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover daily insights and readings.'**
  String get activitiesSubtitle;

  /// No description provided for @dailyTopicTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Topic'**
  String get dailyTopicTitle;

  /// No description provided for @relaxAndPlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Relax & Play'**
  String get relaxAndPlayTitle;

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreTitle;

  /// No description provided for @gameBubblePopDesc.
  ///
  /// In en, this message translates to:
  /// **'Stress Relief'**
  String get gameBubblePopDesc;

  /// No description provided for @gameFocusDesc.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get gameFocusDesc;

  /// No description provided for @gameMazeDesc.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get gameMazeDesc;

  /// No description provided for @gameSudokuDesc.
  ///
  /// In en, this message translates to:
  /// **'Logic'**
  String get gameSudokuDesc;

  /// No description provided for @gameIQDesc.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get gameIQDesc;

  /// No description provided for @gameColoringDesc.
  ///
  /// In en, this message translates to:
  /// **'Mindful Art'**
  String get gameColoringDesc;

  /// No description provided for @exploreAnxietyTitle.
  ///
  /// In en, this message translates to:
  /// **'Understanding Anxiety'**
  String get exploreAnxietyTitle;

  /// No description provided for @exploreAnxietyDesc.
  ///
  /// In en, this message translates to:
  /// **'Anxiety is a natural response to stress. It\'s unique to every individual, but understanding its triggers is the first step to managing it. \n\nThis guide explores common triggers and coping mechanisms.'**
  String get exploreAnxietyDesc;

  /// No description provided for @exploreSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Hygiene 101'**
  String get exploreSleepTitle;

  /// No description provided for @exploreSleepDesc.
  ///
  /// In en, this message translates to:
  /// **'Quality sleep is the foundation of mental health. Learn about the importance of a consistent schedule, a relaxing bedtime routine, and creating an optimal sleep environment.'**
  String get exploreSleepDesc;

  /// No description provided for @exploreBreathTitle.
  ///
  /// In en, this message translates to:
  /// **'The Power of Breath'**
  String get exploreBreathTitle;

  /// No description provided for @exploreBreathDesc.
  ///
  /// In en, this message translates to:
  /// **'Your breath is a powerful tool to regulate your nervous system. deep, slow breathing can signal safety to your body and help calm your mind in moments of stress.'**
  String get exploreBreathDesc;

  /// No description provided for @levelUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Level Up!'**
  String get levelUpTitle;

  /// No description provided for @levelUpBody.
  ///
  /// In en, this message translates to:
  /// **'You are now a {levelName}'**
  String levelUpBody(Object levelName);

  /// No description provided for @btnAwesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get btnAwesome;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
