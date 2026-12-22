# ProfileTargets

The value you want on each trait that matters, by group and trait key. Leave out groups and traits that do not matter. In a request, give at least one target; unknown groups and traits return 400.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**style** | [**Dict[str, StyleTarget]**](StyleTarget.md) | Targets by key from /v1/style/traits. | [optional] 
**behaviour** | [**Dict[str, MeasuredTarget]**](MeasuredTarget.md) | Targets by key from /v1/behaviour/traits. | [optional] 
**physical** | [**Dict[str, MeasuredTarget]**](MeasuredTarget.md) | Targets by key from /v1/physical/traits. | [optional] 

## Example

```python
from gaffer.models.profile_targets import ProfileTargets

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileTargets from a JSON string
profile_targets_instance = ProfileTargets.from_json(json)
# print the JSON string representation of the object
print(ProfileTargets.to_json())

# convert the object into a dict
profile_targets_dict = profile_targets_instance.to_dict()
# create an instance of ProfileTargets from a dict
profile_targets_from_dict = ProfileTargets.from_dict(profile_targets_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


