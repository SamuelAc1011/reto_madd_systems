import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reto_madd_systems/app/router/router.gr.dart';
import 'package:reto_madd_systems/finding/model/finding.dart';
import 'package:reto_madd_systems/l10n/l10n.dart';

/// Consulta de un hallazgo ya guardado.
@RoutePage()
class FindingDetailScreen extends StatelessWidget {
  /// Abre el hallazgo guardado.
  const FindingDetailScreen({required this.finding, super.key});

  /// Registro local.
  final Finding finding;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = DateFormat.yMMMMd('es').add_Hm();
    final photo = finding.photoPath;
    final file = photo == null ? null : File(photo);
    final hasPhoto = file != null && file.existsSync();
    return Scaffold(
      appBar: AppBar(title: Text(finding.character.name)),
      body: CustomScrollView(
        slivers: [
          if (file != null && file.existsSync())
            SliverToBoxAdapter(
              child: Image.file(
                file,
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList.list(
              children: [
                Text(
                  format.format(finding.recordedAt.toLocal()),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.coordinatesLabel(
                    finding.latitude.toStringAsFixed(5),
                    finding.longitude.toStringAsFixed(5),
                  ),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                if (!hasPhoto)
                  Text(photo == null ? l10n.noPhoto : l10n.missingPhoto),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () => context.router.push(
                    CharacterDetailRoute(character: finding.character),
                  ),
                  child: Text(l10n.findingCharacter),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
