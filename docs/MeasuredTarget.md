# MeasuredTarget


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**percentile** | **float** | The same scale as &#x60;percentile&#x60; on a player&#39;s trait: 0.9 looks for players with a higher value than 90% of players. We round it to 2 decimals. | 

## Example

```python
from gaffer.models.measured_target import MeasuredTarget

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTarget from a JSON string
measured_target_instance = MeasuredTarget.from_json(json)
# print the JSON string representation of the object
print(MeasuredTarget.to_json())

# convert the object into a dict
measured_target_dict = measured_target_instance.to_dict()
# create an instance of MeasuredTarget from a dict
measured_target_from_dict = MeasuredTarget.from_dict(measured_target_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


