# gaffer.PhysicalApi

All URIs are relative to *https://api.gaffer.team*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_player_physical**](PhysicalApi.md#get_player_physical) | **GET** /v1/players/{id}/physical | Get a player&#39;s physical traits
[**list_physical_traits**](PhysicalApi.md#list_physical_traits) | **GET** /v1/physical/traits | List physical traits


# **get_player_physical**
> PlayerMeasuredTraits get_player_physical(id, id_source=id_source, season=season, club_id=club_id)

Get a player's physical traits

Traits over the matches selected by `season` and `club_id`. Without `season`, over the player's last finished season and the season in progress: the latest season with matches in a covered competition whose season has ended, plus the matches of seasons that have not ended. With `club_id`, only matches at that club count for this, so it is the last finished season there. Each match counts in proportion to the player's minutes in view, with two exceptions: `top_speed` is the average of the player's five fastest matches, and a `time_to_` trait is the average of the times in the five quickest. The video does not show a player for the whole match, so every trait describes only the time in view. Filters combine: every season listed, at the club when one is given. Each filter must match: a season or club with no matches for the player returns 404 `no-data`, even when the other filters match. Only matches in competitions your license covers are used, and `scope` lists what went in. Returns 403 when the player has data in the selected scope but none of it is covered.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.player_measured_traits import PlayerMeasuredTraits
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
    api_instance = gaffer.PhysicalApi(api_client)
    id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    season = ['season_example'] # List[str] | Repeat to select several seasons, e.g. `season=2023/24&season=2024/25`; their matches are merged. A malformed season such as `2024/99`, or a season given twice, returns 400. (optional)
    club_id = 56 # int | One club. For traits per club, make one request per club. (optional)

    try:
        # Get a player's physical traits
        api_response = api_instance.get_player_physical(id, id_source=id_source, season=season, club_id=club_id)
        print("The response of PhysicalApi->get_player_physical:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PhysicalApi->get_player_physical: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **season** | [**List[str]**](str.md)| Repeat to select several seasons, e.g. &#x60;season&#x3D;2023/24&amp;season&#x3D;2024/25&#x60;; their matches are merged. A malformed season such as &#x60;2024/99&#x60;, or a season given twice, returns 400. | [optional] 
 **club_id** | **int**| One club. For traits per club, make one request per club. | [optional] 

### Return type

[**PlayerMeasuredTraits**](PlayerMeasuredTraits.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The player&#39;s traits over the selected scope. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | The player&#39;s traits cannot be calculated. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player, or a saved profile in the path, does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when the player has no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered minutes are below the minimum. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_physical_traits**
> MeasuredTraitCatalog list_physical_traits()

List physical traits

Every trait key that can appear in physical responses, with what it measures and its unit. A trait is marked deprecated before it is removed.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.measured_trait_catalog import MeasuredTraitCatalog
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
    api_instance = gaffer.PhysicalApi(api_client)

    try:
        # List physical traits
        api_response = api_instance.list_physical_traits()
        print("The response of PhysicalApi->list_physical_traits:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling PhysicalApi->list_physical_traits: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**MeasuredTraitCatalog**](MeasuredTraitCatalog.md)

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
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

