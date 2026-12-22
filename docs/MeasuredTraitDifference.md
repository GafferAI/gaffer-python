# MeasuredTraitDifference


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | The first player&#39;s value, in &#x60;unit&#x60;. Rounded to 2 decimals. Null when they have none. | 
**other_value** | **float** | The other player&#39;s value, in &#x60;unit&#x60;. Rounded to 2 decimals. Null when they have none. | 
**unit** | **str** | The unit of the trait&#39;s values, metric where it applies, e.g. \&quot;km/h\&quot;. Null when the trait has no unit. | 
**percentile** | **float** | The share of players with a lower value, from 0 to 1, against a fixed reference built from every player in the dataset, whatever your license covers. It ranks the value and does not say whether high is good. Rounded to 2 decimals. Null when the player has no value for the trait. | 
**other_percentile** | **float** | The share of players with a lower value, from 0 to 1, against a fixed reference built from every player in the dataset, whatever your license covers. It ranks the value and does not say whether high is good. Rounded to 2 decimals. Null when the player has no value for the trait. | 
**difference** | **float** | &#x60;value&#x60; minus &#x60;other_value&#x60; as shown, in &#x60;unit&#x60;; positive where the first player&#39;s value is higher. Null when one of the players has no value. | 
**contribution** | **float** | The signed share of this trait in the group&#39;s &#x60;similarity&#x60;. A positive value pulls the two players together: they differ from the average player in the same direction on this trait. A negative value pushes them apart. The absolute values of the group&#39;s traits add up to 1 exactly as shown. Null when one of the players has no value; the trait then does not count. | 

## Example

```python
from gaffer.models.measured_trait_difference import MeasuredTraitDifference

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTraitDifference from a JSON string
measured_trait_difference_instance = MeasuredTraitDifference.from_json(json)
# print the JSON string representation of the object
print(MeasuredTraitDifference.to_json())

# convert the object into a dict
measured_trait_difference_dict = measured_trait_difference_instance.to_dict()
# create an instance of MeasuredTraitDifference from a dict
measured_trait_difference_from_dict = MeasuredTraitDifference.from_dict(measured_trait_difference_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


