import 'package:flutter/material.dart';

class Pillar {
  const Pillar({
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.outcome,
  });

  final String title;
  final String shortTitle;
  final String description;
  final IconData icon;
  final Color color;
  final String outcome;
}

const List<Pillar> pillars = <Pillar>[
  Pillar(
    title: 'Knowledge',
    shortTitle: 'Knowledge',
    description:
        'Build understanding that changes how you see and solve the world.',
    icon: Icons.menu_book_rounded,
    color: Color(0xFF8ED5FF),
    outcome: 'Learning paths and research projects',
  ),
  Pillar(
    title: 'Career',
    shortTitle: 'Career',
    description:
        'Shape meaningful work with skill, confidence, and ethical ambition.',
    icon: Icons.work_outline_rounded,
    color: Color(0xFF76F2C4),
    outcome: 'Career maps and professional practice',
  ),
  Pillar(
    title: 'Entrepreneurship',
    shortTitle: 'Enterprise',
    description:
        'Turn real problems into responsible ventures that create opportunity.',
    icon: Icons.rocket_launch_outlined,
    color: Color(0xFFFFC46A),
    outcome: 'Idea studios and venture mentorship',
  ),
  Pillar(
    title: 'Fitness',
    shortTitle: 'Fitness',
    description:
        'Make energy, movement, and recovery a foundation for your purpose.',
    icon: Icons.directions_run_rounded,
    color: Color(0xFFFF8C80),
    outcome: 'Training plans and healthy habits',
  ),
  Pillar(
    title: 'Mental Wellness',
    shortTitle: 'Wellness',
    description:
        'Develop resilient attention, emotional clarity, and healthy inner rhythms.',
    icon: Icons.spa_outlined,
    color: Color(0xFFC7B4FF),
    outcome: 'Mindfulness and restorative practice',
  ),
  Pillar(
    title: 'Spiritual Growth',
    shortTitle: 'Wisdom',
    description:
        'Explore purpose, compassion, gratitude, and wisdom with openness and respect.',
    icon: Icons.auto_awesome_outlined,
    color: Color(0xFFF7B6D2),
    outcome: 'Reflection and values-based living',
  ),
  Pillar(
    title: 'Leadership',
    shortTitle: 'Leadership',
    description:
        'Lead with courage, humility, and responsibility for the people around you.',
    icon: Icons.diversity_1_outlined,
    color: Color(0xFF7FE4D4),
    outcome: 'Teams, service, and leadership labs',
  ),
  Pillar(
    title: 'Communication',
    shortTitle: 'Voice',
    description:
        'Listen deeply, express clearly, and make connection possible.',
    icon: Icons.forum_outlined,
    color: Color(0xFFA8C7FF),
    outcome: 'Dialogue and relationship practice',
  ),
  Pillar(
    title: 'Technology',
    shortTitle: 'Technology',
    description:
        'Use technology thoughtfully to expand human capability and access.',
    icon: Icons.memory_outlined,
    color: Color(0xFFB5A6FF),
    outcome: 'AI literacy and ethical building',
  ),
  Pillar(
    title: 'Creativity',
    shortTitle: 'Create',
    description:
        'Cultivate imagination—the power to envision what does not yet exist.',
    icon: Icons.palette_outlined,
    color: Color(0xFFFFA9A1),
    outcome: 'Creative practice and expression',
  ),
  Pillar(
    title: 'Finance',
    shortTitle: 'Finance',
    description:
        'Create stability and abundance while widening opportunity for others.',
    icon: Icons.account_balance_wallet_outlined,
    color: Color(0xFFE5D075),
    outcome: 'Financial literacy and ethical wealth',
  ),
  Pillar(
    title: 'Relationships',
    shortTitle: 'Relations',
    description:
        'Nurture the trust, care, and communication that make communities strong.',
    icon: Icons.favorite_border_rounded,
    color: Color(0xFFF3A8C6),
    outcome: 'Family, friendship, and connection',
  ),
  Pillar(
    title: 'Society',
    shortTitle: 'Society',
    description: 'Move from concern to meaningful action in your community.',
    icon: Icons.groups_2_outlined,
    color: Color(0xFF82D9AB),
    outcome: 'Volunteering and civic contribution',
  ),
  Pillar(
    title: 'Environment',
    shortTitle: 'Planet',
    description:
        'Live as a thoughtful caretaker of the natural world we share.',
    icon: Icons.eco_outlined,
    color: Color(0xFF9DDB86),
    outcome: 'Sustainable habits and initiatives',
  ),
  Pillar(
    title: 'Legacy',
    shortTitle: 'Legacy',
    description:
        'Direct your gifts toward a contribution that outlives the moment.',
    icon: Icons.public_outlined,
    color: Color(0xFFFFC46A),
    outcome: 'Long-term impact and mentoring',
  ),
];
