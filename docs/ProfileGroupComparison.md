# ProfileGroupComparison


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**evidence** | **float** | How reliable the player&#39;s traits are, based on the minutes behind them: minutes in view for &#x60;physical&#x60;, open-play minutes for the other groups. Closer to 1 means more data. From 0 to 1, rounded to 2 decimals; the same for every trait in the group. | 
**traits** | [**Dict[str, TargetDifference]**](TargetDifference.md) | Every trait with a target, by key, except traits removed from the API. | 

## Example

```python
from gaffer.models.profile_group_comparison import ProfileGroupComparison

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileGroupComparison from a JSON string
profile_group_comparison_instance = ProfileGroupComparison.from_json(json)
# print the JSON string representation of the object
print(ProfileGroupComparison.to_json())

# convert the object into a dict
profile_group_comparison_dict = profile_group_comparison_instance.to_dict()
# create an instance of ProfileGroupComparison from a dict
profile_group_comparison_from_dict = ProfileGroupComparison.from_dict(profile_group_comparison_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


