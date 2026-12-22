# gaffer.CompetitionsApi

All URIs are relative to *https://api.gaffer.team*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_competition**](CompetitionsApi.md#get_competition) | **GET** /v1/competitions/{id} | Get a competition
[**list_competitions**](CompetitionsApi.md#list_competitions) | **GET** /v1/competitions | List competitions


# **get_competition**
> CompetitionDetail get_competition(id)

Get a competition

Returns the competition and every season of it in the dataset, whether or not your license covers the competition.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.competition_detail import CompetitionDetail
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
    api_instance = gaffer.CompetitionsApi(api_client)
    id = 56 # int | 

    try:
        # Get a competition
        api_response = api_instance.get_competition(id)
        print("The response of CompetitionsApi->get_competition:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling CompetitionsApi->get_competition: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**CompetitionDetail**](CompetitionDetail.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The competition. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**404** | The resource does not exist. Problem type &#x60;https://api.gaffer.team/problems/not-found&#x60;. |  -  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_competitions**
> CompetitionList list_competitions(coverage=coverage, limit=limit, offset=offset)

List competitions

Lists every competition in the dataset, with the groups your license covers for each. Results are ordered by id.

### Example

* Api Key Authentication (apiToken):

```python
import gaffer
from gaffer.models.competition_list import CompetitionList
from gaffer.models.group import Group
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
    api_instance = gaffer.CompetitionsApi(api_client)
    coverage = gaffer.Group() # Group | Only competitions your license covers for this group. Omit for all; unknown groups return 400. (optional)
    limit = 20 # int | Values outside 1–100 return 400. (optional) (default to 20)
    offset = 0 # int | An offset past the last result returns an empty page, not an error. Offsets count against the data live at request time, so a data update while you page can shift results by a few items; `data_updated_at` on /health shows when data last changed. (optional) (default to 0)

    try:
        # List competitions
        api_response = api_instance.list_competitions(coverage=coverage, limit=limit, offset=offset)
        print("The response of CompetitionsApi->list_competitions:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling CompetitionsApi->list_competitions: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **coverage** | [**Group**](.md)| Only competitions your license covers for this group. Omit for all; unknown groups return 400. | [optional] 
 **limit** | **int**| Values outside 1–100 return 400. | [optional] [default to 20]
 **offset** | **int**| An offset past the last result returns an empty page, not an error. Offsets count against the data live at request time, so a data update while you page can shift results by a few items; &#x60;data_updated_at&#x60; on /health shows when data last changed. | [optional] [default to 0]

### Return type

[**CompetitionList**](CompetitionList.md)

### Authorization

[apiToken](../README.md#apiToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | A page of competitions. |  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**400** | The request is malformed, or a parameter or body field is invalid. A body that is not JSON is also a 400. Problem type &#x60;https://api.gaffer.team/problems/invalid-parameter&#x60;. |  -  |
**401** | The API key is missing or invalid. Problem type &#x60;https://api.gaffer.team/problems/unauthorized&#x60;. |  * WWW-Authenticate - Always &#x60;ApiKey header&#x3D;\&quot;X-API-Key\&quot;&#x60;. <br>  |
**405** | The endpoint does not support the request&#39;s method. Problem type &#x60;https://api.gaffer.team/problems/method-not-allowed&#x60;. Sent before the API key is checked. |  * Allow - The methods the endpoint supports. <br>  |
**429** | The rate limit was exceeded. Problem type &#x60;https://api.gaffer.team/problems/rate-limited&#x60;. |  * Retry-After - Seconds to wait before retrying. <br>  * X-RateLimit-Limit -  <br>  * X-RateLimit-Remaining -  <br>  * X-RateLimit-Reset -  <br>  |
**500** | The server failed to handle the request. Problem type &#x60;https://api.gaffer.team/problems/internal-error&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

