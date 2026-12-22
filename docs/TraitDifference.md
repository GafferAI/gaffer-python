# TraitDifference


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | The first player&#39;s value, rounded to 2 decimals. | 
**other_value** | **float** | The other player&#39;s value, rounded to 2 decimals. | 
**difference** | **float** | &#x60;value&#x60; minus &#x60;other_value&#x60; as shown, so the numbers add up exactly; positive where the first player scores higher. | 
**contribution** | **float** | The signed share of this trait in the group&#39;s &#x60;similarity&#x60;. A positive value pulls the two players together: they differ from the average player in the same direction on this trait. A negative value pushes them apart. The absolute values of the group&#39;s traits add up to 1 exactly as shown. | 

## Example

```python
from gaffer.models.trait_difference import TraitDifference

# TODO update the JSON string below
json = "{}"
# create an instance of TraitDifference from a JSON string
trait_difference_instance = TraitDifference.from_json(json)
# print the JSON string representation of the object
print(TraitDifference.to_json())

# convert the object into a dict
trait_difference_dict = trait_difference_instance.to_dict()
# create an instance of TraitDifference from a dict
trait_difference_from_dict = TraitDifference.from_dict(trait_difference_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


