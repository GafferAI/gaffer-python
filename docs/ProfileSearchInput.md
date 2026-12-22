# ProfileSearchInput


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**targets** | [**ProfileTargets**](ProfileTargets.md) |  | 

## Example

```python
from gaffer.models.profile_search_input import ProfileSearchInput

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileSearchInput from a JSON string
profile_search_input_instance = ProfileSearchInput.from_json(json)
# print the JSON string representation of the object
print(ProfileSearchInput.to_json())

# convert the object into a dict
profile_search_input_dict = profile_search_input_instance.to_dict()
# create an instance of ProfileSearchInput from a dict
profile_search_input_from_dict = ProfileSearchInput.from_dict(profile_search_input_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


