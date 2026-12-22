# SimilarPlayersGroupsValue


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**evidence** | **float** | How reliable the player&#39;s traits are, based on the minutes behind them: minutes in view for &#x60;physical&#x60;, open-play minutes for the other groups. Closer to 1 means more data. From 0 to 1, rounded to 2 decimals; the same for every trait in the group. | 

## Example

```python
from gaffer.models.similar_players_groups_value import SimilarPlayersGroupsValue

# TODO update the JSON string below
json = "{}"
# create an instance of SimilarPlayersGroupsValue from a JSON string
similar_players_groups_value_instance = SimilarPlayersGroupsValue.from_json(json)
# print the JSON string representation of the object
print(SimilarPlayersGroupsValue.to_json())

# convert the object into a dict
similar_players_groups_value_dict = similar_players_groups_value_instance.to_dict()
# create an instance of SimilarPlayersGroupsValue from a dict
similar_players_groups_value_from_dict = SimilarPlayersGroupsValue.from_dict(similar_players_groups_value_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


