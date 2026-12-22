# SimilarPlayers


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** |  | 
**selection** | [**Selection**](Selection.md) |  | 
**groups** | [**Dict[str, SimilarPlayersGroupsValue]**](SimilarPlayersGroupsValue.md) | The player&#39;s own data in each group used, by group. Groups are added over time, so handle keys you don&#39;t know. | 
**data** | [**List[SimilarPlayer]**](SimilarPlayer.md) |  | 

## Example

```python
from gaffer.models.similar_players import SimilarPlayers

# TODO update the JSON string below
json = "{}"
# create an instance of SimilarPlayers from a JSON string
similar_players_instance = SimilarPlayers.from_json(json)
# print the JSON string representation of the object
print(SimilarPlayers.to_json())

# convert the object into a dict
similar_players_dict = similar_players_instance.to_dict()
# create an instance of SimilarPlayers from a dict
similar_players_from_dict = SimilarPlayers.from_dict(similar_players_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


