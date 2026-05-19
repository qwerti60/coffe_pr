import 'package:flutter/material.dart';

import 'ai_results_screen.dart';

/// М-06 + разд. 8 ТЗ: 3–5 вопросов и/или свободный текст (прототип).
class AiFlowScreen extends StatefulWidget {
  const AiFlowScreen({super.key});

  @override
  State<AiFlowScreen> createState() => _AiFlowScreenState();
}

class _AiFlowScreenState extends State<AiFlowScreen> {
  final _freeText = TextEditingController();
  String _strength = 'Средняя';
  String _acidity = 'Умеренная';
  String _brew = 'Эспрессо';
  String _milk = 'С молоком';

  @override
  void dispose() {
    _freeText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ИИ-подбор кофе')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Ответьте на вопросы или опишите желание текстом — далее 2–4 позиции из каталога (мок).',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 20),
          Text('Крепость', style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8,
            children: ['Мягкая', 'Средняя', 'Крепкая']
                .map((e) => ChoiceChip(label: Text(e), selected: _strength == e, onSelected: (_) => setState(() => _strength = e)))
                .toList(),
          ),
          const SizedBox(height: 16),
          Text('Кислинка', style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8,
            children: ['Низкая', 'Умеренная', 'Яркая']
                .map((e) => ChoiceChip(label: Text(e), selected: _acidity == e, onSelected: (_) => setState(() => _acidity = e)))
                .toList(),
          ),
          const SizedBox(height: 16),
          Text('Способ приготовления', style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8,
            children: ['Эспрессо', 'Фильтр', 'Турка']
                .map((e) => ChoiceChip(label: Text(e), selected: _brew == e, onSelected: (_) => setState(() => _brew = e)))
                .toList(),
          ),
          const SizedBox(height: 16),
          Text('Молоко', style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8,
            children: ['Без молока', 'С молоком', 'Капучино/латте']
                .map((e) => ChoiceChip(label: Text(e), selected: _milk == e, onSelected: (_) => setState(() => _milk = e)))
                .toList(),
          ),
          const SizedBox(height: 24),
          Text('Свободный запрос', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          TextField(
            controller: _freeText,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Например: «что-то не кислое для утра, до 900 ₽»',
            ),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              final prefs = '$_strength, $_acidity, $_brew, $_milk. ${_freeText.text.trim()}';
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => AiResultsScreen(prefsSummary: prefs.isEmpty ? 'ваши предпочтения' : prefs),
                ),
              );
            },
            icon: const Icon(Icons.search_rounded),
            label: const Text('Подобрать'),
          ),
        ],
      ),
    );
  }
}
