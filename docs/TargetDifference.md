# TargetDifference


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | The player&#39;s value, rounded to 2 decimals. | 
**target** | **float** | The target of the profile. | 
**difference** | **float** | &#x60;value&#x60; minus &#x60;target&#x60; as shown; positive where the player is above the target. | 

## Example

```python
from gaffer.models.target_difference import TargetDifference

# TODO update the JSON string below
json = "{}"
# create an instance of TargetDifference from a JSON string
target_difference_instance = TargetDifference.from_json(json)
# print the JSON string representation of the object
print(TargetDifference.to_json())

# convert the object into a dict
target_difference_dict = target_difference_instance.to_dict()
# create an instance of TargetDifference from a dict
target_difference_from_dict = TargetDifference.from_dict(target_difference_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


