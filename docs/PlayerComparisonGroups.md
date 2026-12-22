# PlayerComparisonGroups

The comparison in each group used, by group; groups that were not used are absent. Groups are added over time, so ignore keys you don't know.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**style** | [**GroupComparison**](GroupComparison.md) |  | [optional] 
**behaviour** | [**MeasuredGroupComparison**](MeasuredGroupComparison.md) |  | [optional] 
**physical** | [**MeasuredGroupComparison**](MeasuredGroupComparison.md) |  | [optional] 

## Example

```python
from gaffer.models.player_comparison_groups import PlayerComparisonGroups

# TODO update the JSON string below
json = "{}"
# create an instance of PlayerComparisonGroups from a JSON string
player_comparison_groups_instance = PlayerComparisonGroups.from_json(json)
# print the JSON string representation of the object
print(PlayerComparisonGroups.to_json())

# convert the object into a dict
player_comparison_groups_dict = player_comparison_groups_instance.to_dict()
# create an instance of PlayerComparisonGroups from a dict
player_comparison_groups_from_dict = PlayerComparisonGroups.from_dict(player_comparison_groups_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


