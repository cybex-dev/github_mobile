String getGitHubAuthToken() {
  const value = String.fromEnvironment('GITHUB_AUTH_TOKEN', defaultValue: "");
  return value;
}