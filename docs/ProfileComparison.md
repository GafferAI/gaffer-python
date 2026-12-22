# ProfileComparison


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**profile_id** | **int** |  | 
**player_id** | **int** | The player, as our id. | 
**name** | **str** | The player&#39;s name. | 
**distance** | **float** | The overall distance. Null when the player has no value for any trait with a target. | 
**groups** | [**ProfileComparisonGroups**](ProfileComparisonGroups.md) |  | 

## Example

```python
from gaffer.models.profile_comparison import ProfileComparison

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileComparison from a JSON string
profile_comparison_instance = ProfileComparison.from_json(json)
# print the JSON string representation of the object
print(ProfileComparison.to_json())

# convert the object into a dict
profile_comparison_dict = profile_comparison_instance.to_dict()
# create an instance of ProfileComparison from a dict
profile_comparison_from_dict = ProfileComparison.from_dict(profile_comparison_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


