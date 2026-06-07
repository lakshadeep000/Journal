class SpellCheckService {
  final Set<String> _dict = {};

  SpellCheckService() {
    _init();
  }

  void _init() {
    _dict.addAll(_commonWords);
    _dict.addAll(_journalTerms);
  }

  bool isCorrect(String word) {
    if (word.isEmpty) return true;
    if (word.length <= 1) return true;
    if (RegExp(r'^[A-Z]').hasMatch(word)) return true;
    return _dict.contains(word.toLowerCase());
  }

  String suggestCorrection(String word) {
    if (word.isEmpty || word.length <= 1) return word;
    final lower = word.toLowerCase();
    if (_dict.contains(lower)) return word;

    String best = word;
    int bestDist = 3;
    for (final entry in _dict) {
      if ((entry.length - lower.length).abs() > 2) continue;
      final dist = _levenshtein(lower, entry);
      if (dist < bestDist) {
        bestDist = dist;
        best = entry;
      }
    }
    return bestDist < 3 ? (RegExp(r'^[A-Z]').hasMatch(word) ? _capitalize(best) : best) : word;
  }

  String autoCorrect(String text) {
    final buf = StringBuffer();
    final wordBuf = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final char = text[i];
      if (RegExp(r'[a-zA-Z]').hasMatch(char)) {
        wordBuf.write(char);
      } else {
        if (wordBuf.isNotEmpty) {
          buf.write(suggestCorrection(wordBuf.toString()));
          wordBuf.clear();
        }
        buf.write(char);
      }
    }
    if (wordBuf.isNotEmpty) {
      buf.write(suggestCorrection(wordBuf.toString()));
    }
    return buf.toString();
  }

  int _levenshtein(String a, String b) {
    final m = a.length, n = b.length;
    final dp = List.generate(m + 1, (_) => List.filled(n + 1, 0));
    for (var i = 0; i <= m; i++) dp[i][0] = i;
    for (var j = 0; j <= n; j++) dp[0][j] = j;
    for (var i = 1; i <= m; i++) {
      for (var j = 1; j <= n; j++) {
        dp[i][j] = (a[i - 1] == b[j - 1])
            ? dp[i - 1][j - 1]
            : 1 + [dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]].reduce((x, y) => x < y ? x : y);
      }
    }
    return dp[m][n];
  }

  String _capitalize(String s) => s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  static const _commonWords = {
    'a', 'about', 'above', 'across', 'add', 'after', 'again', 'against',
    'ago', 'all', 'almost', 'alone', 'along', 'already', 'also', 'although',
    'always', 'am', 'among', 'an', 'and', 'animal', 'another', 'answer',
    'any', 'anything', 'anyway', 'apart', 'appear', 'apple', 'are', 'area',
    'around', 'as', 'ask', 'at', 'away', 'back', 'bad', 'base', 'be', 'bear',
    'because', 'become', 'bed', 'been', 'before', 'begin', 'behind', 'being',
    'believe', 'below', 'best', 'better', 'between', 'big', 'bit', 'black',
    'blue', 'body', 'book', 'both', 'bottom', 'box', 'boy', 'bring', 'brown',
    'build', 'business', 'but', 'buy', 'by', 'call', 'came', 'can', 'car',
    'care', 'carry', 'case', 'cause', 'centre', 'certain', 'change', 'check',
    'child', 'children', 'choose', 'city', 'class', 'clean', 'clear', 'close',
    'cold', 'come', 'common', 'company', 'complete', 'computer', 'consider',
    'contain', 'control', 'cook', 'cool', 'corner', 'cost', 'could', 'count',
    'country', 'course', 'cover', 'create', 'cross', 'cry', 'current', 'cut',
    'dark', 'day', 'dead', 'deal', 'dear', 'death', 'decide', 'deep', 'develop',
    'die', 'difference', 'different', 'difficult', 'dinner', 'direction', 'do',
    'does', 'dog', 'done', 'door', 'doubt', 'down', 'draw', 'dream', 'drink',
    'drive', 'drop', 'dry', 'during', 'each', 'early', 'earth', 'east', 'easy',
    'eat', 'edge', 'effect', 'effort', 'eight', 'either', 'end', 'energy',
    'enough', 'enter', 'especially', 'even', 'evening', 'event', 'ever',
    'every', 'everything', 'exact', 'example', 'except', 'expect', 'explain',
    'extra', 'eye', 'face', 'fact', 'fail', 'fall', 'family', 'far', 'fast',
    'father', 'feel', 'feeling', 'feet', 'few', 'field', 'fight', 'figure',
    'fill', 'final', 'finally', 'find', 'fine', 'finish', 'fire', 'first',
    'fish', 'five', 'floor', 'follow', 'food', 'foot', 'for', 'force', 'form',
    'forward', 'four', 'free', 'fresh', 'friend', 'from', 'front', 'full',
    'fun', 'future', 'game', 'garden', 'general', 'get', 'girl', 'give',
    'glad', 'glass', 'go', 'god', 'gold', 'good', 'got', 'great', 'green',
    'ground', 'group', 'grow', 'guess', 'gun', 'half', 'hand', 'happen',
    'happy', 'hard', 'has', 'have', 'he', 'head', 'health', 'hear', 'heart',
    'heavy', 'help', 'here', 'high', 'history', 'hit', 'hold', 'home',
    'hope', 'horse', 'hospital', 'hot', 'hour', 'house', 'how', 'however',
    'human', 'hundred', 'i', 'idea', 'if', 'imagine', 'important', 'in',
    'include', 'increase', 'indeed', 'inside', 'instead', 'interest', 'into',
    'involve', 'is', 'issue', 'it', 'its', 'itself', 'job', 'join', 'just',
    'keep', 'key', 'kill', 'kind', 'king', 'kitchen', 'know', 'land', 'language',
    'large', 'last', 'late', 'later', 'laugh', 'law', 'lay', 'lead', 'learn',
    'leave', 'left', 'less', 'let', 'letter', 'level', 'lie', 'life', 'light',
    'like', 'likely', 'line', 'list', 'listen', 'little', 'live', 'local',
    'long', 'look', 'lord', 'lose', 'loss', 'lot', 'love', 'low', 'luck',
    'lunch', 'machine', 'main', 'major', 'make', 'man', 'many', 'mark', 'market',
    'matter', 'may', 'maybe', 'me', 'mean', 'measure', 'meet', 'member',
    'memory', 'mention', 'message', 'method', 'might', 'mind', 'minute',
    'miss', 'model', 'moment', 'money', 'month', 'more', 'morning', 'most',
    'mother', 'move', 'much', 'music', 'must', 'my', 'name', 'nation', 'near',
    'necessary', 'need', 'never', 'new', 'news', 'next', 'nice', 'night',
    'no', 'none', 'nor', 'north', 'not', 'note', 'nothing', 'notice', 'now',
    'number', 'occur', 'of', 'off', 'offer', 'office', 'often', 'old', 'on',
    'once', 'one', 'only', 'open', 'operation', 'opinion', 'or', 'order',
    'other', 'our', 'out', 'outside', 'over', 'own', 'page', 'paint', 'paper',
    'parent', 'park', 'part', 'particular', 'party', 'pass', 'past', 'pattern',
    'pay', 'people', 'per', 'perhaps', 'period', 'person', 'pick', 'picture',
    'piece', 'place', 'plan', 'plant', 'play', 'point', 'poor', 'power',
    'president', 'press', 'pretty', 'price', 'problem', 'process', 'produce',
    'product', 'program', 'project', 'proper', 'prove', 'provide', 'public',
    'pull', 'purpose', 'push', 'put', 'question', 'quick', 'quickly', 'quiet',
    'quite', 'race', 'rain', 'raise', 'range', 'rate', 'rather', 'reach',
    'read', 'ready', 'real', 'reality', 'realize', 'really', 'reason',
    'receive', 'recent', 'recognize', 'record', 'red', 'reduce', 'reflect',
    'region', 'reject', 'relate', 'relationship', 'religious', 'remain',
    'remember', 'remove', 'report', 'represent', 'require', 'research',
    'resource', 'respond', 'rest', 'result', 'return', 'reveal', 'rich',
    'right', 'rise', 'risk', 'road', 'rock', 'role', 'room', 'rule', 'run',
    'safe', 'safety', 'sale', 'same', 'save', 'say', 'scene', 'school',
    'science', 'season', 'second', 'section', 'security', 'see', 'seed',
    'seek', 'seem', 'select', 'self', 'sell', 'send', 'sense', 'serious',
    'serve', 'service', 'set', 'settle', 'seven', 'several', 'shake', 'shall',
    'shape', 'share', 'she', 'short', 'should', 'shoulder', 'show', 'side',
    'sign', 'significant', 'similar', 'simple', 'simply', 'since', 'sing',
    'single', 'sister', 'sit', 'situation', 'six', 'size', 'skill', 'sleep',
    'slight', 'slow', 'slowly', 'small', 'smile', 'so', 'social', 'soft',
    'some', 'someone', 'something', 'sometimes', 'son', 'soon', 'sort',
    'sound', 'south', 'space', 'speak', 'special', 'specific', 'speed',
    'spend', 'spring', 'staff', 'stage', 'stand', 'standard', 'star', 'start',
    'state', 'station', 'stay', 'step', 'still', 'stop', 'store', 'story',
    'straight', 'strange', 'street', 'strength', 'strike', 'strong', 'student',
    'study', 'subject', 'success', 'such', 'sudden', 'suggest', 'summer',
    'sun', 'supply', 'support', 'sure', 'surprise', 'sweet', 'swim', 'swing',
    'system', 'table', 'take', 'talk', 'task', 'tax', 'tea', 'teach', 'teacher',
    'team', 'tell', 'ten', 'tend', 'term', 'test', 'than', 'thank', 'that',
    'the', 'their', 'them', 'themselves', 'then', 'there', 'therefore',
    'these', 'they', 'thick', 'thin', 'thing', 'think', 'third', 'this',
    'those', 'though', 'thought', 'thousand', 'three', 'through', 'throughout',
    'throw', 'thus', 'till', 'time', 'to', 'today', 'together', 'tomorrow',
    'tone', 'too', 'top', 'total', 'touch', 'toward', 'town', 'track', 'trade',
    'train', 'travel', 'treat', 'tree', 'trial', 'trip', 'trouble', 'true',
    'truth', 'try', 'turn', 'two', 'type', 'under', 'understand', 'unit',
    'unless', 'until', 'up', 'upon', 'us', 'use', 'usually', 'value', 'various',
    'very', 'view', 'village', 'visit', 'voice', 'wait', 'walk', 'wall',
    'want', 'war', 'warm', 'warn', 'wash', 'waste', 'watch', 'water', 'way',
    'we', 'weak', 'wealth', 'wear', 'weather', 'week', 'weight', 'welcome',
    'well', 'west', 'western', 'wet', 'what', 'whatever', 'wheel', 'when',
    'where', 'whether', 'which', 'while', 'white', 'who', 'whole', 'whom',
    'whose', 'why', 'wide', 'wife', 'wild', 'will', 'win', 'wind', 'window',
    'winter', 'wish', 'with', 'within', 'without', 'woman', 'wonder', 'wood',
    'word', 'work', 'worker', 'world', 'worry', 'would', 'write', 'writer',
    'wrong', 'yard', 'year', 'yes', 'yesterday', 'yet', 'you', 'young',
    'your', 'yourself',
  };

  static const _journalTerms = {
    'coding', 'emails', 'meetings', 'office', 'projects', 'tasks',
    'workout', 'workouts', 'running', 'gym', 'sleeping', 'meditating',
    'meditation', 'water', 'gaming', 'movies', 'reading', 'park', 'friends',
    'relaxing', 'cleaning', 'fixing', 'groceries', 'chores', 'cooking',
    'lunch', 'dinner', 'breakfast', 'shower', 'commute', 'commuting',
    'yoga', 'walking', 'hiking', 'biking', 'swimming', 'drawing',
    'writing', 'studying', 'learning', 'planning', 'organizing',
    'laundry', 'shopping', 'bills', 'banking', 'gardening',
    'socializing', 'networking', 'painting', 'photography',
    'podcast', 'music', 'tv', 'youtube',
  };
}
