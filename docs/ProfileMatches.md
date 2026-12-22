# ProfileMatches


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**profile_id** | **int** | The saved profile. Absent on /v1/profiles/search. | [optional] 
**data** | [**List[ProfileMatch]**](ProfileMatch.md) |  | 

## Example

```python
from gaffer.models.profile_matches import ProfileMatches

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileMatches from a JSON string
profile_matches_instance = ProfileMatches.from_json(json)
# print the JSON string representation of the object
print(ProfileMatches.to_json())

# convert the object into a dict
profile_matches_dict = profile_matches_instance.to_dict()
# create an instance of ProfileMatches from a dict
profile_matches_from_dict = ProfileMatches.from_dict(profile_matches_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


