# gaffer.ProfilesApi

All URIs are relative to *https://api.gaffer.team*

Method | HTTP request | Description
------------- | ------------- | -------------
[**compare_player_with_profile**](ProfilesApi.md#compare_player_with_profile) | **GET** /v1/profiles/{profile_id}/players/{player_id} | Compare a player with a profile
[**create_profile**](ProfilesApi.md#create_profile) | **POST** /v1/profiles | Create a profile
[**delete_profile**](ProfilesApi.md#delete_profile) | **DELETE** /v1/profiles/{profile_id} | Delete a profile
[**get_profile**](ProfilesApi.md#get_profile) | **GET** /v1/profiles/{profile_id} | Get a profile
[**list_profiles**](ProfilesApi.md#list_profiles) | **GET** /v1/profiles | List your profiles
[**search_players_by_targets**](ProfilesApi.md#search_players_by_targets) | **POST** /v1/profiles/search | Search players without saving a profile
[**search_profile_players**](ProfilesApi.md#search_profile_players) | **GET** /v1/profiles/{profile_id}/players | Search players by profile
[**update_profile**](ProfilesApi.md#update_profile) | **PUT** /v1/profiles/{profile_id} | Edit a profile


# **compare_player_with_profile**
> ProfileComparison compare_player_with_profile(profile_id, player_id, id_source=id_source, season=season, competition_id=competition_id)

Compare a player with a profile

Shows how far one player is from the profile, overall and on each trait with a target. The distance is the same as in the search with the same `season` and `competition_id`, and the filters work in the same way.

Only matches in competitions your license covers are used. Returns 403 when your license no longer includes a group the profile uses, does not cover every competition in `competition_id` for every group the profile uses, or when the player has data in the selected matches but none of it is covered for one of those groups. Returns 404 when the player does not have enough minutes in every group the profile uses. A trait that was removed from the API after you saved the profile is ignored; when no targets are left, you get 409. A trait without a value for the player is null and does not count.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.profile_comparison import ProfileComparison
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
    api_instance = gaffer.ProfilesApi(api_client)
    profile_id = 56 # int | The id of a saved profile. A profile of another account returns 404.
    player_id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    season = ['season_example'] # List[str] | Repeat to select several seasons, e.g. `season=2023/24&season=2024/25`; their matches are merged. A malformed season such as `2024/99`, or a season given twice, returns 400. (optional)
    competition_id = [56] # List[int] | An id from /v1/competitions. Repeat to select several competitions, e.g. `competition_id=50&competition_id=56`; their matches are merged. An unknown id, or an id given twice, returns 400. (optional)

    try:
        # Compare a player with a profile
        api_response = api_instance.compare_player_with_profile(profile_id, player_id, id_source=id_source, season=season, competition_id=competition_id)
        print("The response of ProfilesApi->compare_player_with_profile:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->compare_player_with_profile: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **profile_id** | **int**| The id of a saved profile. A profile of another account returns 404. | 
 **player_id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **season** | [**List[str]**](str.md)| Repeat to select several seasons, e.g. &#x60;season&#x3D;2023/24&amp;season&#x3D;2024/25&#x60;; their matches are merged. A malformed season such as &#x60;2024/99&#x60;, or a season given twice, returns 400. | [optional] 
 **competition_id** | [**List[int]**](int.md)| An id from /v1/competitions. Repeat to select several competitions, e.g. &#x60;competition_id&#x3D;50&amp;competition_id&#x3D;56&#x60;; their matches are merged. An unknown id, or an id given twice, returns 400. | [optional] 

### Return type

[**ProfileComparison**](ProfileComparison.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The comparison. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | The player&#39;s traits cannot be calculated. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player, or a saved profile in the path, does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when the player has no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered minutes are below the minimum. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**409** | Every trait the profile had a target on was removed from the API. Edit the profile to use it again. Problem type &#x60;https://api.gaffer.team/problems/no-targets&#x60;. |  -  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create_profile**
> Profile create_profile(body)

Create a profile

Saves a new profile. An account can have at most 1,000 profiles; one more returns 409. Returns 403 when it has targets in a group your license does not include.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile import Profile
from gaffer.models.profile_input import ProfileInput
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
    api_instance = gaffer.ProfilesApi(api_client)
    body = gaffer.ProfileInput() # ProfileInput | 

    try:
        # Create a profile
        api_response = api_instance.create_profile(body)
        print("The response of ProfilesApi->create_profile:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->create_profile: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**ProfileInput**](ProfileInput.md)|  | 

### Return type

[**Profile**](Profile.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | The new profile. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  * Location - The path of the new profile. <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**409** | The account already has the maximum number of saved profiles. Problem type &#x60;https://api.gaffer.team/problems/profile-limit&#x60;. |  -  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **delete_profile**
> delete_profile(profile_id)

Delete a profile

Deletes the profile for every API key of your account. This cannot be undone.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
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
    api_instance = gaffer.ProfilesApi(api_client)
    profile_id = 56 # int | The id of a saved profile. A profile of another account returns 404.

    try:
        # Delete a profile
        api_instance.delete_profile(profile_id)
    except Exception as e:
        print("Exception when calling ProfilesApi->delete_profile: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **profile_id** | **int**| The id of a saved profile. A profile of another account returns 404. | 

### Return type

void (empty response body)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**204** | The profile is deleted. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**404** | The resource does not exist. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60;. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_profile**
> Profile get_profile(profile_id)

Get a profile

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile import Profile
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
    api_instance = gaffer.ProfilesApi(api_client)
    profile_id = 56 # int | The id of a saved profile. A profile of another account returns 404.

    try:
        # Get a profile
        api_response = api_instance.get_profile(profile_id)
        print("The response of ProfilesApi->get_profile:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->get_profile: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **profile_id** | **int**| The id of a saved profile. A profile of another account returns 404. | 

### Return type

[**Profile**](Profile.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The profile. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**404** | The resource does not exist. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60;. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_profiles**
> ProfileList list_profiles(limit=limit, offset=offset)

List your profiles

Lists the saved profiles of your account. Results are ordered by id.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile_list import ProfileList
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
    api_instance = gaffer.ProfilesApi(api_client)
    limit = 20 # int | Values outside 1–100 return 400. (optional) (default to 20)
    offset = 0 # int | An offset past the last result returns an empty page, not an error. Offsets count against the data live at request time, so a data update while you page can shift results by a few items; `data_updated_at` on /health shows when data last changed. (optional) (default to 0)

    try:
        # List your profiles
        api_response = api_instance.list_profiles(limit=limit, offset=offset)
        print("The response of ProfilesApi->list_profiles:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->list_profiles: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| Values outside 1–100 return 400. | [optional] [default to 20]
 **offset** | **int**| An offset past the last result returns an empty page, not an error. Offsets count against the data live at request time, so a data update while you page can shift results by a few items; &#x60;data_updated_at&#x60; on /health shows when data last changed. | [optional] [default to 0]

### Return type

[**ProfileList**](ProfileList.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | A page of profiles. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search_players_by_targets**
> ProfileMatches search_players_by_targets(body, season=season, competition_id=competition_id, limit=limit, min_evidence=min_evidence)

Search players without saving a profile

Searches with the targets in the request body and saves nothing. The search, the filters and the order are the same as on /v1/profiles/{profile_id}/players. Returns 400 for an unknown trait, and 403 when the body has targets in a group your license does not include or when your license does not cover every competition in `competition_id` for every group with targets.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile_matches import ProfileMatches
from gaffer.models.profile_search_input import ProfileSearchInput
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
    api_instance = gaffer.ProfilesApi(api_client)
    body = gaffer.ProfileSearchInput() # ProfileSearchInput | 
    season = ['season_example'] # List[str] | Repeat to select several seasons, e.g. `season=2023/24&season=2024/25`; their matches are merged. A malformed season such as `2024/99`, or a season given twice, returns 400. (optional)
    competition_id = [56] # List[int] | An id from /v1/competitions. Repeat to select several competitions, e.g. `competition_id=50&competition_id=56`; their matches are merged. An unknown id, or an id given twice, returns 400. (optional)
    limit = 10 # int | The number of players to give. A value that is not in the range 1 to 50 gives 400. (optional) (default to 10)
    min_evidence = 0 # float | Gives only the players whose `evidence` is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. (optional) (default to 0)

    try:
        # Search players without saving a profile
        api_response = api_instance.search_players_by_targets(body, season=season, competition_id=competition_id, limit=limit, min_evidence=min_evidence)
        print("The response of ProfilesApi->search_players_by_targets:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->search_players_by_targets: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**ProfileSearchInput**](ProfileSearchInput.md)|  | 
 **season** | [**List[str]**](str.md)| Repeat to select several seasons, e.g. &#x60;season&#x3D;2023/24&amp;season&#x3D;2024/25&#x60;; their matches are merged. A malformed season such as &#x60;2024/99&#x60;, or a season given twice, returns 400. | [optional] 
 **competition_id** | [**List[int]**](int.md)| An id from /v1/competitions. Repeat to select several competitions, e.g. &#x60;competition_id&#x3D;50&amp;competition_id&#x3D;56&#x60;; their matches are merged. An unknown id, or an id given twice, returns 400. | [optional] 
 **limit** | **int**| The number of players to give. A value that is not in the range 1 to 50 gives 400. | [optional] [default to 10]
 **min_evidence** | **float**| Gives only the players whose &#x60;evidence&#x60; is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. | [optional] [default to 0]

### Return type

[**ProfileMatches**](ProfileMatches.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The nearest players. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search_profile_players**
> ProfileMatches search_profile_players(profile_id, season=season, competition_id=competition_id, limit=limit, min_evidence=min_evidence)

Search players by profile

Gives the players nearest to the targets of the profile, nearest first. The order uses the rounded `distance`; ties are ordered by id. Only the traits with a target count, and each counts equally.

`season` and `competition_id` choose the matches that players are measured on; without them, it is their whole career. The filters combine: only matches in the seasons and in the competitions listed count, for the values and for `evidence`. When no player has such matches, `data` is empty.

Only matches in competitions your license covers are used. A player without enough minutes in the selected matches, in every group the profile uses, never appears. Returns 403 when your license no longer includes one of those groups, or does not cover every competition in `competition_id` for every group the profile uses. A trait that was removed from the API after you saved the profile is ignored; when no targets are left, you get 409.

A trait without a value for a player does not count for that player, and `missing` lists it. A player without a value for any trait with a target does not appear.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile_matches import ProfileMatches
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
    api_instance = gaffer.ProfilesApi(api_client)
    profile_id = 56 # int | The id of a saved profile. A profile of another account returns 404.
    season = ['season_example'] # List[str] | Repeat to select several seasons, e.g. `season=2023/24&season=2024/25`; their matches are merged. A malformed season such as `2024/99`, or a season given twice, returns 400. (optional)
    competition_id = [56] # List[int] | An id from /v1/competitions. Repeat to select several competitions, e.g. `competition_id=50&competition_id=56`; their matches are merged. An unknown id, or an id given twice, returns 400. (optional)
    limit = 10 # int | The number of players to give. A value that is not in the range 1 to 50 gives 400. (optional) (default to 10)
    min_evidence = 0 # float | Gives only the players whose `evidence` is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. (optional) (default to 0)

    try:
        # Search players by profile
        api_response = api_instance.search_profile_players(profile_id, season=season, competition_id=competition_id, limit=limit, min_evidence=min_evidence)
        print("The response of ProfilesApi->search_profile_players:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->search_profile_players: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **profile_id** | **int**| The id of a saved profile. A profile of another account returns 404. | 
 **season** | [**List[str]**](str.md)| Repeat to select several seasons, e.g. &#x60;season&#x3D;2023/24&amp;season&#x3D;2024/25&#x60;; their matches are merged. A malformed season such as &#x60;2024/99&#x60;, or a season given twice, returns 400. | [optional] 
 **competition_id** | [**List[int]**](int.md)| An id from /v1/competitions. Repeat to select several competitions, e.g. &#x60;competition_id&#x3D;50&amp;competition_id&#x3D;56&#x60;; their matches are merged. An unknown id, or an id given twice, returns 400. | [optional] 
 **limit** | **int**| The number of players to give. A value that is not in the range 1 to 50 gives 400. | [optional] [default to 10]
 **min_evidence** | **float**| Gives only the players whose &#x60;evidence&#x60; is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. | [optional] [default to 0]

### Return type

[**ProfileMatches**](ProfileMatches.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The nearest players. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | The resource does not exist. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60;. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**409** | Every trait the profile had a target on was removed from the API. Edit the profile to use it again. Problem type &#x60;https://api.gaffer.team/problems/no-targets&#x60;. |  -  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update_profile**
> Profile update_profile(profile_id, body)

Edit a profile

Replaces the name and all targets, so send the whole profile: a target you leave out is removed. Returns 403 when it has targets in a group your license does not include.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.profile import Profile
from gaffer.models.profile_input import ProfileInput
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
    api_instance = gaffer.ProfilesApi(api_client)
    profile_id = 56 # int | The id of a saved profile. A profile of another account returns 404.
    body = gaffer.ProfileInput() # ProfileInput | 

    try:
        # Edit a profile
        api_response = api_instance.update_profile(profile_id, body)
        print("The response of ProfilesApi->update_profile:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ProfilesApi->update_profile: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **profile_id** | **int**| The id of a saved profile. A profile of another account returns 404. | 
 **body** | [**ProfileInput**](ProfileInput.md)|  | 

### Return type

[**Profile**](Profile.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The profile after the change. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | The resource does not exist. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60;. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |
**503** | This endpoint is temporarily unavailable. Problem type &#x60;https://api.gaffer.team/problems/unavailable&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

