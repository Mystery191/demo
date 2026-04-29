import 'package:flutter/material.dart';
import '../../models/sport_record.dart';
import '../../widgets/shared/mini_metric_card.dart';
import '../../widgets/shared/metric_line_chart.dart';

class SportRecordDetailPage extends StatelessWidget {
  final SportRecord record;

  const SportRecordDetailPage({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildOverviewCard(),
            const SizedBox(height: 16),
            _buildMetricGrid(),
            if (record.splits.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildSplitsCard(),
            ],
            const SizedBox(height: 16),
            _buildSectionCard(
              title: '步频',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '平均 ${record.avgCadence} · 最大 ${record.maxCadence}',
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 220,
                    child: MetricLineChart(
                      values: record.cadenceSeries.map((e) => e.toDouble()).toList(),
                      color: Colors.green,
                      unit: '步/分钟',
                      curved: false,
                      showDecimalYAxis: false,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              title: '心率',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '平均 ${record.avgHeartRate} · 最大 ${record.maxHeartRate}',
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 220,
                    child: MetricLineChart(
                      values: record.heartRateSeries.map((e) => e.toDouble()).toList(),
                      color: Colors.redAccent,
                      unit: '次/分钟',
                      curved: true,
                      showDecimalYAxis: false,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              title: '海拔',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '累计爬升 ${record.totalAscentM} m',
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 220,
                    child: MetricLineChart(
                      values: record.altitudeSeries,
                      color: Colors.lightGreen,
                      unit: '米',
                      curved: false,
                      showDecimalYAxis: true,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildNoteCard(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
      decoration: const BoxDecoration(
        color: Color(0xFF062B63),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Builder(
                builder: (ctx) => GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      record.startTimeText,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: record.color.withOpacity(0.18),
                  child: Icon(record.icon, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.sportLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${record.sourceDevice} · ${record.sourceAccount}',
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildHeaderTag(
                            icon: Icons.link_outlined,
                            text: record.sourceTypeText,
                          ),
                          _buildHeaderTag(
                            icon: record.isSynced
                                ? Icons.cloud_done_outlined
                                : Icons.edit_note_outlined,
                            text: record.syncStatusText,
                            highlight: record.isSynced,
                          ),
                          if (record.sourceRecordId != null &&
                              record.sourceRecordId!.isNotEmpty)
                            _buildHeaderTag(
                              icon: Icons.tag_outlined,
                              text: 'ID: ${record.sourceRecordId}',
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard() {
    return _buildCard(
      title: '运动概览',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            record.location,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '距离',
                  value: record.hasDistance
                      ? record.distanceKm.toStringAsFixed(2)
                      : '--',
                  unit: 'km',
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '用时',
                  value: record.durationText,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '平均配速',
                  value: record.avgPaceText,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '平均心率',
                  value: '${record.avgHeartRate}',
                  unit: 'bpm',
                  color: Colors.redAccent,
                  valueFontSize: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '平均步频',
                  value: '${record.avgCadence}',
                  color: Colors.green,
                  valueFontSize: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '平均步幅',
                  value: '${record.avgStrideLengthCm}',
                  unit: 'cm',
                  color: Colors.purple,
                  valueFontSize: 22,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '总步数',
                  value: '${record.steps}',
                  color: Colors.blue,
                  valueFontSize: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '大卡',
                  value: '${record.calories}',
                  color: Colors.deepOrange,
                  valueFontSize: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '最快1公里',
                  value: record.bestKmPaceText,
                  color: Colors.teal,
                  valueFontSize: 22,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSplitsCard() {
    final minPace = record.splits.map((e) => e.paceSeconds).reduce((a, b) => a < b ? a : b);
    final maxPace = record.splits.map((e) => e.paceSeconds).reduce((a, b) => a > b ? a : b);

    return _buildCard(
      title: '配速分段',
      child: Column(
        children: record.splits.map((split) {
          final normalized = maxPace == minPace
              ? 0.75
              : 0.55 + (maxPace - split.paceSeconds) / (maxPace - minPace) * 0.35;
          final isBest = split.paceSeconds == minPace;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  child: Text(
                    '${split.kmIndex}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Container(
                            height: 22,
                            width: constraints.maxWidth,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F3F8),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          Container(
                            height: 22,
                            width: constraints.maxWidth * normalized,
                            decoration: BoxDecoration(
                              color: isBest ? Colors.redAccent : const Color(0xFF8BC34A),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              split.paceText,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 52,
                  child: Text(
                    split.cumulativeTimeText,
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNoteCard() {
    return _buildCard(
      title: '记录备注',
      child: Text(
        record.note,
        style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.6),
      ),
    );
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _buildHeaderTag({
    required IconData icon,
    required String text,
    bool highlight = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: highlight
            ? Colors.green.withOpacity(0.18)
            : Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlight
              ? Colors.green.withOpacity(0.35)
              : Colors.white.withOpacity(0.10),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: highlight ? Colors.white : Colors.white70),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: highlight ? Colors.white : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
