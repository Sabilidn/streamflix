import 'package:bloc/bloc.dart';
import 'package:streamflix/models/content_model.dart';
import 'package:streamflix/cubits/content/content_state.dart';

class ContentCubit extends Cubit<ContentState> {
  ContentCubit() : super(ContentInitial());

  Future<void> loadContent() async {
    emit(ContentLoading());
    
    try {
      // In a real app, you would fetch this from an API
      // For now, we'll simulate loading with dummy data
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulate API response with dummy data
      final featuredContent = _getDummyFeaturedContent();
      final trendingContent = _getDummyTrendingContent();
      final movies = _getDummyMovies();
      final series = _getDummySeries();
      final continueWatching = _getDummyContinueWatching();

      emit(ContentLoaded(
        featuredContent: featuredContent,
        trendingContent: trendingContent,
        movies: movies,
        series: series,
        continueWatching: continueWatching,
      ));
    } catch (e) {
      emit(ContentError('Failed to load content: $e'));
    }
  }

  List<Content> _getDummyFeaturedContent() {
    return [
      Content(
        id: '1',
        title: 'Stranger Things',
        description: 'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces and one strange little girl.',
        type: 'series',
        genres: ['Sci-Fi', 'Horror', 'Drama'],
        releaseYear: 2016,
        duration: '50m',
        rating: 'TV-14',
        posterUrl: 'assets/images/stranger_things_poster.jpg',
        thumbnailUrl: 'assets/images/stranger_things_thumb.jpg',
        videoUrl: '',
        trailerUrl: '',
        quality: ['4K', 'HD'],
        languages: ['English'],
        imdbRating: 8.7,
        seasons: [],
        isFeatured: true,
        isTrending: true,
        viewCount: 15000000,
        cast: ['Millie Bobby Brown', 'Finn Wolfhard', 'Winona Ryder'],
        director: ['The Duffer Brothers'],
        tags: ['supernatural', '80s', 'mystery'],
      ),
    ];
  }

  List<Content> _getDummyTrendingContent() {
    return [
      Content(
        id: '2',
        title: 'The Witcher',
        description: 'Geralt of Rivia, a mutated monster-hunter for hire, journeys toward his destiny in a turbulent world where people often prove more wicked than beasts.',
        type: 'series',
        genres: ['Fantasy', 'Action', 'Adventure'],
        releaseYear: 2019,
        duration: '60m',
        rating: 'TV-MA',
        posterUrl: 'assets/images/witcher_poster.jpg',
        thumbnailUrl: 'assets/images/witcher_thumb.jpg',
        videoUrl: '',
        trailerUrl: '',
        quality: ['4K', 'HD'],
        languages: ['English'],
        imdbRating: 8.2,
        seasons: [],
        isFeatured: false,
        isTrending: true,
        viewCount: 12000000,
        cast: ['Henry Cavill', 'Anya Chalotra', 'Freya Allan'],
        director: ['Lauren Schmidt Hissrich'],
        tags: ['fantasy', 'monsters', 'magic'],
      ),
    ];
  }

  List<Content> _getDummyMovies() {
    return [
      Content(
        id: '3',
        title: 'Extraction',
        description: 'A hardened mercenary\'s mission becomes a soul-searching race to survive when he\'s sent into Bangladesh to rescue a drug lord\'s kidnapped son.',
        type: 'movie',
        genres: ['Action', 'Thriller'],
        releaseYear: 2020,
        duration: '1h 56m',
        rating: 'R',
        posterUrl: 'assets/images/extraction_poster.jpg',
        thumbnailUrl: 'assets/images/extraction_thumb.jpg',
        videoUrl: '',
        trailerUrl: '',
        quality: ['4K', 'HD'],
        languages: ['English'],
        imdbRating: 6.7,
        seasons: [],
        isFeatured: false,
        isTrending: false,
        viewCount: 99000000,
        cast: ['Chris Hemsworth', 'Rudhraksh Jaiswal', 'Randeep Hooda'],
        director: ['Sam Hargrave'],
        tags: ['action', 'mercenary', 'rescue'],
      ),
    ];
  }

  List<Content> _getDummySeries() {
    return [
      Content(
        id: '4',
        title: 'The Crown',
        description: 'Follows the political rivalries and romance of Queen Elizabeth II\'s reign and the events that shaped the second half of the 20th century.',
        type: 'series',
        genres: ['Drama', 'History'],
        releaseYear: 2016,
        duration: '58m',
        rating: 'TV-MA',
        posterUrl: 'assets/images/crown_poster.jpg',
        thumbnailUrl: 'assets/images/crown_thumb.jpg',
        videoUrl: '',
        trailerUrl: '',
        quality: ['4K', 'HD'],
        languages: ['English'],
        imdbRating: 8.6,
        seasons: [],
        isFeatured: false,
        isTrending: false,
        viewCount: 8500000,
        cast: ['Olivia Colman', 'Tobias Menzies', 'Helena Bonham Carter'],
        director: ['Peter Morgan'],
        tags: ['royalty', 'history', 'drama'],
      ),
    ];
  }

  List<Content> _getDummyContinueWatching() {
    return [
      Content(
        id: '5',
        title: 'Money Heist',
        description: 'Eight thieves take hostages and lock themselves in the Royal Mint of Spain as a criminal mastermind manipulates the police to carry out his plan.',
        type: 'series',
        genres: ['Crime', 'Drama', 'Thriller'],
        releaseYear: 2017,
        duration: '70m',
        rating: 'TV-MA',
        posterUrl: 'assets/images/money_heist_poster.jpg',
        thumbnailUrl: 'assets/images/money_heist_thumb.jpg',
        videoUrl: '',
        trailerUrl: '',
        quality: ['4K', 'HD'],
        languages: ['Spanish'],
        imdbRating: 8.3,
        seasons: [],
        isFeatured: false,
        isTrending: false,
        viewCount: 6500000,
        cast: ['Úrsula Corberó', 'Álvaro Morte', 'Itziar Ituño'],
        director: ['Álex Pina'],
        tags: ['heist', 'crime', 'thriller'],
      ),
    ];
  }
}
