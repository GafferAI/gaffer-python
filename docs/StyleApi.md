# gaffer.StyleApi

All URIs are relative to *https://api.gaffer.team*

Method | HTTP request | Description
------------- | ------------- | -------------
[**compare_player_style**](StyleApi.md#compare_player_style) | **GET** /v1/players/{id}/style/compare/{other_id} | Compare two players&#39; style
[**get_player_style**](StyleApi.md#get_player_style) | **GET** /v1/players/{id}/style | Get a player&#39;s style traits
[**get_similar_style_players**](StyleApi.md#get_similar_style_players) | **GET** /v1/players/{id}/style/similar | Get the most similar players by style
[**list_style_traits**](StyleApi.md#list_style_traits) | **GET** /v1/style/traits | List style traits
[**search_style_players**](StyleApi.md#search_style_players) | **GET** /v1/style/players | Search players by style traits


# **compare_player_style**
> TraitComparison compare_player_style(id, other_id, id_source=id_source)

Compare two players' style

Compares the career style profiles of two players: their overall similarity, each trait's part in it, and the traits side by side. Profiles are built only from matches in competitions your license covers. Returns 400 when both ids are the same player, and 403 when either player has data but none of it is covered. On errors, `detail` names the player that failed.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.trait_comparison import TraitComparison
from gaffer.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.gaffer.team
# See configuration.py for a list of all supported configuration parameters.
configuration = gaffer.Configuration(
    host = "https://api.gaffer.team"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: apiToken
configuration.api_key['apiToken'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['apiToken'] = 'Bearer'

# Enter a context with an instance of the API client
with gaffer.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = gaffer.StyleApi(api_client)
    id = 56 # int | 
    other_id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)

    try:
        # Compare two players' style
        api_response = api_instance.compare_player_style(id, other_id, id_source=id_source)
        print("The response of StyleApi->compare_player_style:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling StyleApi->compare_player_style: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **other_id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 

### Return type

[**TraitComparison**](TraitComparison.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The comparison. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed or a parameter is invalid. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include this endpoint&#39;s group at all, checked before anything else, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | No style profile can be built. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when they have no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered open-play minutes are below the minimum for a profile; that last check runs after the 403. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_player_style**
> PlayerTraits get_player_style(id, id_source=id_source, season=season, club_id=club_id)

Get a player's style traits

Traits over the matches selected by `season` and `club_id`. Without `season`, over the player's last finished season and the season in progress: the latest season with matches in a covered competition whose season has ended, plus the matches of seasons that have not ended. Each match counts in proportion to its open-play minutes. Filters combine: every season listed, at the club when one is given. Each filter must match: a season or club with no matches for the player returns 404 `no-data`, even when the other filters match. Only matches in competitions your license covers are used, and `scope` lists what went in. Returns 403 when the player has data in the selected scope but none of it is covered.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.player_traits import PlayerTraits
from gaffer.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.gaffer.team
# See configuration.py for a list of all supported configuration parameters.
configuration = gaffer.Configuration(
    host = "https://api.gaffer.team"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: apiToken
configuration.api_key['apiToken'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['apiToken'] = 'Bearer'

# Enter a context with an instance of the API client
with gaffer.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = gaffer.StyleApi(api_client)
    id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    season = ['season_example'] # List[str] | Repeat to select several seasons, e.g. `season=2023/24&season=2024/25`; their matches are merged. A malformed season such as `2024/99`, or a season given twice, returns 400. (optional)
    club_id = 56 # int | One club. For traits per club, make one request per club. (optional)

    try:
        # Get a player's style traits
        api_response = api_instance.get_player_style(id, id_source=id_source, season=season, club_id=club_id)
        print("The response of StyleApi->get_player_style:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling StyleApi->get_player_style: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **season** | [**List[str]**](str.md)| Repeat to select several seasons, e.g. &#x60;season&#x3D;2023/24&amp;season&#x3D;2024/25&#x60;; their matches are merged. A malformed season such as &#x60;2024/99&#x60;, or a season given twice, returns 400. | [optional] 
 **club_id** | **int**| One club. For traits per club, make one request per club. | [optional] 

### Return type

[**PlayerTraits**](PlayerTraits.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The player&#39;s traits over the selected scope. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed or a parameter is invalid. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include this endpoint&#39;s group at all, checked before anything else, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | No style profile can be built. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when they have no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered open-play minutes are below the minimum for a profile; that last check runs after the 403. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_similar_style_players**
> SimilarPlayers get_similar_style_players(id, id_source=id_source, limit=limit, min_evidence=min_evidence)

Get the most similar players by style

Ranks other players by similarity between career style profiles, most similar first; ties are ordered by id. Profiles are built only from matches in competitions your license covers, so players without enough covered open-play minutes for a profile never appear. Returns 403 when the player has data but none of it is covered.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.similar_players import SimilarPlayers
from gaffer.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.gaffer.team
# See configuration.py for a list of all supported configuration parameters.
configuration = gaffer.Configuration(
    host = "https://api.gaffer.team"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: apiToken
configuration.api_key['apiToken'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['apiToken'] = 'Bearer'

# Enter a context with an instance of the API client
with gaffer.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = gaffer.StyleApi(api_client)
    id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    limit = 10 # int | The number of players to give. A value that is not in the range 1 to 50 gives 400. (optional) (default to 10)
    min_evidence = 0 # float | Gives only the players whose `evidence` is at least this value. The comparison uses the rounded value in the response. It does not apply to the player in the path or in `player_id`. A value that is not in the range 0 to 1 gives 400. (optional) (default to 0)

    try:
        # Get the most similar players by style
        api_response = api_instance.get_similar_style_players(id, id_source=id_source, limit=limit, min_evidence=min_evidence)
        print("The response of StyleApi->get_similar_style_players:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling StyleApi->get_similar_style_players: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **limit** | **int**| The number of players to give. A value that is not in the range 1 to 50 gives 400. | [optional] [default to 10]
 **min_evidence** | **float**| Gives only the players whose &#x60;evidence&#x60; is at least this value. The comparison uses the rounded value in the response. It does not apply to the player in the path or in &#x60;player_id&#x60;. A value that is not in the range 0 to 1 gives 400. | [optional] [default to 0]

### Return type

[**SimilarPlayers**](SimilarPlayers.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The most similar players. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed or a parameter is invalid. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include this endpoint&#39;s group at all, checked before anything else, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | No style profile can be built. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when they have no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered open-play minutes are below the minimum for a profile; that last check runs after the 403. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_style_traits**
> TraitCatalog list_style_traits()

List style traits

Every trait key that can appear in style responses, with what it measures. A trait is marked deprecated before it is removed.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.trait_catalog import TraitCatalog
from gaffer.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.gaffer.team
# See configuration.py for a list of all supported configuration parameters.
configuration = gaffer.Configuration(
    host = "https://api.gaffer.team"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: apiToken
configuration.api_key['apiToken'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['apiToken'] = 'Bearer'

# Enter a context with an instance of the API client
with gaffer.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = gaffer.StyleApi(api_client)

    try:
        # List style traits
        api_response = api_instance.list_style_traits()
        print("The response of StyleApi->list_style_traits:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling StyleApi->list_style_traits: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**TraitCatalog**](TraitCatalog.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The trait catalog. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include this endpoint&#39;s group at all, checked before anything else, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search_style_players**
> TraitSearch search_style_players(trait, player_id=player_id, id_source=id_source, limit=limit, min_evidence=min_evidence)

Search players by style traits

Gives the players whose career style profile is nearest to the trait values that you request. The nearest player is first. To find the players that are nearest to one player on some traits, give `player_id`. [Search by traits](https://docs.gaffer.team/style#search-by-traits) tells how the targets and the distance work.

A profile uses only the matches in the competitions that your license covers. Thus, a player who does not have enough covered open-play minutes for a profile is not in the results.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.trait_search import TraitSearch
from gaffer.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://api.gaffer.team
# See configuration.py for a list of all supported configuration parameters.
configuration = gaffer.Configuration(
    host = "https://api.gaffer.team"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: apiToken
configuration.api_key['apiToken'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['apiToken'] = 'Bearer'

# Enter a context with an instance of the API client
with gaffer.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = gaffer.StyleApi(api_client)
    trait = ['trait_example'] # List[str] | A trait key from /v1/style/traits, with an optional target from -1 to 1, for example `pressing:-0.5`. Give the parameter one time for each trait. [Search by traits](https://docs.gaffer.team/style#search-by-traits) gives the default targets and the errors.
    player_id = 56 # int | The player whose career style profile gives the default targets. That player is not in the results. If the player has no profile, you get the same error as on /v1/players/{id}/style/similar. (optional)
    id_source = gaffer.ExternalSource() # ExternalSource | Read `player_id` as an id at this provider, not as our id. You must also give `player_id`. If we have no link for the id, you get 404. (optional)
    limit = 10 # int | The number of players to give. A value that is not in the range 1 to 50 gives 400. (optional) (default to 10)
    min_evidence = 0 # float | Gives only the players whose `evidence` is at least this value. The comparison uses the rounded value in the response. It does not apply to the player in the path or in `player_id`. A value that is not in the range 0 to 1 gives 400. (optional) (default to 0)

    try:
        # Search players by style traits
        api_response = api_instance.search_style_players(trait, player_id=player_id, id_source=id_source, limit=limit, min_evidence=min_evidence)
        print("The response of StyleApi->search_style_players:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling StyleApi->search_style_players: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **trait** | [**List[str]**](str.md)| A trait key from /v1/style/traits, with an optional target from -1 to 1, for example &#x60;pressing:-0.5&#x60;. Give the parameter one time for each trait. [Search by traits](https://docs.gaffer.team/style#search-by-traits) gives the default targets and the errors. | 
 **player_id** | **int**| The player whose career style profile gives the default targets. That player is not in the results. If the player has no profile, you get the same error as on /v1/players/{id}/style/similar. | [optional] 
 **id_source** | [**ExternalSource**](.md)| Read &#x60;player_id&#x60; as an id at this provider, not as our id. You must also give &#x60;player_id&#x60;. If we have no link for the id, you get 404. | [optional] 
 **limit** | **int**| The number of players to give. A value that is not in the range 1 to 50 gives 400. | [optional] [default to 10]
 **min_evidence** | **float**| Gives only the players whose &#x60;evidence&#x60; is at least this value. The comparison uses the rounded value in the response. It does not apply to the player in the path or in &#x60;player_id&#x60;. A value that is not in the range 0 to 1 gives 400. | [optional] [default to 0]

### Return type

[**TraitSearch**](TraitSearch.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The closest players. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed or a parameter is invalid. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include this endpoint&#39;s group at all, checked before anything else, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | No style profile can be built. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when they have no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered open-play minutes are below the minimum for a profile; that last check runs after the 403. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

