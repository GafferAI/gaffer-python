# ProfileMatch


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | The player&#39;s id. | 
**name** | **str** | The player&#39;s name. | 
**distance** | **float** | How far the player is from the targets, rounded to 2 decimals: the root mean square of the differences, with percentiles first put on the same -1 to 1 scale as style. 0 means every trait is on its target, 2 means every trait is at one end and its target at the other. Traits without a value for the player do not count. | 
**missing** | **List[str]** | The traits that should count but do not, because we have no value for this player or for the player you compare with. The match is based on the other traits. Empty when every trait counts. | 
**groups** | [**ProfileMatchGroups**](ProfileMatchGroups.md) |  | 

## Example

```python
from gaffer.models.profile_match import ProfileMatch

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileMatch from a JSON string
profile_match_instance = ProfileMatch.from_json(json)
# print the JSON string representation of the object
print(ProfileMatch.to_json())

# convert the object into a dict
profile_match_dict = profile_match_instance.to_dict()
# create an instance of ProfileMatch from a dict
profile_match_from_dict = ProfileMatch.from_dict(profile_match_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


