import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madd_models/madd_models.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reto_madd_systems/finding/bloc/finding_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_event.dart';
import 'package:reto_madd_systems/finding/bloc/finding_draft_state.dart';
import 'package:reto_madd_systems/finding/bloc/finding_event.dart';
import 'package:reto_madd_systems/finding/evidence/field_evidence.dart';
import 'package:reto_madd_systems/finding/widget/app_resume_listener.dart';
import 'package:reto_madd_systems/l10n/l10n.dart';
import 'package:reto_madd_systems/session/bloc/session_bloc.dart';

/// Formulario para documentar un hallazgo del personaje abierto.
@RoutePage()
class FindingRecordScreen extends StatelessWidget {
  /// Abre el registro con el personaje ya elegido.
  const FindingRecordScreen({required this.character, super.key});

  /// Personaje del hallazgo.
  final Character character;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FindingDraftBloc(
        evidence: context.read<FieldEvidence>(),
        files: context.read<EvidenceFiles>(),
      ),
      child: _FindingRecordView(character: character),
    );
  }
}

class _FindingRecordView extends StatelessWidget {
  const _FindingRecordView({required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = context.watch<FindingDraftBloc>().state;
    final canSave = draft.locationStep == LocationStep.ready && !draft.saving;
    return AppResumeListener(
      onResume: () async {
        context.read<FindingDraftBloc>().add(const FindingAccessRefreshed());
      },
      child: BlocListener<FindingDraftBloc, FindingDraftState>(
        listenWhen: (previous, current) =>
            current.recorded != previous.recorded,
        listener: (context, state) {
          final finding = state.recorded;
          final phone = context.read<SessionBloc>().state.phone;
          if (finding == null || phone == null) return;
          context.read<FindingBloc>().add(
            FindingRecorded(phone: phone, finding: finding),
          );
          unawaited(context.router.maybePop());
        },
        child: Scaffold(
          appBar: AppBar(title: Text(l10n.recordTitle)),
          body: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                sliver: SliverList.list(
                  children: [
                    Text(
                      character.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    Text(_locationMessage(l10n, draft)),
                    if (draft.locationStep == LocationStep.ready)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          l10n.coordinatesLabel(
                            draft.latitude!.toStringAsFixed(5),
                            draft.longitude!.toStringAsFixed(5),
                          ),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    const SizedBox(height: 12),
                    if (draft.locationStep == LocationStep.loading)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: LinearProgressIndicator(),
                      ),
                    FilledButton.icon(
                      onPressed: draft.locationActionEnabled
                          ? () {
                              context.read<FindingDraftBloc>().add(
                                const FindingLocationRequested(),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.my_location),
                      label: Text(l10n.locationAction),
                    ),
                    if (draft.locationStep == LocationStep.permanentlyDenied)
                      _SettingsButton(
                        label: l10n.openSettings,
                        onPressed: () {
                          context.read<FindingDraftBloc>().add(
                            const FindingAppSettingsRequested(),
                          );
                        },
                      ),
                    if (draft.locationStep == LocationStep.disabled)
                      _SettingsButton(
                        label: l10n.openLocationSettings,
                        onPressed: () {
                          context.read<FindingDraftBloc>().add(
                            const FindingLocationSettingsRequested(),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                    Text(l10n.photoHint),
                    if (draft.photoNotice != PhotoNotice.none)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(_photoMessage(l10n, draft.photoNotice)),
                      ),
                    if (draft.photoPath != null) ...[
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(
                          File(draft.photoPath!),
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        context.read<FindingDraftBloc>().add(
                          const FindingPhotoRequested(
                            FindingPhotoSource.camera,
                          ),
                        );
                      },
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: Text(l10n.cameraAction),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        context.read<FindingDraftBloc>().add(
                          const FindingPhotoRequested(
                            FindingPhotoSource.gallery,
                          ),
                        );
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(l10n.galleryAction),
                    ),
                    if (draft.photoNotice == PhotoNotice.cameraBlocked ||
                        draft.photoNotice == PhotoNotice.galleryBlocked)
                      _SettingsButton(
                        label: l10n.openSettings,
                        onPressed: () {
                          context.read<FindingDraftBloc>().add(
                            const FindingAppSettingsRequested(),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: canSave
                          ? () {
                              final phone = context
                                  .read<SessionBloc>()
                                  .state
                                  .phone;
                              if (phone == null) return;
                              context.read<FindingDraftBloc>().add(
                                FindingMaterializeRequested(
                                  phone: phone,
                                  character: character,
                                ),
                              );
                            }
                          : null,
                      child: draft.saving
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.saveFinding),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton(onPressed: onPressed, child: Text(label)),
    );
  }
}

String _locationMessage(AppLocalizations l10n, FindingDraftState draft) {
  if (draft.locationRestored && draft.locationStep == LocationStep.idle) {
    return l10n.locationRestored;
  }
  return switch (draft.locationStep) {
    LocationStep.ready => l10n.locationReady,
    LocationStep.denied => l10n.locationDenied,
    LocationStep.permanentlyDenied => l10n.locationPermanent,
    LocationStep.disabled => l10n.locationDisabled,
    LocationStep.unavailable => l10n.locationUnavailable,
    _ => l10n.locationIdle,
  };
}

String _photoMessage(AppLocalizations l10n, PhotoNotice notice) {
  return switch (notice) {
    PhotoNotice.cancelled => l10n.photoCancelled,
    PhotoNotice.cameraDenied => l10n.cameraDenied,
    PhotoNotice.cameraBlocked => l10n.cameraPermanent,
    PhotoNotice.galleryDenied => l10n.galleryDenied,
    PhotoNotice.galleryBlocked => l10n.galleryPermanent,
    PhotoNotice.storeFailed => l10n.photoStoreFailed,
    PhotoNotice.none => '',
  };
}
