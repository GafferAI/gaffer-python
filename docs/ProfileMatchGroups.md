# ProfileMatchGroups

The player's values in each group the profile uses, by group. Ignore keys you don't know.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**style** | [**ProfileGroupMatch**](ProfileGroupMatch.md) |  | [optional] 
**behaviour** | [**MeasuredProfileGroupMatch**](MeasuredProfileGroupMatch.md) |  | [optional] 
**physical** | [**MeasuredProfileGroupMatch**](MeasuredProfileGroupMatch.md) |  | [optional] 

## Example

```python
from gaffer.models.profile_match_groups import ProfileMatchGroups

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileMatchGroups from a JSON string
profile_match_groups_instance = ProfileMatchGroups.from_json(json)
# print the JSON string representation of the object
print(ProfileMatchGroups.to_json())

# convert the object into a dict
profile_match_groups_dict = profile_match_groups_instance.to_dict()
# create an instance of ProfileMatchGroups from a dict
profile_match_groups_from_dict = ProfileMatchGroups.from_dict(profile_match_groups_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


