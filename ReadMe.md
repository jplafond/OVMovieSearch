# OV Movie Search

This is a quick take home project to search for movie results using the OMDB API interface by Jp LaFond.

There were some questions that were asked about this project and how I developed it:

## At a high level, how does your app work?

The main view is the `SearchResultView` that allows the user to search for a movie by a title entered in to a text field.

Upon pressing the search button, a network call is made to OMDB to try to find out if that movie title exists.

The data entered by the user is normalized to strip characters that made break our API call. ie; <title>&invalidArgument=SomethingThatCouldBeBad would remove the &= characters, so that the string becomes a title that will probably not be present, which is a safer result.

Depending on the results, either successful results will be presented below the entry area.

These results include title, poster image (if applicable, or a placeholder, if not present), number of stars, and the plot of the film.

Failure will typically show "Movie Not Found!" or specific error messages from OMDB, if a different message is shown.

The poster image leverages asyncimages to present the poster image.

Network results leverage the `Codable` protocols to easily convert JSON decoding.

## What design choices did you make and why?

I broke down the project, as I typically do, in terms of models, views, and utility functionality to aid in others reading and understanding my code for features.

The first thing I did was create the `StarView` and the `StarValue` model that normalizes the data to ensure that if OMDB sends something that is outside of the expected string representation of 0-10.0 float values, they're normalized away. That gave me the first group of unit tests to make sure that we could handle proper imdbRating values.

The second thing that I did was create the movie result parsing for successful, failure, and error handling. The JSON parsing and validation gave us me the second group of unit tests.

I also separated the concrete network results what OMDB could give us from the `Movie` model (success, failure, error) that will be used by the `SearchResultsView`.

Then the various views: `MovieView`, `FailureView`, and `SearchResultView` were created and tested with the lower level models.

Lastly, I created the `OMDBCall` to make the network call and stitch it all together, so that I could verify that everything fit together, as it should.

## What documentation, websites, papers, etc... did you consult for this assignment?

Initially, I checked out OMDBApi.com to see how the API calls worked and better understood the JSON coming back for the success and failure cases. I checked out Apple documentation for parts of the SDK that I didn't remember the exact calls for. There was some googling to access the proper apple documentation, rather than using Apple's search.

There was a brief use of Apple's SF Symbols to pick the proper built-in symbol as a placeholder image for loading and failing post images.

## What third-party libraries or other tools does your application use? How did you choose each library or framework you used?

The only one I really used was SF Symbol to look through the Apple built in images, as well as xcode, iPhone simulator, and the accessibility inspector, so that I could verify the voice over for the `StarView` to make sure it was working as expected.

## How long did you spend on this exercise? If you had unlimited time to spend on this, how would you spend it and how would you prioritize each item?

About 4-5 hours across two days, the joy of contractors visiting and other home chaos.

If I had unlimited time, I would probably had spent more time on accessibility and ensuring that dynamic type worked properly. I gave it a quick spot check and enormous font sized was still legible.

I probably would have ensured that the text field/search button stacked vertically for larger font sizes and compact screens.

The lower priority issues would probably have been incorporating more movie result information, such as actors, year of presentation, etc...

And another useful change would be to better understand the OMDBApi in hopes of showing better results when there are series or TV shows, such as the Star Trek, Star Wars, John Wick, etc... movie franchises.

## If you were unable to finish the exercise, what issues did you face and how did you plan on finishing the exercise?

I was able to complete it.

Thank you for this opportunity.