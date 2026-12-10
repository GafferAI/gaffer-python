# PlayerSeason


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**season** | **str** | \&quot;2024/25\&quot;, or \&quot;2024\&quot; for competitions that run within a calendar year. | 
**club** | [**Club**](Club.md) |  | 
**competitions** | [**List[Competition]**](Competition.md) | Competitions the player appeared in for this club in this season. | 

## Example

```python
from gaffer.models.player_season import PlayerSeason

# TODO update the JSON string below
json = "{}"
# create an instance of PlayerSeason from a JSON string
player_season_instance = PlayerSeason.from_json(json)
# print the JSON string representation of the object
print(PlayerSeason.to_json())

# convert the object into a dict
player_season_dict = player_season_instance.to_dict()
# create an instance of PlayerSeason from a dict
player_season_from_dict = PlayerSeason.from_dict(player_season_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


