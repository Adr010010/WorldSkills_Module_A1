class RankingsModel{
  final String username;
  final int time;
  final int score;

  RankingsModel({
    required this.username,
    required this.score,
    required this.time
  });
}

class RankingsStore {
  static final List<RankingsModel> ranks = [];

  static void add(RankingsModel model){
    ranks.add(model);
  }

  static List<RankingsModel> getAll(){
    ranks.sort((a, b)=> b.score.compareTo(a.score));
    return ranks;
  }
}