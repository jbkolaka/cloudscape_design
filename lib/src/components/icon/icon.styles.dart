import 'package:material_ui/material_ui.dart';

import '../../themes/variables.dart';
import 'icon.props.dart';

/// Styling tokens and icon data mappings for [CsIcon].
abstract final class CsIconStyles {
  static double resolveSize(CsIconSize size, {double? inheritedFontSize}) {
    switch (size) {
      case CsIconSize.xSmall:
        return 12.0;
      case CsIconSize.small:
        return 14.0;
      case CsIconSize.normal:
        return sizeIconNormal;
      case CsIconSize.medium:
        return sizeIconMedium;
      case CsIconSize.big:
        return sizeIconBig;
      case CsIconSize.large:
        return sizeIconLarge;
      case CsIconSize.inherit:
        return inheritedFontSize ?? sizeIconNormal;
    }
  }

  static Color resolveColor(
    AppThemeTokens tokens,
    CsIconVariant variant, {
    Color? inheritedColor,
  }) {
    switch (variant) {
      case CsIconVariant.normal:
        return inheritedColor ?? tokens.textBodyDefault;
      case CsIconVariant.disabled:
        return tokens.textInteractiveDisabled;
      case CsIconVariant.error:
        return tokens.textStatusError;
      case CsIconVariant.inverted:
        return tokens.textInverted;
      case CsIconVariant.link:
        return tokens.textLinkDefault;
      case CsIconVariant.subtle:
        return tokens.textIconSubtle;
      case CsIconVariant.success:
        return tokens.textStatusSuccess;
      case CsIconVariant.warning:
        return tokens.textStatusWarning;
      case CsIconVariant.info:
        return tokens.textStatusInfo;
    }
  }

  static IconData iconDataFor(CsIconName name) {
    return switch (name) {
      CsIconName.addPlus => Icons.add,
      CsIconName.anchorLink => Icons.link,
      CsIconName.angleLeftDouble => Icons.keyboard_double_arrow_left,
      CsIconName.angleLeft => Icons.chevron_left,
      CsIconName.angleRightDouble => Icons.keyboard_double_arrow_right,
      CsIconName.angleRight => Icons.chevron_right,
      CsIconName.angleUp => Icons.keyboard_arrow_up,
      CsIconName.angleDown => Icons.keyboard_arrow_down,
      CsIconName.announcement => Icons.campaign_outlined,
      CsIconName.arrowLeft => Icons.arrow_back,
      CsIconName.arrowRight => Icons.arrow_forward,
      CsIconName.arrowUp => Icons.arrow_upward,
      CsIconName.arrowDown => Icons.arrow_downward,
      CsIconName.atSymbol => Icons.alternate_email,
      CsIconName.audioFull => Icons.volume_up,
      CsIconName.audioHalf => Icons.volume_down,
      CsIconName.audioOff => Icons.volume_off,
      CsIconName.backward10Seconds => Icons.replay_10,
      CsIconName.barChart => Icons.bar_chart,
      CsIconName.bug => Icons.bug_report_outlined,
      CsIconName.call => Icons.call_outlined,
      CsIconName.calendar => Icons.calendar_today_outlined,
      CsIconName.caretDownFilled => Icons.arrow_drop_down,
      CsIconName.caretDown => Icons.arrow_drop_down_outlined,
      CsIconName.caretLeftFilled => Icons.arrow_left,
      CsIconName.caretRightFilled => Icons.arrow_right,
      CsIconName.caretUpFilled => Icons.arrow_drop_up,
      CsIconName.caretUp => Icons.arrow_drop_up_outlined,
      CsIconName.check => Icons.check,
      CsIconName.contact => Icons.contacts_outlined,
      CsIconName.close => Icons.close,
      CsIconName.closedCaption => Icons.closed_caption_outlined,
      CsIconName.closedCaptionUnavailable => Icons.closed_caption_disabled_outlined,
      CsIconName.copy => Icons.content_copy_outlined,
      CsIconName.commandPrompt => Icons.terminal,
      CsIconName.convertCode => Icons.code,
      CsIconName.deleteMarker => Icons.delete_outline,
      CsIconName.dot => Icons.fiber_manual_record,
      CsIconName.download => Icons.download_outlined,
      CsIconName.dragIndicator => Icons.drag_indicator,
      CsIconName.edit => Icons.edit_outlined,
      CsIconName.editGenAi => Icons.auto_fix_high_outlined,
      CsIconName.ellipsis => Icons.more_vert,
      CsIconName.envelope => Icons.mail_outline,
      CsIconName.exitFullScreen => Icons.fullscreen_exit,
      CsIconName.expand => Icons.open_in_full,
      CsIconName.externalIcon => Icons.open_in_new,
      CsIconName.eye => Icons.visibility_outlined,
      CsIconName.faceHappy => Icons.sentiment_satisfied_outlined,
      CsIconName.faceHappyFilled => Icons.sentiment_satisfied_alt,
      CsIconName.faceNeutral => Icons.sentiment_neutral_outlined,
      CsIconName.faceNeutralFilled => Icons.sentiment_neutral,
      CsIconName.faceSad => Icons.sentiment_dissatisfied_outlined,
      CsIconName.faceSadFilled => Icons.sentiment_dissatisfied,
      CsIconName.fileOpen => Icons.file_open_outlined,
      CsIconName.file => Icons.insert_drive_file_outlined,
      CsIconName.filter => Icons.filter_alt_outlined,
      CsIconName.flag => Icons.flag_outlined,
      CsIconName.folderOpen => Icons.folder_open_outlined,
      CsIconName.folder => Icons.folder_outlined,
      CsIconName.forward10Seconds => Icons.forward_10,
      CsIconName.fullScreen => Icons.fullscreen,
      CsIconName.genAi => Icons.auto_awesome,
      CsIconName.genAiToken => Icons.auto_awesome_outlined,
      CsIconName.globe => Icons.public,
      CsIconName.gridView => Icons.grid_view_outlined,
      CsIconName.groupActive => Icons.group,
      CsIconName.group => Icons.group_outlined,
      CsIconName.heart => Icons.favorite_border,
      CsIconName.heartFilled => Icons.favorite,
      CsIconName.history => Icons.history,
      CsIconName.insertRow => Icons.playlist_add,
      CsIconName.internalLink => Icons.arrow_forward,
      CsIconName.key => Icons.vpn_key_outlined,
      CsIconName.keyboard => Icons.keyboard_outlined,
      CsIconName.lightDark => Icons.brightness_6_outlined,
      CsIconName.listView => Icons.view_list_outlined,
      CsIconName.locationPin => Icons.location_on_outlined,
      CsIconName.lockPrivate => Icons.lock_outline,
      CsIconName.map => Icons.map_outlined,
      CsIconName.menu => Icons.menu,
      CsIconName.microphone => Icons.mic_none,
      CsIconName.microphoneOff => Icons.mic_off_outlined,
      CsIconName.miniPlayer => Icons.picture_in_picture_alt,
      CsIconName.multiscreen => Icons.devices_outlined,
      CsIconName.notification => Icons.notifications_none,
      CsIconName.pause => Icons.pause,
      CsIconName.play => Icons.play_arrow,
      CsIconName.redo => Icons.redo,
      CsIconName.refresh => Icons.refresh,
      CsIconName.remove => Icons.remove_circle_outline,
      CsIconName.resizeArea => Icons.drag_handle,
      CsIconName.script => Icons.description_outlined,
      CsIconName.search => Icons.search,
      CsIconName.searchGenAi => Icons.manage_search,
      CsIconName.security => Icons.security_outlined,
      CsIconName.settings => Icons.settings_outlined,
      CsIconName.send => Icons.send_outlined,
      CsIconName.share => Icons.share_outlined,
      CsIconName.shrink => Icons.close_fullscreen,
      CsIconName.signOut => Icons.logout,
      CsIconName.sideBar => Icons.view_sidebar_outlined,
      CsIconName.slash => Icons.block,
      CsIconName.slashDivider => Icons.horizontal_rule,
      CsIconName.sliders => Icons.tune,
      CsIconName.starFilled => Icons.star,
      CsIconName.starHalf => Icons.star_half,
      CsIconName.star => Icons.star_border,
      CsIconName.statusInProgress => Icons.timelapse,
      CsIconName.statusInfo => Icons.info_outline,
      CsIconName.statusNegative => Icons.error_outline,
      CsIconName.statusNotStarted => Icons.radio_button_unchecked,
      CsIconName.statusPending => Icons.schedule,
      CsIconName.statusPositive => Icons.check_circle_outline,
      CsIconName.statusStopped => Icons.remove_circle_outline,
      CsIconName.statusWarning => Icons.warning_amber_rounded,
      CsIconName.stopCircle => Icons.stop_circle_outlined,
      CsIconName.subtractMinus => Icons.remove,
      CsIconName.suggestions => Icons.lightbulb_outline,
      CsIconName.suggestionsGenAi => Icons.tips_and_updates_outlined,
      CsIconName.support => Icons.help_outline,
      CsIconName.thumbsDownFilled => Icons.thumb_down,
      CsIconName.thumbsDown => Icons.thumb_down_outlined,
      CsIconName.thumbsUpFilled => Icons.thumb_up,
      CsIconName.thumbsUp => Icons.thumb_up_outlined,
      CsIconName.ticket => Icons.confirmation_number_outlined,
      CsIconName.transcript => Icons.subtitles_outlined,
      CsIconName.treeviewCollapse => Icons.indeterminate_check_box_outlined,
      CsIconName.treeviewExpand => Icons.add_box_outlined,
      CsIconName.undo => Icons.undo,
      CsIconName.unlocked => Icons.lock_open_outlined,
      CsIconName.uploadDownload => Icons.swap_vert,
      CsIconName.upload => Icons.upload_outlined,
      CsIconName.userProfileActive => Icons.account_circle,
      CsIconName.userProfile => Icons.account_circle_outlined,
      CsIconName.videoOff => Icons.videocam_off_outlined,
      CsIconName.videoOn => Icons.videocam_outlined,
      CsIconName.videoUnavailable => Icons.videocam_off,
      CsIconName.videoCameraOff => Icons.videocam_off_outlined,
      CsIconName.videoCameraOn => Icons.videocam_outlined,
      CsIconName.videoCameraUnavailable => Icons.videocam_off,
      CsIconName.viewFull => Icons.fullscreen,
      CsIconName.viewHorizontal => Icons.view_stream_outlined,
      CsIconName.viewVertical => Icons.view_column_outlined,
      CsIconName.viewVerticalStart => Icons.view_sidebar_outlined,
      CsIconName.zoomIn => Icons.zoom_in,
      CsIconName.zoomOut => Icons.zoom_out,
      CsIconName.zoomToFit => Icons.fit_screen_outlined,
    };
  }
}
