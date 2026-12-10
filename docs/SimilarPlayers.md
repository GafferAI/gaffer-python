# SimilarPlayers


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** |  | 
**evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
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


