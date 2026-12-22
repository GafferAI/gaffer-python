# Profile


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** | Your name for the profile, such as \&quot;Ball-winning midfielder\&quot;. Surrounding spaces are trimmed; at least 1 character must remain, otherwise 400. Names do not have to be unique. | 
**targets** | [**ProfileTargets**](ProfileTargets.md) | The targets of the profile. Traits that were removed from the API since you saved it are left out, so this can be empty. | 
**created_at** | **datetime** |  | 
**updated_at** | **datetime** | When the profile was last edited; the same as &#x60;created_at&#x60; when it never was. | 

## Example

```python
from gaffer.models.profile import Profile

# TODO update the JSON string below
json = "{}"
# create an instance of Profile from a JSON string
profile_instance = Profile.from_json(json)
# print the JSON string representation of the object
print(Profile.to_json())

# convert the object into a dict
profile_dict = profile_instance.to_dict()
# create an instance of Profile from a dict
profile_from_dict = Profile.from_dict(profile_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


