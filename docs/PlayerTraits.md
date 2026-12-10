# PlayerTraits


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** |  | 
**scope** | [**TraitScope**](TraitScope.md) |  | 
**evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
**traits** | [**Dict[str, Trait]**](Trait.md) | Traits by key, e.g. &#x60;wide_attacker&#x60;. Traits are added and removed over time, so handle keys you don&#39;t know and keys that are missing. | 

## Example

```python
from gaffer.models.player_traits import PlayerTraits

# TODO update the JSON string below
json = "{}"
# create an instance of PlayerTraits from a JSON string
player_traits_instance = PlayerTraits.from_json(json)
# print the JSON string representation of the object
print(PlayerTraits.to_json())

# convert the object into a dict
player_traits_dict = player_traits_instance.to_dict()
# create an instance of PlayerTraits from a dict
player_traits_from_dict = PlayerTraits.from_dict(player_traits_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


