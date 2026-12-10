# Competition


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** |  | 
**country** | **str** | ISO 3166-1 alpha-2 code, or an ISO 3166-2 code for the UK home nations (\&quot;GB-ENG\&quot;, \&quot;GB-SCT\&quot;, \&quot;GB-WLS\&quot;, \&quot;GB-NIR\&quot;). Null for international competitions. | 
**coverage** | [**List[Group]**](Group.md) | The groups your license covers for this competition; empty when none. | 

## Example

```python
from gaffer.models.competition import Competition

# TODO update the JSON string below
json = "{}"
# create an instance of Competition from a JSON string
competition_instance = Competition.from_json(json)
# print the JSON string representation of the object
print(Competition.to_json())

# convert the object into a dict
competition_dict = competition_instance.to_dict()
# create an instance of Competition from a dict
competition_from_dict = Competition.from_dict(competition_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


