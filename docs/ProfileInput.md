# ProfileInput


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | Your name for the profile, such as \&quot;Ball-winning midfielder\&quot;. Surrounding spaces are trimmed; at least 1 character must remain, otherwise 400. Names do not have to be unique. | 
**targets** | [**ProfileTargets**](ProfileTargets.md) |  | 

## Example

```python
from gaffer.models.profile_input import ProfileInput

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileInput from a JSON string
profile_input_instance = ProfileInput.from_json(json)
# print the JSON string representation of the object
print(ProfileInput.to_json())

# convert the object into a dict
profile_input_dict = profile_input_instance.to_dict()
# create an instance of ProfileInput from a dict
profile_input_from_dict = ProfileInput.from_dict(profile_input_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


