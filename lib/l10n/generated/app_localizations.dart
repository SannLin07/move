import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_my.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('en'),
    Locale('my'),
  ];

  /// No description provided for @workspaces.
  ///
  /// In en, this message translates to:
  /// **'Workspaces'**
  String get workspaces;

  /// No description provided for @personalDevice.
  ///
  /// In en, this message translates to:
  /// **'Personal workouts on this device'**
  String get personalDevice;

  /// No description provided for @personalDetail.
  ///
  /// In en, this message translates to:
  /// **'Your plans and history are available offline on this device.'**
  String get personalDetail;

  /// No description provided for @openPersonal.
  ///
  /// In en, this message translates to:
  /// **'Open personal workouts'**
  String get openPersonal;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get sendCode;

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get verifyCode;

  /// No description provided for @checkEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code for your email address.'**
  String get checkEmail;

  /// No description provided for @passwordResetDone.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Sign in with your new password.'**
  String get passwordResetDone;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get accountSettings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @planningTimezone.
  ///
  /// In en, this message translates to:
  /// **'Planning time zone'**
  String get planningTimezone;

  /// No description provided for @displayLanguage.
  ///
  /// In en, this message translates to:
  /// **'Display language'**
  String get displayLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @burmese.
  ///
  /// In en, this message translates to:
  /// **'Burmese'**
  String get burmese;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved.'**
  String get saved;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change profile image'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove profile image'**
  String get removePhoto;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this account and its organization memberships? Enter your password to confirm. Workouts stored on this device remain available.'**
  String get deleteAccountBody;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Enter a value.'**
  String get requiredField;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get emailInvalid;

  /// No description provided for @passwordInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get passwordInvalid;

  /// No description provided for @requestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the request. Try again.'**
  String get requestFailed;

  /// No description provided for @notAllowed.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this action.'**
  String get notAllowed;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Check your email, password or verification code.'**
  String get invalidCredentials;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get tooManyAttempts;

  /// No description provided for @timezoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a time zone such as Asia/Yangon or UTC.'**
  String get timezoneInvalid;

  /// No description provided for @imageInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a small JPEG or PNG image.'**
  String get imageInvalid;

  /// No description provided for @lastOwnerError.
  ///
  /// In en, this message translates to:
  /// **'Assign another active owner before removing this owner.'**
  String get lastOwnerError;

  /// No description provided for @invitationDuplicate.
  ///
  /// In en, this message translates to:
  /// **'A pending invitation already exists for this address.'**
  String get invitationDuplicate;

  /// No description provided for @invitationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This invitation is unavailable or has expired.'**
  String get invitationUnavailable;

  /// No description provided for @alreadyMember.
  ///
  /// In en, this message translates to:
  /// **'This person already has a membership.'**
  String get alreadyMember;

  /// No description provided for @invalidLink.
  ///
  /// In en, this message translates to:
  /// **'This workspace or member link is invalid.'**
  String get invalidLink;

  /// No description provided for @newOrganization.
  ///
  /// In en, this message translates to:
  /// **'Create organization'**
  String get newOrganization;

  /// No description provided for @organizationName.
  ///
  /// In en, this message translates to:
  /// **'Organization name'**
  String get organizationName;

  /// No description provided for @organizationDetails.
  ///
  /// In en, this message translates to:
  /// **'Organization details'**
  String get organizationDetails;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @organizationSettings.
  ///
  /// In en, this message translates to:
  /// **'Organization settings'**
  String get organizationSettings;

  /// No description provided for @organizationEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no team memberships yet.'**
  String get organizationEmpty;

  /// No description provided for @organizationCreated.
  ///
  /// In en, this message translates to:
  /// **'Organization created.'**
  String get organizationCreated;

  /// No description provided for @showMemberInfo.
  ///
  /// In en, this message translates to:
  /// **'Share the description and logo with members'**
  String get showMemberInfo;

  /// No description provided for @deactivateOrganization.
  ///
  /// In en, this message translates to:
  /// **'Deactivate organization'**
  String get deactivateOrganization;

  /// No description provided for @deactivateBody.
  ///
  /// In en, this message translates to:
  /// **'Members will lose access and pending invitations will be cancelled.'**
  String get deactivateBody;

  /// No description provided for @changeLogo.
  ///
  /// In en, this message translates to:
  /// **'Change organization logo'**
  String get changeLogo;

  /// No description provided for @removeLogo.
  ///
  /// In en, this message translates to:
  /// **'Remove organization logo'**
  String get removeLogo;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @trainer.
  ///
  /// In en, this message translates to:
  /// **'Trainer'**
  String get trainer;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get member;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspended;

  /// No description provided for @removed.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get removed;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @trainers.
  ///
  /// In en, this message translates to:
  /// **'Trainers'**
  String get trainers;

  /// No description provided for @assignedMembers.
  ///
  /// In en, this message translates to:
  /// **'Assigned members'**
  String get assignedMembers;

  /// No description provided for @assignMember.
  ///
  /// In en, this message translates to:
  /// **'Assign member'**
  String get assignMember;

  /// No description provided for @removeAssignment.
  ///
  /// In en, this message translates to:
  /// **'Remove assignment'**
  String get removeAssignment;

  /// No description provided for @assignmentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no trainer assignments yet.'**
  String get assignmentsEmpty;

  /// No description provided for @membersEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no members to show.'**
  String get membersEmpty;

  /// No description provided for @memberOverview.
  ///
  /// In en, this message translates to:
  /// **'Member overview'**
  String get memberOverview;

  /// No description provided for @workoutPlanner.
  ///
  /// In en, this message translates to:
  /// **'Workout planner'**
  String get workoutPlanner;

  /// No description provided for @changeRole.
  ///
  /// In en, this message translates to:
  /// **'Change role'**
  String get changeRole;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend membership'**
  String get suspend;

  /// No description provided for @reactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate membership'**
  String get reactivate;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get removeMember;

  /// No description provided for @confirmMemberAction.
  ///
  /// In en, this message translates to:
  /// **'Apply this membership change?'**
  String get confirmMemberAction;

  /// No description provided for @invitations.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get invitations;

  /// No description provided for @invitePerson.
  ///
  /// In en, this message translates to:
  /// **'Invite someone'**
  String get invitePerson;

  /// No description provided for @incomingInvitations.
  ///
  /// In en, this message translates to:
  /// **'Your invitations'**
  String get incomingInvitations;

  /// No description provided for @invitationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no invitations to show.'**
  String get invitationsEmpty;

  /// No description provided for @invitationCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get invitationCode;

  /// No description provided for @copyInvitation.
  ///
  /// In en, this message translates to:
  /// **'Copy invitation code'**
  String get copyInvitation;

  /// No description provided for @inviteShare.
  ///
  /// In en, this message translates to:
  /// **'Share this code privately with the invited person. It is shown when issued.'**
  String get inviteShare;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get copied;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Issue new code'**
  String get resend;

  /// No description provided for @cancelInvitation.
  ///
  /// In en, this message translates to:
  /// **'Cancel invitation'**
  String get cancelInvitation;

  /// No description provided for @acceptInvitation.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get acceptInvitation;

  /// No description provided for @rejectInvitation.
  ///
  /// In en, this message translates to:
  /// **'Decline invitation'**
  String get rejectInvitation;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get rejected;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @platform.
  ///
  /// In en, this message translates to:
  /// **'Platform administration'**
  String get platform;

  /// No description provided for @organizations.
  ///
  /// In en, this message translates to:
  /// **'Organizations'**
  String get organizations;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @activeOrganizations.
  ///
  /// In en, this message translates to:
  /// **'Active organizations'**
  String get activeOrganizations;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block user'**
  String get blockUser;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock user'**
  String get unblockUser;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get plan;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @overView.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overView;

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get connectionError;

  /// No description provided for @pickAnotherImage.
  ///
  /// In en, this message translates to:
  /// **'Could not open the image. Choose another file.'**
  String get pickAnotherImage;

  /// No description provided for @oneTimeInvitation.
  ///
  /// In en, this message translates to:
  /// **'Enter the complete invitation code from your organization owner.'**
  String get oneTimeInvitation;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @personalSync.
  ///
  /// In en, this message translates to:
  /// **'Personal sync'**
  String get personalSync;

  /// No description provided for @personalSyncDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep private workouts available across your signed-in devices. Saved workouts remain usable offline on this device.'**
  String get personalSyncDescription;

  /// No description provided for @enablePersonalSync.
  ///
  /// In en, this message translates to:
  /// **'Enable personal sync'**
  String get enablePersonalSync;

  /// No description provided for @openAccountWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Open account workouts'**
  String get openAccountWorkouts;

  /// No description provided for @copyDeviceWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Copy device workouts'**
  String get copyDeviceWorkouts;

  /// No description provided for @copyDeviceWorkoutsBody.
  ///
  /// In en, this message translates to:
  /// **'Copy these workouts to your private account? The originals will stay on this device.'**
  String get copyDeviceWorkoutsBody;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Changes need review'**
  String get syncNeedsAttention;

  /// No description provided for @keepCloudVersion.
  ///
  /// In en, this message translates to:
  /// **'Use cloud version'**
  String get keepCloudVersion;

  /// No description provided for @keepCloudVersionBody.
  ///
  /// In en, this message translates to:
  /// **'Your device version will be kept as a recovery copy.'**
  String get keepCloudVersionBody;

  /// No description provided for @recoveryCopies.
  ///
  /// In en, this message translates to:
  /// **'Recovery copies'**
  String get recoveryCopies;

  /// No description provided for @copyRecovery.
  ///
  /// In en, this message translates to:
  /// **'Copy recovery data'**
  String get copyRecovery;

  /// No description provided for @savedLocally.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get savedLocally;

  /// No description provided for @syncUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncUpToDate;

  /// No description provided for @syncPaused.
  ///
  /// In en, this message translates to:
  /// **'Sync paused. Your workouts are saved on this device.'**
  String get syncPaused;

  /// No description provided for @deleteAccountWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete workout from your account'**
  String get deleteAccountWorkout;

  /// No description provided for @deleteAccountWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'This workout will be removed from your other devices when they sync.'**
  String get deleteAccountWorkoutBody;

  /// No description provided for @deviceRecordsNeedReview.
  ///
  /// In en, this message translates to:
  /// **'Some older records could not be read and are kept on this device for recovery.'**
  String get deviceRecordsNeedReview;

  /// No description provided for @chooseWorkout.
  ///
  /// In en, this message translates to:
  /// **'Choose a workout'**
  String get chooseWorkout;

  /// No description provided for @cloudWorkout.
  ///
  /// In en, this message translates to:
  /// **'Cloud version'**
  String get cloudWorkout;

  /// No description provided for @deviceWorkout.
  ///
  /// In en, this message translates to:
  /// **'Device version'**
  String get deviceWorkout;

  /// No description provided for @noWorkoutsToCopy.
  ///
  /// In en, this message translates to:
  /// **'There are no device workouts to copy.'**
  String get noWorkoutsToCopy;

  /// No description provided for @cloudWorkoutMissing.
  ///
  /// In en, this message translates to:
  /// **'No cloud copy'**
  String get cloudWorkoutMissing;

  /// No description provided for @teamTraining.
  ///
  /// In en, this message translates to:
  /// **'Team training'**
  String get teamTraining;

  /// No description provided for @exerciseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Exercise library'**
  String get exerciseLibrary;

  /// No description provided for @exerciseCategories.
  ///
  /// In en, this message translates to:
  /// **'Exercise categories'**
  String get exerciseCategories;

  /// No description provided for @exerciseCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get exerciseCategory;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @uncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get uncategorized;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @exerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseName;

  /// No description provided for @exerciseInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get exerciseInstructions;

  /// No description provided for @exerciseEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get exerciseEquipment;

  /// No description provided for @exerciseMedia.
  ///
  /// In en, this message translates to:
  /// **'Media URL (HTTPS)'**
  String get exerciseMedia;

  /// No description provided for @openExerciseMedia.
  ///
  /// In en, this message translates to:
  /// **'Open exercise media'**
  String get openExerciseMedia;

  /// No description provided for @mediaUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open the media link.'**
  String get mediaUnavailable;

  /// No description provided for @workoutTemplates.
  ///
  /// In en, this message translates to:
  /// **'Workout templates'**
  String get workoutTemplates;

  /// No description provided for @workoutPlans.
  ///
  /// In en, this message translates to:
  /// **'Workout plans'**
  String get workoutPlans;

  /// No description provided for @newTemplate.
  ///
  /// In en, this message translates to:
  /// **'New template'**
  String get newTemplate;

  /// No description provided for @newWorkoutPlan.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get newWorkoutPlan;

  /// No description provided for @publishVersion.
  ///
  /// In en, this message translates to:
  /// **'Publish version'**
  String get publishVersion;

  /// No description provided for @editVersion.
  ///
  /// In en, this message translates to:
  /// **'Create new version'**
  String get editVersion;

  /// No description provided for @versionHistory.
  ///
  /// In en, this message translates to:
  /// **'Version history'**
  String get versionHistory;

  /// No description provided for @versionNumber.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get versionNumber;

  /// No description provided for @workoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get workoutTitle;

  /// No description provided for @workoutNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get workoutNotes;

  /// No description provided for @trainingEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get trainingEdit;

  /// No description provided for @trainingArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get trainingArchive;

  /// No description provided for @trainingArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'Existing schedules keep their saved exercise details.'**
  String get trainingArchiveBody;

  /// No description provided for @archived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archived;

  /// No description provided for @showArchived.
  ///
  /// In en, this message translates to:
  /// **'Show archived'**
  String get showArchived;

  /// No description provided for @includeRetired.
  ///
  /// In en, this message translates to:
  /// **'Include archived items'**
  String get includeRetired;

  /// No description provided for @restoreTraining.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreTraining;

  /// No description provided for @trainingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show here yet.'**
  String get trainingEmpty;

  /// No description provided for @workoutSetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get workoutSetsLabel;

  /// No description provided for @workoutTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get workoutTargetLabel;

  /// No description provided for @workoutRestSeconds.
  ///
  /// In en, this message translates to:
  /// **'Rest (seconds)'**
  String get workoutRestSeconds;

  /// No description provided for @repetitions.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repetitions;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get seconds;

  /// No description provided for @workoutUnit.
  ///
  /// In en, this message translates to:
  /// **'Count by'**
  String get workoutUnit;

  /// No description provided for @validNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number in the indicated range.'**
  String get validNumber;

  /// No description provided for @addTrainingDay.
  ///
  /// In en, this message translates to:
  /// **'Add workout day'**
  String get addTrainingDay;

  /// No description provided for @addRestDay.
  ///
  /// In en, this message translates to:
  /// **'Add rest day'**
  String get addRestDay;

  /// No description provided for @programDay.
  ///
  /// In en, this message translates to:
  /// **'Program day'**
  String get programDay;

  /// No description provided for @restDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDayLabel;

  /// No description provided for @chooseTemplate.
  ///
  /// In en, this message translates to:
  /// **'Choose template'**
  String get chooseTemplate;

  /// No description provided for @choosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose plan'**
  String get choosePlan;

  /// No description provided for @chooseMember.
  ///
  /// In en, this message translates to:
  /// **'Choose member'**
  String get chooseMember;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get chooseCategory;

  /// No description provided for @removeTrainingItem.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeTrainingItem;

  /// No description provided for @workoutSchedule.
  ///
  /// In en, this message translates to:
  /// **'Workout schedule'**
  String get workoutSchedule;

  /// No description provided for @coachingPrograms.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get coachingPrograms;

  /// No description provided for @scheduleWorkout.
  ///
  /// In en, this message translates to:
  /// **'Schedule workout'**
  String get scheduleWorkout;

  /// No description provided for @assignWorkoutPlan.
  ///
  /// In en, this message translates to:
  /// **'Assign plan'**
  String get assignWorkoutPlan;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @scheduledDate.
  ///
  /// In en, this message translates to:
  /// **'Scheduled date'**
  String get scheduledDate;

  /// No description provided for @upcomingTraining.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingTraining;

  /// No description provided for @allTrainingDates.
  ///
  /// In en, this message translates to:
  /// **'All dates'**
  String get allTrainingDates;

  /// No description provided for @updateProgram.
  ///
  /// In en, this message translates to:
  /// **'Apply latest version'**
  String get updateProgram;

  /// No description provided for @updateProgramBody.
  ///
  /// In en, this message translates to:
  /// **'This updates future workout slots. Today, past dates, and started sessions keep their existing snapshots.'**
  String get updateProgramBody;

  /// No description provided for @rescheduleTraining.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get rescheduleTraining;

  /// No description provided for @cancelTraining.
  ///
  /// In en, this message translates to:
  /// **'Cancel scheduled workout'**
  String get cancelTraining;

  /// No description provided for @cancelTrainingBody.
  ///
  /// In en, this message translates to:
  /// **'Remove this workout from the member’s schedule?'**
  String get cancelTrainingBody;

  /// No description provided for @startTeamWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get startTeamWorkout;

  /// No description provided for @resumeTeamWorkout.
  ///
  /// In en, this message translates to:
  /// **'Resume workout'**
  String get resumeTeamWorkout;

  /// No description provided for @trainingScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get trainingScheduled;

  /// No description provided for @trainingInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get trainingInProgress;

  /// No description provided for @trainingCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get trainingCompleted;

  /// No description provided for @trainingPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get trainingPartial;

  /// No description provided for @trainingSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get trainingSkipped;

  /// No description provided for @trainingMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get trainingMissed;

  /// No description provided for @trainingVersionConflict.
  ///
  /// In en, this message translates to:
  /// **'A newer version is available. Reopen it before saving changes.'**
  String get trainingVersionConflict;

  /// No description provided for @trainingPrescriptionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the exercise, sets, target, and rest time.'**
  String get trainingPrescriptionInvalid;

  /// No description provided for @trainingSlotsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Add valid program days. A rest day cannot include a workout.'**
  String get trainingSlotsInvalid;

  /// No description provided for @trainingDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose today or a future date in the planning time zone.'**
  String get trainingDateInvalid;

  /// No description provided for @trainingScheduleLocked.
  ///
  /// In en, this message translates to:
  /// **'This workout can no longer be rescheduled.'**
  String get trainingScheduleLocked;

  /// No description provided for @trainingArchivedError.
  ///
  /// In en, this message translates to:
  /// **'Restore the archived item before using it.'**
  String get trainingArchivedError;

  /// No description provided for @trainingCategoryExists.
  ///
  /// In en, this message translates to:
  /// **'That category name already exists.'**
  String get trainingCategoryExists;

  /// No description provided for @trainingCategoryInUse.
  ///
  /// In en, this message translates to:
  /// **'Move or archive the active exercises in this category first.'**
  String get trainingCategoryInUse;

  /// No description provided for @trainingAnotherActive.
  ///
  /// In en, this message translates to:
  /// **'Finish your active team workout first.'**
  String get trainingAnotherActive;

  /// No description provided for @trainingSessionRejected.
  ///
  /// In en, this message translates to:
  /// **'The workout changed. Reload it before continuing.'**
  String get trainingSessionRejected;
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
      <String>['en', 'my'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'my':
      return AppLocalizationsMy();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
