# TraitComparison


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** |  | 
**other_id** | **int** |  | 
**evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
**other_evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
**similarity** | **float** | How alike the two style profiles are, from 0 to 1, rounded to 2 decimals. The score compares how each player differs from the average player. 1 is identical, 0.5 is a typical pair of players, 0.95 is the same player in two samples, and 0 is opposite. | 
**traits** | [**Dict[str, TraitDifference]**](TraitDifference.md) | Every trait by key, with both values and the trait&#39;s share in &#x60;similarity&#x60;. Traits are added and removed over time, so handle keys you don&#39;t know and keys that are missing. | 

## Example

```python
from gaffer.models.trait_comparison import TraitComparison

# TODO update the JSON string below
json = "{}"
# create an instance of TraitComparison from a JSON string
trait_comparison_instance = TraitComparison.from_json(json)
# print the JSON string representation of the object
print(TraitComparison.to_json())

# convert the object into a dict
trait_comparison_dict = trait_comparison_instance.to_dict()
# create an instance of TraitComparison from a dict
trait_comparison_from_dict = TraitComparison.from_dict(trait_comparison_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


