// Package spotifyprivateapi provides a client for accessing Spotify data.
//
// This package scrapes Spotify's public web pages to fetch track, artist,
// and album information without requiring any authentication tokens.
//
// Basic usage:
//
//	client := spotifyprivateapi.NewClient()
//	track, err := client.FetchTrack(ctx, "trackID")
//
// For more examples, see the example directory.
package spotifyprivateapi

// Package structure:
//   - spotify-api-core (main client)
//   - spotify-api-core/models (response types)
//   - spotify-api-core/errors (error types)

