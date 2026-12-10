# Player


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** | The name the player is commonly known by, such as \&quot;Ronaldinho\&quot;. Search matches this name. | 
**history** | [**List[PlayerSeason]**](PlayerSeason.md) | One entry per season and club, newest first by when the season ends: \&quot;2024/25\&quot; comes before \&quot;2024\&quot;, and \&quot;2025\&quot; before \&quot;2024/25\&quot;. A mid-season transfer gives two entries for that season, the later club first. | 
**external_ids** | [**ExternalIds**](ExternalIds.md) |  | 

## Example

```python
from gaffer.models.player import Player

# TODO update the JSON string below
json = "{}"
# create an instance of Player from a JSON string
player_instance = Player.from_json(json)
# print the JSON string representation of the object
print(Player.to_json())

# convert the object into a dict
player_dict = player_instance.to_dict()
# create an instance of Player from a dict
player_from_dict = Player.from_dict(player_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


