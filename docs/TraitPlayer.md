# TraitPlayer


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** |  | 
**evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
**distance** | **float** | The distance of the player from the targets, rounded to 2 decimals. 0 means that each requested trait is on its target. [Search by traits](https://docs.gaffer.team/style#search-by-traits) tells how the distance is calculated. | 
**traits** | [**Dict[str, Trait]**](Trait.md) | The player&#39;s values for the requested traits only, by key. | 

## Example

```python
from gaffer.models.trait_player import TraitPlayer

# TODO update the JSON string below
json = "{}"
# create an instance of TraitPlayer from a JSON string
trait_player_instance = TraitPlayer.from_json(json)
# print the JSON string representation of the object
print(TraitPlayer.to_json())

# convert the object into a dict
trait_player_dict = trait_player_instance.to_dict()
# create an instance of TraitPlayer from a dict
trait_player_from_dict = TraitPlayer.from_dict(trait_player_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


