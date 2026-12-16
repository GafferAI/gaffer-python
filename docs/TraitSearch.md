# TraitSearch


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** | The &#x60;player_id&#x60; from the request, as our id. Only when you give &#x60;player_id&#x60;. | [optional] 
**evidence** | **float** | The evidence of the player of &#x60;player_id&#x60;. Only when you give &#x60;player_id&#x60;. | [optional] 
**targets** | **Dict[str, float]** | The target of each requested trait, by key. These are the values that the order uses. | 
**data** | [**List[TraitPlayer]**](TraitPlayer.md) |  | 

## Example

```python
from gaffer.models.trait_search import TraitSearch

# TODO update the JSON string below
json = "{}"
# create an instance of TraitSearch from a JSON string
trait_search_instance = TraitSearch.from_json(json)
# print the JSON string representation of the object
print(TraitSearch.to_json())

# convert the object into a dict
trait_search_dict = trait_search_instance.to_dict()
# create an instance of TraitSearch from a dict
trait_search_from_dict = TraitSearch.from_dict(trait_search_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


