import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reto_madd_systems/app/router/router.gr.dart';
import 'package:reto_madd_systems/finding/bloc/finding_bloc.dart';
import 'package:reto_madd_systems/finding/bloc/finding_event.dart';
import 'package:reto_madd_systems/finding/evidence/field_evidence.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';
import 'package:reto_madd_systems/l10n/l10n.dart';
import 'package:reto_madd_systems/session/bloc/session_bloc.dart';

/// Hallazgos del celular activo.
class FindingJournalScreen extends StatelessWidget {
  /// Crea la lista local.
  const FindingJournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final phone = context.watch<SessionBloc>().state.phone;
    final findings = context.select<FindingBloc, List<Finding>>(
      (bloc) => bloc.state.findingsByPhone[phone] ?? const [],
    );
    if (findings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.place_outlined,
                size: 42,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.findingsEmpty,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.findingsHint,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }
    final format = DateFormat.yMMMd('es').add_Hm();
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
          sliver: SliverToBoxAdapter(child: Text(l10n.findingsHint)),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverList.separated(
            itemCount: findings.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final finding = findings[index];
              final photo = finding.photoPath;
              final coordinates = l10n.coordinatesLabel(
                finding.latitude.toStringAsFixed(5),
                finding.longitude.toStringAsFixed(5),
              );
              return Dismissible(
                key: ValueKey(finding.id),
                direction: DismissDirection.endToStart,
                background: const ColoredBox(
                  color: Color(0xFF5C2A2A),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: EdgeInsets.only(right: 20),
                      child: Icon(Icons.delete_outline),
                    ),
                  ),
                ),
                onDismissed: (_) {
                  if (phone == null) return;
                  context.read<FindingBloc>().add(
                    FindingRemoved(phone: phone, id: finding.id),
                  );
                  unawaited(
                    context.read<EvidenceFiles>().deleteIfPresent(photo),
                  );
                },
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  tileColor: Theme.of(context).colorScheme.surfaceContainerHigh,
                  leading: _Thumb(path: photo),
                  title: Text(finding.character.name),
                  subtitle: Text(
                    '${format.format(finding.recordedAt.toLocal())}\n'
                    '$coordinates',
                  ),
                  isThreeLine: true,
                  onTap: () =>
                      context.router.push(FindingDetailRoute(finding: finding)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.path});

  final String? path;

  @override
  Widget build(BuildContext context) {
    final file = path == null ? null : File(path!);
    if (file != null && file.existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.file(file, width: 56, height: 56, fit: BoxFit.cover),
      );
    }
    return const Icon(Icons.photo_outlined);
  }
}
