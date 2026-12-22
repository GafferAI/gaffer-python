# gaffer.SimilarityApi

All URIs are relative to *https://api.gaffer.team*

Method | HTTP request | Description
------------- | ------------- | -------------
[**compare_players**](SimilarityApi.md#compare_players) | **GET** /v1/players/{id}/compare/{other_id} | Compare two players
[**get_similar_players**](SimilarityApi.md#get_similar_players) | **GET** /v1/players/{id}/similar | Get the most similar players


# **compare_players**
> PlayerComparison compare_players(id, other_id, id_source=id_source, include=include, exclude=exclude)

Compare two players

Compares the career traits of two players: their overall similarity, their similarity in each group, and the traits side by side. `include` chooses the groups and traits that count, and `exclude` removes from them. A trait overrides its group in both.

A group named in `include`, directly or through one of its traits, must be in your license and have enough data for both players; otherwise you get the error of that group. Without `include`, every group counts and the groups that fail for either player are skipped; you get an error only when none is left. When both players have data but share no group, that is 404 `no-data`. When several groups fail, you get the error that comes first in the order of checks.

Only matches in competitions your license covers are used. Returns 400 when both ids are the same player. On errors about a player, `detail` names the player that failed. A trait without a value for one of the players is null and does not count.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.external_source import ExternalSource
from gaffer.models.player_comparison import PlayerComparison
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
    api_instance = gaffer.SimilarityApi(api_client)
    id = 56 # int | 
    other_id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    include = ['include_example'] # List[str] | A group or trait that counts, for example `include=style`. One trait is written with its group, such as `style.wide_attacker`; a single trait says little about how alike two players are, so give several. Give the parameter one time for each. Returns 400 for an unknown group or trait, and for a value given twice, in this parameter or in another of `include`, `opposite` and `exclude`. (optional)
    exclude = ['exclude_example'] # List[str] | A group or trait to ignore, for example `exclude=style.wide_attacker`. Give the parameter one time for each. A trait overrides its group here too: `include=style.wide_attacker&exclude=style` still uses that trait. Excluding a group that is not in your license has no effect. Returns 400 when the parameters leave nothing to compare, and for the same errors as `include`. (optional)

    try:
        # Compare two players
        api_response = api_instance.compare_players(id, other_id, id_source=id_source, include=include, exclude=exclude)
        print("The response of SimilarityApi->compare_players:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling SimilarityApi->compare_players: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **other_id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **include** | [**List[str]**](str.md)| A group or trait that counts, for example &#x60;include&#x3D;style&#x60;. One trait is written with its group, such as &#x60;style.wide_attacker&#x60;; a single trait says little about how alike two players are, so give several. Give the parameter one time for each. Returns 400 for an unknown group or trait, and for a value given twice, in this parameter or in another of &#x60;include&#x60;, &#x60;opposite&#x60; and &#x60;exclude&#x60;. | [optional] 
 **exclude** | [**List[str]**](str.md)| A group or trait to ignore, for example &#x60;exclude&#x3D;style.wide_attacker&#x60;. Give the parameter one time for each. A trait overrides its group here too: &#x60;include&#x3D;style.wide_attacker&amp;exclude&#x3D;style&#x60; still uses that trait. Excluding a group that is not in your license has no effect. Returns 400 when the parameters leave nothing to compare, and for the same errors as &#x60;include&#x60;. | [optional] 

### Return type

[**PlayerComparison**](PlayerComparison.md)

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
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_similar_players**
> SimilarPlayers get_similar_players(id, id_source=id_source, include=include, opposite=opposite, exclude=exclude, limit=limit, min_evidence=min_evidence)

Get the most similar players

Ranks other players by how well their career traits match this player's, best match first. The order uses the rounded `similarity`; ties are ordered by id. `include` and `opposite` choose the groups and traits that count, and `exclude` removes from them. A trait overrides its group in all three: `include=style&opposite=style.wide_attacker` looks for the same style, but the opposite on that trait.

A group named in `include` or `opposite`, directly or through one of its traits, must be in your license and have enough data for this player; otherwise you get the error of that group. Without `include` and `opposite`, every group counts and the groups that fail are skipped; you get an error only when none is left. When several groups fail, you get the error that comes first in the order of checks.

Only matches in competitions your license covers are used. A player without enough covered minutes in every group used never appears. A trait without a value for one of the two players does not count for that match, and `missing` lists it. A player with no trait left to compare does not appear.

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
    api_instance = gaffer.SimilarityApi(api_client)
    id = 56 # int | 
    id_source = gaffer.ExternalSource() # ExternalSource | Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. (optional)
    include = ['include_example'] # List[str] | A group or trait that counts, for example `include=style`. One trait is written with its group, such as `style.wide_attacker`; a single trait says little about how alike two players are, so give several. Give the parameter one time for each. Returns 400 for an unknown group or trait, and for a value given twice, in this parameter or in another of `include`, `opposite` and `exclude`. (optional)
    opposite = ['opposite_example'] # List[str] | A group or trait that counts in reverse: players match when they are on the other side of the average player, equally far from it. Where the player is average, the opposite is average too; to search for specific values, use /v1/profiles/search. Give the parameter one time for each. The errors are the same as for `include`. (optional)
    exclude = ['exclude_example'] # List[str] | A group or trait to ignore, for example `exclude=style.wide_attacker`. Give the parameter one time for each. A trait overrides its group here too: `include=style.wide_attacker&exclude=style` still uses that trait. Excluding a group that is not in your license has no effect. Returns 400 when the parameters leave nothing to compare, and for the same errors as `include`. (optional)
    limit = 10 # int | The number of players to give. A value that is not in the range 1 to 50 gives 400. (optional) (default to 10)
    min_evidence = 0 # float | Gives only the players whose `evidence` is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. (optional) (default to 0)

    try:
        # Get the most similar players
        api_response = api_instance.get_similar_players(id, id_source=id_source, include=include, opposite=opposite, exclude=exclude, limit=limit, min_evidence=min_evidence)
        print("The response of SimilarityApi->get_similar_players:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling SimilarityApi->get_similar_players: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **id_source** | [**ExternalSource**](.md)| Read the player ids in the path as ids at this provider instead of ours. Returns 404 when we have no link for an id. | [optional] 
 **include** | [**List[str]**](str.md)| A group or trait that counts, for example &#x60;include&#x3D;style&#x60;. One trait is written with its group, such as &#x60;style.wide_attacker&#x60;; a single trait says little about how alike two players are, so give several. Give the parameter one time for each. Returns 400 for an unknown group or trait, and for a value given twice, in this parameter or in another of &#x60;include&#x60;, &#x60;opposite&#x60; and &#x60;exclude&#x60;. | [optional] 
 **opposite** | [**List[str]**](str.md)| A group or trait that counts in reverse: players match when they are on the other side of the average player, equally far from it. Where the player is average, the opposite is average too; to search for specific values, use /v1/profiles/search. Give the parameter one time for each. The errors are the same as for &#x60;include&#x60;. | [optional] 
 **exclude** | [**List[str]**](str.md)| A group or trait to ignore, for example &#x60;exclude&#x3D;style.wide_attacker&#x60;. Give the parameter one time for each. A trait overrides its group here too: &#x60;include&#x3D;style.wide_attacker&amp;exclude&#x3D;style&#x60; still uses that trait. Excluding a group that is not in your license has no effect. Returns 400 when the parameters leave nothing to compare, and for the same errors as &#x60;include&#x60;. | [optional] 
 **limit** | **int**| The number of players to give. A value that is not in the range 1 to 50 gives 400. | [optional] [default to 10]
 **min_evidence** | **float**| Gives only the players whose &#x60;evidence&#x60; is at least this value. The comparison uses the rounded value in the response. It applies to each group used, but not to the player in the path. A value that is not in the range 0 to 1 gives 400. | [optional] [default to 0]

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
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**403** | Your license does not cover the requested data. Problem type &#x60;https://api.gaffer.team/problems/not-licensed&#x60; when it does not include a group the request needs, and &#x60;https://api.gaffer.team/problems/not-covered&#x60; when it includes the group but not the competitions the data comes from. |  -  |
**404** | The player&#39;s traits cannot be calculated. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60; when the player, or a saved profile in the path, does not exist, &#x60;https://api.gaffer.team/problems/no-data&#x60; when the player has no matches in the selected scope, and &#x60;https://api.gaffer.team/problems/insufficient-minutes&#x60; when their covered minutes are below the minimum. &#x60;detail&#x60; says what failed. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

