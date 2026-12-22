# MeasuredTrait


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | The measured value, in &#x60;unit&#x60;. Rounded to 2 decimals. Null, together with &#x60;percentile&#x60;, when we have not seen the player do this in the selected matches. | 
**unit** | **str** | The unit of the trait&#39;s values, metric where it applies, e.g. \&quot;km/h\&quot;. Null when the trait has no unit. | 
**percentile** | **float** | The share of players with a lower value, from 0 to 1, against a fixed reference built from every player in the dataset, whatever your license covers. It ranks the value and does not say whether high is good. Rounded to 2 decimals. Null when the player has no value for the trait. | 

## Example

```python
from gaffer.models.measured_trait import MeasuredTrait

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTrait from a JSON string
measured_trait_instance = MeasuredTrait.from_json(json)
# print the JSON string representation of the object
print(MeasuredTrait.to_json())

# convert the object into a dict
measured_trait_dict = measured_trait_instance.to_dict()
# create an instance of MeasuredTrait from a dict
measured_trait_from_dict = MeasuredTrait.from_dict(measured_trait_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


