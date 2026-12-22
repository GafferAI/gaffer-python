# ProfileGroupMatch


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**evidence** | **float** | How reliable the player&#39;s traits are, based on the minutes behind them: minutes in view for &#x60;physical&#x60;, open-play minutes for the other groups. Closer to 1 means more data. From 0 to 1, rounded to 2 decimals; the same for every trait in the group. | 
**traits** | [**Dict[str, Trait]**](Trait.md) | The player&#39;s values for the traits with a target only, by key. | 

## Example

```python
from gaffer.models.profile_group_match import ProfileGroupMatch

# TODO update the JSON string below
json = "{}"
# create an instance of ProfileGroupMatch from a JSON string
profile_group_match_instance = ProfileGroupMatch.from_json(json)
# print the JSON string representation of the object
print(ProfileGroupMatch.to_json())

# convert the object into a dict
profile_group_match_dict = profile_group_match_instance.to_dict()
# create an instance of ProfileGroupMatch from a dict
profile_group_match_from_dict = ProfileGroupMatch.from_dict(profile_group_match_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


