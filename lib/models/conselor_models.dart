class CounselorModels {
  final String name;
  final List<String> tags;
  final String rating;
  final String description;
  final String imageUrl;

  const CounselorModels({
    required this.name,
    required this.tags,
    required this.rating,
    required this.description,
    required this.imageUrl,
  });
}

// Sample counselor data
final dummyCounselors = [
  CounselorModels(
    name: 'Ms. Nadine Pratama, B.Psych., M.Psych.',
    tags: ['Academic', 'Tips'],
    rating: '4.9',
    description:
        'Over 8 years of experience supporting clients with a wide range of mental health concerns.',
    imageUrl:
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=300',
  ),
  CounselorModels(
    name: 'Ms. Samantha Ng, B.Ed., M.Ed.',
    tags: ['Academic', 'All'],
    rating: '4.9',
    description:
        'Over 8 years of experience helping university students manage their mental well-being.',
    imageUrl:
        'https://images.unsplash.com/photo-1580894732444-8ecded7900cd?q=80&w=300',
  ),
  CounselorModels(
    name: 'Ms. Cheryl Tan, B.Psych., M.Psych.',
    tags: ['Academic', 'Family'],
    rating: '4.9',
    description:
        'Over 8 years of experience helping university students manage their mental well-being.',
    imageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=300',
  ),
  CounselorModels(
    name: 'Ms. Illiyin, B.Psych., M.Psych.',
    tags: ['Academic', 'Family'],
    rating: '4.9',
    description:
        'Over 8 years of experience helping university students manage their mental well-being.',
    imageUrl:
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=300',
  ),
];