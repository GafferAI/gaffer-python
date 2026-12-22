# MeasuredTargetDifference


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | The player&#39;s value, in &#x60;unit&#x60;. Rounded to 2 decimals. Null when they have none. | 
**unit** | **str** | The unit of the trait&#39;s values, metric where it applies, e.g. \&quot;km/h\&quot;. Null when the trait has no unit. | 
**percentile** | **float** | The share of players with a lower value, from 0 to 1, against a fixed reference built from every player in the dataset, whatever your license covers. It ranks the value and does not say whether high is good. Rounded to 2 decimals. Null when the player has no value for the trait. | 
**target_percentile** | **float** | The target of the profile. | 
**difference** | **float** | &#x60;percentile&#x60; minus &#x60;target_percentile&#x60; as shown; positive where the player is above the target. Null when the player has no value; the trait then does not count. | 

## Example

```python
from gaffer.models.measured_target_difference import MeasuredTargetDifference

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTargetDifference from a JSON string
measured_target_difference_instance = MeasuredTargetDifference.from_json(json)
# print the JSON string representation of the object
print(MeasuredTargetDifference.to_json())

# convert the object into a dict
measured_target_difference_dict = measured_target_difference_instance.to_dict()
# create an instance of MeasuredTargetDifference from a dict
measured_target_difference_from_dict = MeasuredTargetDifference.from_dict(measured_target_difference_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


