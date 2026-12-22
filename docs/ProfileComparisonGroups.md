# ProfileComparisonGroups

The comparison in each group the profile uses, by group. Ignore keys you don't know.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**style** | [**ProfileGroupComparison**](ProfileGroupComparison.md) |  | [optional] 
**behaviour** | [**MeasuredProfileGroupComparison**](MeasuredProfileGroupComparison.md) |  | [optional] 
**physical** | [**MeasuredProfileGroupComparison**](MeasuredProfileGroupComparison.md) |  | [optional] 

## Example

```python
from gaffer.models.profile_comparison_groups import ProfileComparisonGroups

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileComparisonGroups from a JSON string
profile_comparison_groups_instance = ProfileComparisonGroups.from_json(json)
# print the JSON string representation of the object
print(ProfileComparisonGroups.to_json())

# convert the object into a dict
profile_comparison_groups_dict = profile_comparison_groups_instance.to_dict()
# create an instance of ProfileComparisonGroups from a dict
profile_comparison_groups_from_dict = ProfileComparisonGroups.from_dict(profile_comparison_groups_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


