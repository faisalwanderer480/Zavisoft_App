class DataSourceException implements Exception {
  final String message;
  DataSourceException(this.message);

  @override
  String toString() => message;
}

enum DataSource {
  DEFAULT,
  NO_INTERNET,
  UNAUTHORISED,
  NOT_FOUND,
  SERVER_ERROR;

  DataSourceException getFailure() {
    switch (this) {
      case DataSource.NO_INTERNET:
        return DataSourceException('No internet connection');
      case DataSource.UNAUTHORISED:
        return DataSourceException('Unauthorised. Please login again.');
      case DataSource.NOT_FOUND:
        return DataSourceException('Resource not found');
      case DataSource.SERVER_ERROR:
        return DataSourceException('Server error. Try again later.');
      default:
        return DataSourceException('Something went wrong');
    }
  }
}
